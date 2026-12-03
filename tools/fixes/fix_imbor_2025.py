#!/usr/bin/env python3
"""Het bestaande IMBOR in het GGM vervangen door IMBOR 2025 (gesnoeid beheerobjectenmodel), volgens de
besluiten van Arjen van 2 december 2026 (tools/imbor-vervanging-match.md, besluit 1 t/m 18).

Bron:  IMBOR 2025 beheerobjecten - gesnoeid.qea  (IMBOR-map; opgebouwd met de IMBOR-scripts 30, 31 en 20)
Doel:  v3.0.0/Gemeentelijk Gegevensmodel.qea     (EA-repository = SQLite)

Wat het script doet
  1. Enumeraties: de 509 uit IMBOR 2025 komen in 'Enumeratiesoort'. Een enumeratie met een GGM-GUID wordt op
     haar plek bijgewerkt (IMBOR-naam, waarden); attributen die ernaar verwijzen volgen de nieuwe naam.
     Lege enumeraties krijgen de waarde 'Organisatiespecifieke domeinwaarden'.
  2. Objecttypen: de 554 komen in 'Model IMBOR'. De 49 die het GGM al kent houden Object_ID en GUID, zodat
     diagrammen en associaties blijven staan. Zwembadgebouw verhuist; 'Model IMBOR 2025' vervalt.
  3. Attributen: de IMBOR 2025-attributen komen op hun klasse (bestaande GUID: de rij verhuist mee).
     GGM-attributen zonder tegenhanger vervallen of blijven volgens de match-CSV; de dubbele attributen van
     Beheerobject, Brug, Meubilair en FunctioneelGebied vervallen.
  4. Generalisaties: alleen de directe uit IMBOR 2025. Geo-object -> Beheerobject; de acht blijvende klassen
     die onder Beheerobject hingen, hangen onder Geo-object. Subtypen van Meubilair en FunctioneelGebied en
     Brug -> Overbrugging blijven.
  5. GGM-enumeraties die vervallen worden verwijderd als niets er meer naar verwijst.
  6. Diagram 'Hoofdobjecten IMBOR en Geo-object' krijgt de tussenlagen.
  7. Alles in het profiel VNGR SIM+Grouping NL, met MIM-datatypes en de MIM-tagsets.

Eén transactie. Standaard een dry-run op een tijdelijke kopie; met --proef <pad> blijft die kopie bewaard om
te controleren; met --apply wordt de echte .qea gewijzigd (Enterprise Architect gesloten, back-up gemaakt).

Gebruik:
  python3 -I tools/fixes/fix_imbor_2025.py "v3.0.0/Gemeentelijk Gegevensmodel.qea" --imbor <gesnoeid.qea>
  python3 -I tools/fixes/fix_imbor_2025.py ... --proef /pad/naar/proefkopie.qea
  python3 -I tools/fixes/fix_imbor_2025.py ... --apply
"""
import argparse
import collections
import csv
import pathlib
import shutil
import sqlite3
import sys
import tempfile
import uuid
from datetime import datetime

NS = uuid.UUID("6f1b0d3e-9c2a-4f77-9a1e-1b2c3d4e5f60")          # zelfde namespace als de IMBOR-scripts
HIER = pathlib.Path(__file__).resolve().parent
CSV_ATTR = HIER.parent / "output" / "imbor-match-attributen-2026-12-02.csv"
CSV_ENUM = HIER.parent / "output" / "imbor-match-enumeraties-2026-12-02.csv"

PKG_MODEL_IMBOR = ("Model IMBOR", "Model Basis IMBOR")
PKG_ENUM = ("Enumeratiesoort", "Model Basis IMBOR")
PKG_IMBOR2025 = ("Model IMBOR 2025", "Beheer Openbare Ruimte")
PKG_MIM = "MIM11 Primitieve datatypen"
PKG_GML = "GML3"
DIAGRAM_HOOFD = "Hoofdobjecten IMBOR en Geo-object"

TPL_CLASS = ("{BBBB63AC-B546-409b-B6D4-53DB561253B7}", "Werknemer")
TPL_ATTR = ("{96DB65D5-F296-4d9b-857F-8327DFF570DE}", "naam")
TPL_GEN = ("{05E467BB-6588-411b-9079-294A9FA41A1F}", None)

BASIS = "Beheerobject"
BLIJVERS = ["Brug", "FunctioneelGebied", "Leidingelement", "Meubilair", "Terreindeel", "Tunnelobject",
            "Verhardingsobject", "Verlichtingsobject", "Waterobject"]
# besluit 9: niet dubbel overerven; het dubbele attribuut verdwijnt van de GGM-klasse (diameter blijft, besluit 11)
DUBBEL = {
    "Brug": ["aantalOverspanningen", "draagvermogen", "maximaalToelaatbaarVoertuiggewicht", "maximaleAsbelasting",
             "maximaleOverspanning"],
    "Meubilair": ["aanleghoogte", "breedte", "gewicht", "hoogte", "lengte", "oppervlakte", "serienummer",
                  "transponder", "transponderlocatie"],
    "FunctioneelGebied": ["omtrek", "oppervlakte"],
}
DRAGERS = ["Object", "FysiekObject", "ReëelObject", "RuimtelijkGebied"]   # boven of naast Geo-object
TUSSENLAGEN = ["Geo-object", "Constructie", "ReëelObject", "Paalconstructie", "Kunstwerk"]

HERKOMST = "IMBOR 2025 (CROW)"
DATUM_OPNAME = "3 december 2026"
PLAATSHOUDER = "Organisatiespecifieke domeinwaarden"
PLAATSHOUDER_DEF = ("CROW publiceert voor deze domeinwaardelijst geen waarden; de organisatie bepaalt de "
                    "domeinwaarden zelf.")
GEMMA_TAGS = {"GEMMA alternate name", "GEMMA bron", "GEMMA definitie", "GEMMA guid", "GEMMA naam",
              "GEMMA synoniemen", "GEMMA toelichting", "GEMMA type", "GEMMA url", "Datum tijd export"}
# IMBOR-datatype -> (MIM-datatype, package, lengte)
TYPES = {"integer": ("Integer", PKG_MIM, None), "boolean": ("Boolean", PKG_MIM, None),
         "Varchar": ("CharacterString", PKG_MIM, None), "N4": ("Integer", PKG_MIM, "4"),
         "DATUM": ("Date", PKG_MIM, None), "xsd:anyURI": ("URI", PKG_MIM, None),
         "xsd:duration": ("CharacterString", PKG_MIM, None), "geo:wktLiteral": ("GM_Object", PKG_GML, None)}
OBJ_TAGS_MEE = ("Samengesteld uit", "owl:equivalentClass", "Herkomst IMBOR EA_GUID", "GGM-naam", "GGM-match")
ATTR_TAGS_MEE = {"Domeinwaardelijst": "Domeinwaardelijst", "Datatype": "IMBOR-datatype",
                 "Herkomst IMBOR EA_GUID": "Herkomst IMBOR EA_GUID", "GGM-herkomst": "GGM-herkomst",
                 "GGM-match": "GGM-match", "GGM-naam": "GGM-naam",
                 "GGM-duplicaten van dit attribuut": "GGM-duplicaten van dit attribuut"}
WAARDE_TAGS_MEE = ("owl:sameAs", "IMBOR-objecttype", "Herkomst EA_GUID objecttype", "Bovenliggende waarde",
                   "Herkomst IMBOR EA_GUID", "Herkomst GGM-lijst", "GGM-herkomst", "GGM-match", "GGM-naam")
ATTR_TAGS_UIT_IMBOR = {"Eenheid": "Eenheid", "Mogelijk geen waarde": "Mogelijk geen waarde",
                       "Indicatie formele historie": "Indicatie formele historie",
                       "Indicatie materiële historie": "Indicatie materiele historie",
                       "Indicatie in onderzoek": "Indicatie in onderzoek"}


def g5(sleutel: str) -> str:
    return "{%s}" % str(uuid.uuid5(NS, sleutel)).upper()


def gk(g) -> str:
    return (g or "").strip().strip("{}").upper()


def memo(tekst):
    if not tekst:
        return None, None
    return (tekst, None) if len(tekst) <= 255 else ("<memo>", tekst)


def tagwaarde(waarde, notes):
    return notes if waarde == "<memo>" else waarde


class Fixer:
    def __init__(self, conn, bron, csv_attr, csv_enum):
        self.c, self.s = conn, bron
        self.c.row_factory = sqlite3.Row
        self.s.row_factory = sqlite3.Row
        self.csv_attr, self.csv_enum = csv_attr, csv_enum
        self.changes = 0
        self.tel = collections.Counter()
        self.meld = []
        self.now = datetime.now().strftime("%Y-%m-%d %H:%M:%S")

    # -- hulpjes ---------------------------------------------------------------------------------
    def say(self, msg):
        print("  " + msg)

    def step(self, titel):
        print("\n" + titel)

    def one(self, sql, *p):
        return self.c.execute(sql, p).fetchone()

    def all(self, sql, *p):
        return self.c.execute(sql, p).fetchall()

    def run(self, sql, *p):
        n = self.c.execute(sql, p).rowcount
        self.changes += n
        return n

    def insert(self, tabel, vals):
        kol = list(vals)
        self.c.execute(f"INSERT INTO {tabel} ({', '.join(chr(34) + k + chr(34) for k in kol)}) "
                       f"VALUES ({', '.join('?' * len(kol))})", [vals[k] for k in kol])
        self.changes += 1
        return self.c.execute("SELECT last_insert_rowid()").fetchone()[0]

    def set(self, tabel, sleutel, waarde, **vals):
        r = self.one(f"SELECT * FROM {tabel} WHERE {sleutel}=?", waarde)
        if r is None:
            raise SystemExit(f"rij {waarde} niet gevonden in {tabel}; niets gewijzigd")
        diff = {k: v for k, v in vals.items() if r[k] != v}
        if diff:
            self.c.execute(f"UPDATE {tabel} SET {', '.join(chr(34) + k + chr(34) + '=?' for k in diff)} "
                           f"WHERE {sleutel}=?", [*diff.values(), waarde])
            self.changes += 1
        return list(diff)

    def xref(self, guid, beschrijving, soort):
        cur = self.all("SELECT XrefID, Description FROM t_xref WHERE Client=? AND Name='Stereotypes'", guid)
        if len(cur) == 1 and cur[0]["Description"] == beschrijving:
            return
        for x in cur:
            self.run("DELETE FROM t_xref WHERE XrefID=?", x["XrefID"])
        self.insert("t_xref", {"XrefID": g5(f"xref|{guid}"), "Name": "Stereotypes", "Type": soort,
                               "Visibility": "Public", "Partition": "0", "Description": beschrijving,
                               "Client": guid, "Supplier": "<none>"})

    def obj_tag(self, oid, prop, waarde, alleen_nieuw=False):
        v, n = memo(waarde)
        cur = self.one("SELECT PropertyID, Value, Notes FROM t_objectproperties WHERE Object_ID=? AND Property=?",
                       oid, prop)
        if cur is None:
            self.insert("t_objectproperties", {"Object_ID": oid, "Property": prop, "Value": v, "Notes": n,
                                               "ea_guid": g5(f"op|{oid}|{prop}")})
        elif not alleen_nieuw and (cur["Value"], cur["Notes"]) != (v, n):
            self.run("UPDATE t_objectproperties SET Value=?, Notes=? WHERE PropertyID=?", v, n, cur["PropertyID"])

    def attr_tag(self, aid, prop, waarde, alleen_nieuw=False):
        v, n = memo(waarde)
        cur = self.one("SELECT PropertyID, VALUE, NOTES FROM t_attributetag WHERE ElementID=? AND Property=?", aid, prop)
        if cur is None:
            self.insert("t_attributetag", {"ElementID": aid, "Property": prop, "VALUE": v, "NOTES": n,
                                           "ea_guid": g5(f"tag|{aid}|{prop}")})
        elif not alleen_nieuw and (cur["VALUE"], cur["NOTES"]) != (v, n):
            self.run("UPDATE t_attributetag SET VALUE=?, NOTES=? WHERE PropertyID=?", v, n, cur["PropertyID"])

    def verwijder_attribuut(self, aid):
        r = self.one("SELECT ea_guid FROM t_attribute WHERE ID=?", aid)
        if r is None:
            return 0
        self.run("DELETE FROM t_attributetag WHERE ElementID=?", aid)
        self.run("DELETE FROM t_xref WHERE Client=?", r["ea_guid"])
        return self.run("DELETE FROM t_attribute WHERE ID=?", aid)

    def verwijder_connector(self, cid):
        r = self.one("SELECT ea_guid FROM t_connector WHERE Connector_ID=?", cid)
        self.run("DELETE FROM t_diagramlinks WHERE ConnectorID=?", cid)
        self.run("DELETE FROM t_connectortag WHERE ElementID=?", cid)
        self.run("DELETE FROM t_xref WHERE Client=?", r["ea_guid"])
        self.run("DELETE FROM t_connector WHERE Connector_ID=?", cid)

    def pakket(self, naam, ouder):
        r = self.all("SELECT p.Package_ID, p.ea_guid FROM t_package p JOIN t_package q ON q.Package_ID=p.Parent_ID "
                     "WHERE p.Name=? AND q.Name=?", naam, ouder)
        if len(r) > 1:
            raise SystemExit(f"package {ouder} > {naam} is niet uniek; niets gewijzigd")
        return r[0] if r else None

    # -- 0. controle en inlezen ------------------------------------------------------------------
    def check(self):
        self.step("0. Controle van de vaste punten en inlezen")
        p = self.pakket(*PKG_MODEL_IMBOR)
        e = self.pakket(*PKG_ENUM)
        if p is None or e is None:
            raise SystemExit("package Model IMBOR of Enumeratiesoort niet gevonden; niets gewijzigd")
        self.p_cls, self.p_enum = p["Package_ID"], e["Package_ID"]
        p25 = self.pakket(*PKG_IMBOR2025)
        self.p_2025 = p25["Package_ID"] if p25 else None
        self.tpl_class = self.one("SELECT * FROM t_object WHERE upper(ea_guid)=upper(?) AND Name=?", *TPL_CLASS)
        self.tpl_attr = self.one("SELECT * FROM t_attribute WHERE upper(ea_guid)=upper(?) AND Name=?", *TPL_ATTR)
        self.tpl_gen = self.one("SELECT * FROM t_connector WHERE upper(ea_guid)=upper(?)", TPL_GEN[0])
        if not (self.tpl_class and self.tpl_attr and self.tpl_gen):
            raise SystemExit("sjabloon (Werknemer, naam of generalisatie) niet gevonden; niets gewijzigd")
        self.tpl_class_tags = self.all("SELECT Property, Value, Notes FROM t_objectproperties WHERE Object_ID=? "
                                       "ORDER BY PropertyID", self.tpl_class["Object_ID"])
        self.tpl_attr_tags = self.all("SELECT Property, VALUE, NOTES FROM t_attributetag WHERE ElementID=? "
                                      "ORDER BY PropertyID", self.tpl_attr["ID"])
        self.tpl_enum = self.one("SELECT * FROM t_object WHERE Package_ID=? AND Object_Type='Enumeration' "
                                 "ORDER BY Object_ID LIMIT 1", self.p_enum)
        self.tpl_enum_tags = self.all("SELECT Property, Value, Notes FROM t_objectproperties WHERE Object_ID=? "
                                      "ORDER BY PropertyID", self.tpl_enum["Object_ID"])
        self.tpl_waarde = self.one("SELECT a.* FROM t_attribute a JOIN t_object o ON o.Object_ID=a.Object_ID "
                                   "WHERE o.Package_ID=? AND a.Stereotype='Enumeratiewaarde' ORDER BY a.ID LIMIT 1",
                                   self.p_enum)
        self.dt = {}
        for naam, (doel, pkg, _) in TYPES.items():
            r = self.one("SELECT o.Object_ID FROM t_object o JOIN t_package p ON p.Package_ID=o.Package_ID "
                         "WHERE o.Name=? AND p.Name=?", doel, pkg)
            if r is None:
                raise SystemExit(f"datatype {doel} niet gevonden in {pkg}; niets gewijzigd")
            self.dt[naam] = r["Object_ID"]

        pk = [self.p_cls] + ([self.p_2025] if self.p_2025 else [])
        m = ", ".join("?" * len(pk))
        self.ggm_cls = {r["Name"]: r for r in self.all(
            f"SELECT * FROM t_object WHERE Package_ID IN ({m}) AND Object_Type='Class'", *pk)}
        for n in [BASIS] + BLIJVERS:
            if n not in self.ggm_cls:
                raise SystemExit(f"GGM-klasse {n} niet gevonden in Model IMBOR; niets gewijzigd")
        self.ggm_attr = {}
        for r in self.all(f"SELECT a.ID, a.Name, o.Name AS klasse FROM t_attribute a JOIN t_object o "
                          f"ON o.Object_ID=a.Object_ID WHERE o.Package_ID IN ({m}) AND o.Object_Type='Class'", *pk):
            self.ggm_attr[(r["klasse"], r["Name"])] = r["ID"]
        self.ggm_enum = {r["Name"]: r for r in self.all("SELECT * FROM t_object WHERE Package_ID=?", self.p_enum)}

        # bron
        self.s_cls = self.s.execute("SELECT * FROM t_object WHERE Stereotype='Objecttype' ORDER BY Name").fetchall()
        self.s_enum = self.s.execute("SELECT * FROM t_object WHERE Stereotype='Enumeratie' ORDER BY Name").fetchall()
        if len(self.s_cls) < 500 or len(self.s_enum) < 400:
            raise SystemExit("het bronmodel lijkt niet het gesnoeide beheerobjectenmodel; niets gewijzigd")
        self.s_naam = {r["Object_ID"]: r["Name"] for r in self.s_cls + self.s_enum}
        self.s_guid = {r["Object_ID"]: r["ea_guid"] for r in self.s_cls + self.s_enum}
        self.s_objtags = collections.defaultdict(dict)
        for r in self.s.execute("SELECT Object_ID, Property, Value, Notes FROM t_objectproperties"):
            self.s_objtags[r["Object_ID"]][r["Property"]] = tagwaarde(r["Value"], r["Notes"])
        self.s_attrtags = collections.defaultdict(dict)
        for r in self.s.execute("SELECT ElementID, Property, VALUE, NOTES FROM t_attributetag"):
            self.s_attrtags[r["ElementID"]][r["Property"]] = tagwaarde(r["VALUE"], r["NOTES"])
        self.s_attrs = collections.defaultdict(list)
        for r in self.s.execute("SELECT * FROM t_attribute ORDER BY Object_ID, Pos, ID"):
            self.s_attrs[r["Object_ID"]].append(r)
        self.t_oid = {}                       # bron-Object_ID -> doel-Object_ID
        self.say(f"bron: {len(self.s_cls)} objecttypen, {len(self.s_enum)} enumeraties; "
                 f"doel: {len(self.ggm_cls)} klassen en {len(self.ggm_enum)} enumeraties in de IMBOR-tak")

    # -- 1. enumeraties --------------------------------------------------------------------------
    def enumeraties(self):
        self.step("1. Enumeraties en enumeratiewaarden")
        x_enum = "@STEREO;Name=Enumeratie;FQName=VNGR SIM+Grouping NL::Enumeratie;@ENDSTEREO;"
        x_waarde = "@STEREO;Name=Enumeratiewaarde;FQName=VNGR SIM+Grouping NL::Enumeratiewaarde;@ENDSTEREO;"
        vervalt = {r["GGM-enumeratie"] for r in self.csv_enum if r["uitkomst"].startswith("vervalt")}
        self.enum_vervalt = vervalt
        for e in self.s_enum:
            cur = self.one("SELECT * FROM t_object WHERE upper(ea_guid)=upper(?)", e["ea_guid"])
            doc = e["Note"] or ""
            if cur is None:
                vals = {k: self.tpl_enum[k] for k in self.tpl_enum.keys() if k != "Object_ID"}
                vals.update({"Name": e["Name"], "Note": doc, "ea_guid": e["ea_guid"], "Package_ID": self.p_enum,
                             "Alias": None, "CreatedDate": self.now, "ModifiedDate": self.now, "Author": "Arjen Brienen"})
                oid = self.insert("t_object", vals)
                self.tel["enumeraties nieuw"] += 1
            else:
                oid = cur["Object_ID"]
                oud = cur["Name"]
                d = self.set("t_object", "Object_ID", oid, Name=e["Name"], Note=doc, Object_Type="Enumeration",
                             Stereotype="Enumeratie", Package_ID=self.p_enum)
                if "Name" in d:
                    n = self.run("UPDATE t_attribute SET Type=? WHERE Classifier=? AND Type=?", e["Name"], str(oid), oud)
                    self.tel["enumeraties hernoemd"] += 1
                    self.tel["attributen die de nieuwe enumeratienaam volgen"] += n
                if d:
                    self.set("t_object", "Object_ID", oid, ModifiedDate=self.now)
                self.tel["enumeraties bijgewerkt (bestaande GUID)"] += 1
            self.t_oid[e["Object_ID"]] = oid
            self.xref(e["ea_guid"], x_enum, "element property")
            for t in self.tpl_enum_tags:
                waarde = None if t["Property"] in GEMMA_TAGS else {"Herkomst": HERKOMST, "Herkomst definitie": HERKOMST,
                                                                 "Datum opname": DATUM_OPNAME}.get(t["Property"])
                self.obj_tag(oid, t["Property"], waarde, alleen_nieuw=True)
            for prop in OBJ_TAGS_MEE:
                if prop in self.s_objtags[e["Object_ID"]]:
                    self.obj_tag(oid, prop, self.s_objtags[e["Object_ID"]][prop])

            # waarden
            bestaand = {gk(r["ea_guid"]): r for r in self.all("SELECT * FROM t_attribute WHERE Object_ID=?", oid)}
            gehouden = set()
            bron = self.s_attrs[e["Object_ID"]]
            for pos, w in enumerate(bron):
                guid = w["ea_guid"]
                r = bestaand.get(gk(guid)) or self.one("SELECT * FROM t_attribute WHERE upper(ea_guid)=upper(?)", guid)
                if r is not None and r["Object_ID"] != oid:
                    eig = self.one("SELECT Name, Package_ID FROM t_object WHERE Object_ID=?", r["Object_ID"])
                    if eig["Package_ID"] == self.p_enum and eig["Name"] in vervalt:
                        self.run("UPDATE t_attribute SET Object_ID=? WHERE ID=?", oid, r["ID"])   # waarde verhuist
                        self.tel["waarden verhuisd uit een vervallende GGM-enumeratie"] += 1
                    else:                                    # GUID is bezet door een waarde die blijft
                        guid = self.s_attrtags[w["ID"]].get("Herkomst IMBOR EA_GUID") or g5(f"lit|{e['Name']}|{w['Name']}")
                        if self.one("SELECT 1 FROM t_attribute WHERE upper(ea_guid)=upper(?) AND Object_ID<>?", guid, oid):
                            guid = g5(f"lit|{e['Name']}|{w['Name']}|ggm")
                        r = self.one("SELECT * FROM t_attribute WHERE upper(ea_guid)=upper(?)", guid)
                        self.tel["waarden met eigen GUID (GGM-GUID blijft bij de waarde die blijft)"] += 1
                doel = {"Name": w["Name"], "Notes": w["Notes"] or "", "Pos": pos, "Stereotype": "Enumeratiewaarde",
                        "Type": None, "Classifier": None}
                if r is None:
                    vals = {k: self.tpl_waarde[k] for k in self.tpl_waarde.keys() if k != "ID"}
                    vals.update(doel)
                    vals.update({"Object_ID": oid, "ea_guid": guid})
                    aid = self.insert("t_attribute", vals)
                    self.tel["waarden nieuw"] += 1
                else:
                    aid = r["ID"]
                    self.set("t_attribute", "ID", aid, **doel)
                    self.tel["waarden bijgewerkt (bestaande GUID)"] += 1
                gehouden.add(aid)
                self.xref(guid, x_waarde, "attribute property")
                self.attr_tag(aid, "Toelichting", None, alleen_nieuw=True)
                for prop in WAARDE_TAGS_MEE:
                    if prop in self.s_attrtags[w["ID"]]:
                        self.attr_tag(aid, prop, self.s_attrtags[w["ID"]][prop])
            over = [r for r in self.all("SELECT ID, Name FROM t_attribute WHERE Object_ID=?", oid) if r["ID"] not in gehouden]
            if not bron:                                      # besluit 17: plaatshouder
                if len(over) == 1:                            # bestaande plaatshouder van het GGM hergebruiken
                    aid = over.pop()["ID"]
                    self.set("t_attribute", "ID", aid, Name=PLAATSHOUDER, Notes=PLAATSHOUDER_DEF, Pos=0)
                elif not self.one("SELECT 1 FROM t_attribute WHERE Object_ID=? AND Name=?", oid, PLAATSHOUDER):
                    vals = {k: self.tpl_waarde[k] for k in self.tpl_waarde.keys() if k != "ID"}
                    vals.update({"Object_ID": oid, "Name": PLAATSHOUDER, "Notes": PLAATSHOUDER_DEF, "Pos": 0,
                                 "ea_guid": g5(f"lit|{e['Name']}|{PLAATSHOUDER}")})
                    aid = self.insert("t_attribute", vals)
                    self.xref(vals["ea_guid"], x_waarde, "attribute property")
                    self.attr_tag(aid, "Toelichting", None, alleen_nieuw=True)
                self.tel["lege enumeraties met plaatshouderwaarde"] += 1
            for r in over:
                self.verwijder_attribuut(r["ID"])
                self.tel["GGM-waarden vervallen in gekoppelde enumeraties"] += 1
        for k in sorted(k for k in self.tel if k.startswith(("enumeraties", "waarden", "lege", "GGM-waarden", "attributen die"))):
            self.say(f"{k}: {self.tel[k]}")

    # -- 2. objecttypen --------------------------------------------------------------------------
    def objecttypen(self):
        self.step("2. Objecttypen")
        x = "@STEREO;Name=Objecttype;FQName=VNGR SIM+Grouping NL::Objecttype;@ENDSTEREO;"
        hernoemd = []
        for o in self.s_cls:
            cur = self.one("SELECT * FROM t_object WHERE upper(ea_guid)=upper(?)", o["ea_guid"])
            doc = o["Note"] or ""
            if cur is None:
                vals = {k: self.tpl_class[k] for k in self.tpl_class.keys() if k != "Object_ID"}
                vals.update({"Name": o["Name"], "Note": doc, "ea_guid": o["ea_guid"], "Package_ID": self.p_cls,
                             "Alias": None, "Stereotype": "Objecttype", "Status": "Proposed", "Abstract": "0",
                             "CreatedDate": self.now, "ModifiedDate": self.now, "Author": "Arjen Brienen"})
                oid = self.insert("t_object", vals)
                self.tel["objecttypen nieuw"] += 1
            else:
                oid = cur["Object_ID"]
                d = self.set("t_object", "Object_ID", oid, Name=o["Name"], Note=doc, Stereotype="Objecttype",
                             Package_ID=self.p_cls)
                if "Name" in d:
                    hernoemd.append(f"{cur['Name']} -> {o['Name']}")
                if d:
                    self.set("t_object", "Object_ID", oid, ModifiedDate=self.now)
                self.tel["objecttypen bijgewerkt (bestaande GUID)"] += 1
            self.t_oid[o["Object_ID"]] = oid
            self.xref(o["ea_guid"] if cur is None else cur["ea_guid"], x, "element property")
            for t in self.tpl_class_tags:
                prop = t["Property"]
                if prop in ("Herkomst", "Herkomst definitie"):
                    self.obj_tag(oid, prop, HERKOMST)
                elif prop == "Datum opname":
                    self.obj_tag(oid, prop, DATUM_OPNAME, alleen_nieuw=cur is not None)
                else:
                    self.obj_tag(oid, prop, None if prop in GEMMA_TAGS else tagwaarde(t["Value"], t["Notes"]),
                                 alleen_nieuw=True)
            for prop in OBJ_TAGS_MEE:
                if prop in self.s_objtags[o["Object_ID"]]:
                    self.obj_tag(oid, prop, self.s_objtags[o["Object_ID"]][prop])
        self.say(f"nieuw: {self.tel['objecttypen nieuw']}; bijgewerkt met behoud van Object_ID en GUID: "
                 f"{self.tel['objecttypen bijgewerkt (bestaande GUID)']}")
        for h in hernoemd:
            self.say(f"hernoemd: {h}")

    # -- 3. attributen ---------------------------------------------------------------------------
    def attributen(self):
        self.step("3. Attributen")
        x = "@STEREO;Name=Attribuutsoort;FQName=VNGR SIM+Grouping NL::Attribuutsoort;@ENDSTEREO;"
        s_enum_ids = {e["Object_ID"] for e in self.s_enum}
        s_enum_op_naam = {e["Name"]: e["Object_ID"] for e in self.s_enum}
        overgenomen = set()
        for o in self.s_cls:
            oid = self.t_oid[o["Object_ID"]]
            for pos, a in enumerate(self.s_attrs[o["Object_ID"]]):
                tags = self.s_attrtags[a["ID"]]
                cl = int(a["Classifier"]) if (a["Classifier"] or "").isdigit() else 0
                se = cl if cl in s_enum_ids else s_enum_op_naam.get(a["Type"])
                if se:
                    typ, classifier, lengte = self.s_naam[se], self.t_oid[se], None
                elif a["Type"] in TYPES:
                    typ, classifier, lengte = TYPES[a["Type"]][0], self.dt[a["Type"]], TYPES[a["Type"]][2]
                else:
                    raise SystemExit(f"onbekend datatype {a['Type']} bij {o['Name']}.{a['Name']}; niets gewijzigd")
                doel = {"Name": a["Name"], "Notes": a["Notes"] or "", "Type": typ, "Classifier": str(classifier),
                        "Stereotype": "Attribuutsoort", "Scope": "Public", "Pos": pos, "Object_ID": oid,
                        "LowerBound": str(a["LowerBound"] if a["LowerBound"] not in (None, "") else "0"),
                        "UpperBound": str(a["UpperBound"] if a["UpperBound"] not in (None, "") else "1")}
                cur = self.one("SELECT * FROM t_attribute WHERE upper(ea_guid)=upper(?)", a["ea_guid"])
                if cur is None:
                    vals = {k: self.tpl_attr[k] for k in self.tpl_attr.keys() if k != "ID"}
                    vals.update(doel)
                    vals.update({"Default": "", "Style": "", "Length": 0, "ea_guid": a["ea_guid"]})
                    aid, guid = self.insert("t_attribute", vals), a["ea_guid"]
                    self.tel["attributen nieuw"] += 1
                else:
                    aid, guid = cur["ID"], cur["ea_guid"]
                    d = self.set("t_attribute", "ID", aid, **doel)
                    if "Object_ID" in d:
                        self.tel["attributen verhuisd naar de IMBOR 2025-klasse (bestaande GUID)"] += 1
                    self.tel["attributen bijgewerkt (bestaande GUID)"] += 1
                    overgenomen.add(aid)
                self.xref(guid, x, "attribute property")
                over = {"Herkomst": HERKOMST, "Herkomst definitie": HERKOMST}
                for bron, naar in ATTR_TAGS_UIT_IMBOR.items():
                    if tags.get(bron):
                        over[naar] = tags[bron]
                for t in self.tpl_attr_tags:
                    prop = t["Property"]
                    if prop in over:
                        self.attr_tag(aid, prop, over[prop])
                    elif prop == "Datum opname":
                        self.attr_tag(aid, prop, DATUM_OPNAME, alleen_nieuw=cur is not None)
                    elif prop == "Lengte":
                        self.attr_tag(aid, prop, lengte, alleen_nieuw=True)
                    else:
                        self.attr_tag(aid, prop, tagwaarde(t["VALUE"], t["NOTES"]), alleen_nieuw=True)
                for bron, naar in ATTR_TAGS_MEE.items():
                    if bron in tags:
                        self.attr_tag(aid, naar, tags[bron])

        # GGM-attributen zonder tegenhanger: vervallen of blijven volgens de match
        weg = {}
        for r in self.csv_attr:
            sleutel = (r["GGM-klasse"], r["GGM-attribuut"])
            aid = self.ggm_attr.get(sleutel)
            if aid is None:
                continue                                    # tweede run: al verwerkt
            u = r["uitkomst"]
            if u == "vervalt":
                weg[aid] = "vervalt (geen tegenhanger in IMBOR 2025)"
            elif u.startswith(("blijft (tegenhanger", "vervalt op Beheerobject")):
                if r["GUID blijft"] != "ja":
                    weg[aid] = "vervalt (zelfde IMBOR 2025-attribuut als een ander GGM-attribuut)"
                elif aid not in overgenomen and self.one("SELECT 1 FROM t_attribute WHERE ID=?", aid):
                    self.meld.append(f"attribuut {sleutel[0]}.{sleutel[1]} heeft een tegenhanger maar is niet overgenomen")
        for klasse, namen in DUBBEL.items():
            for n in namen:
                aid = self.ggm_attr.get((klasse, n))
                if aid is not None:
                    weg[aid] = f"vervalt (dubbel geërfd via {klasse}, besluit 9)"
        for aid, reden in weg.items():
            if aid in overgenomen:
                self.meld.append(f"attribuut-ID {aid} zou vervallen maar is overgenomen; niet verwijderd")
                continue
            if self.verwijder_attribuut(aid):
                self.tel["GGM-attributen " + reden] += 1
        for k in sorted(k for k in self.tel if k.startswith(("attributen ", "GGM-attributen"))):
            self.say(f"{k}: {self.tel[k]}")

    # -- 4. generalisaties -----------------------------------------------------------------------
    def generalisaties(self):
        self.step("4. Generalisaties")
        x = "@STEREO;Name=Generalisatie;FQName=VNGR SIM+Grouping NL::Generalisatie;@ENDSTEREO;"
        imbor_ids = set(self.t_oid[o["Object_ID"]] for o in self.s_cls)
        blijf_ids = {self.ggm_cls[n]["Object_ID"] for n in BLIJVERS}
        basis = self.ggm_cls[BASIS]["Object_ID"]
        geo = self.one("SELECT Object_ID FROM t_object WHERE Name='Geo-object' AND Package_ID=? AND Stereotype='Objecttype'",
                       self.p_cls)["Object_ID"]
        direct = {}
        for r in self.s.execute("SELECT Start_Object_ID, End_Object_ID, ea_guid FROM t_connector "
                                "WHERE Connector_Type='Generalization' AND Stereotype='mixin'"):
            direct[(self.t_oid[r["Start_Object_ID"]], self.t_oid[r["End_Object_ID"]])] = r["ea_guid"]
        direct[(geo, basis)] = g5("gen|Geo-object|Beheerobject")
        # bestaande generalisaties van de IMBOR-tak
        for r in self.all("SELECT * FROM t_connector WHERE Connector_Type='Generalization'"):
            s, e = r["Start_Object_ID"], r["End_Object_ID"]
            if s in blijf_ids and e == basis:               # besluit 10: de acht hangen onder Geo-object
                self.run("UPDATE t_connector SET End_Object_ID=? WHERE Connector_ID=?", geo, r["Connector_ID"])
                self.tel["blijvende klassen omgehangen naar Geo-object"] += 1
            elif s in imbor_ids and e in blijf_ids:
                self.tel["behouden: IMBOR 2025-klasse onder blijvende GGM-klasse"] += 1
            elif s in blijf_ids and e in imbor_ids:
                self.tel["behouden: blijvende GGM-klasse onder IMBOR 2025-klasse"] += 1
            elif s in imbor_ids and (e in imbor_ids or e == basis):
                if (s, e) in direct:
                    self.tel["behouden: ook direct in IMBOR 2025"] += 1
                else:
                    self.verwijder_connector(r["Connector_ID"])
                    self.tel["vervallen: oude generalisatie"] += 1
        for (s, e), guid in direct.items():
            if self.one("SELECT 1 FROM t_connector WHERE Connector_Type='Generalization' AND Start_Object_ID=? "
                        "AND End_Object_ID=?", s, e):
                continue
            vals = {k: self.tpl_gen[k] for k in self.tpl_gen.keys() if k != "Connector_ID"}
            if self.one("SELECT 1 FROM t_connector WHERE upper(ea_guid)=upper(?)", guid):
                guid = g5(f"gen|{s}|{e}|{guid}")
            vals.update({"Start_Object_ID": s, "End_Object_ID": e, "DiagramID": 0, "Notes": None, "Name": None,
                         "Stereotype": "Generalisatie", "ea_guid": guid})
            self.insert("t_connector", vals)
            self.xref(guid, x, "connector property")
            self.tel["nieuw: directe generalisatie"] += 1
        for r in self.all("SELECT ea_guid FROM t_connector WHERE Connector_Type='Generalization' AND Stereotype='Generalisatie' "
                          "AND (Start_Object_ID IN (SELECT Object_ID FROM t_object WHERE Package_ID=?))", self.p_cls):
            self.xref(r["ea_guid"], x, "connector property")
        for k in sorted(k for k in self.tel if k.startswith(("blijvende", "behouden:", "vervallen: oude", "nieuw: directe"))):
            self.say(f"{k}: {self.tel[k]}")

    def behouden_dubbel(self):
        """Besluit 9, zonder verlies: een behouden GGM-attribuut vervalt op een IMBOR 2025-klasse als een voorouder
        een behouden GGM-attribuut met dezelfde naam heeft (in IMBOR 2025 is de klasse subtype geworden)."""
        imbor_guids = {gk(a["ea_guid"]) for o in self.s_cls for a in self.s_attrs[o["Object_ID"]]}
        ids = [self.t_oid[o["Object_ID"]] for o in self.s_cls]
        sup = collections.defaultdict(set)
        for r in self.all("SELECT Start_Object_ID, End_Object_ID FROM t_connector WHERE Connector_Type='Generalization'"):
            sup[r["Start_Object_ID"]].add(r["End_Object_ID"])

        def voorouders(i, uit=None):
            uit = set() if uit is None else uit
            for x in sup[i]:
                if x not in uit:
                    uit.add(x)
                    voorouders(x, uit)
            return uit
        behouden = collections.defaultdict(dict)             # Object_ID -> {naam: ID}, alleen op IMBOR 2025-klassen
        for i in ids:
            for r in self.all("SELECT ID, Name, ea_guid FROM t_attribute WHERE Object_ID=?", i):
                if gk(r["ea_guid"]) not in imbor_guids:
                    behouden[i][r["Name"].lower()] = r["ID"]
        naam = {r["Object_ID"]: r["Name"] for r in self.all("SELECT Object_ID, Name FROM t_object")}
        for i in ids:
            for n, aid in list(behouden[i].items()):
                boven = [x for x in voorouders(i) if n in behouden.get(x, {})]
                if boven and self.verwijder_attribuut(aid):
                    self.tel["GGM-attributen vervalt (behouden attribuut staat ook op een voorouder)"] += 1
                    self.say(f"{naam[i]}.{n} vervalt: staat ook op {naam[boven[0]]}")

    def volgorde(self):
        """Behouden GGM-attributen achter de IMBOR 2025-attributen zetten."""
        for o in self.s_cls:
            oid = self.t_oid[o["Object_ID"]]
            n = len(self.s_attrs[o["Object_ID"]])
            imbor = {gk(a["ea_guid"]) for a in self.s_attrs[o["Object_ID"]]}
            rest = [r for r in self.all("SELECT ID, ea_guid, Name FROM t_attribute WHERE Object_ID=? ORDER BY Name", oid)
                    if gk(r["ea_guid"]) not in imbor]
            for i, r in enumerate(rest):
                self.set("t_attribute", "ID", r["ID"], Pos=n + i)
            self.tel["GGM-attributen behouden op IMBOR 2025-klassen"] += len(rest)
        self.say(f"GGM-attributen behouden op IMBOR 2025-klassen: {self.tel['GGM-attributen behouden op IMBOR 2025-klassen']}")

    # -- 5. vervallende GGM-enumeraties en het lege package --------------------------------------
    def opruimen(self):
        self.step("5. Vervallende GGM-enumeraties en package Model IMBOR 2025")
        for naam in sorted(self.enum_vervalt):
            r = self.one("SELECT Object_ID, ea_guid FROM t_object WHERE Name=? AND Package_ID=?", naam, self.p_enum)
            if r is None:
                continue
            gebruik = self.all("SELECT o.Name AS k, a.Name AS a FROM t_attribute a JOIN t_object o ON o.Object_ID=a.Object_ID "
                               "WHERE a.Classifier=? OR (a.Type=? AND a.Object_ID<>?)", str(r["Object_ID"]), naam, r["Object_ID"])
            if gebruik:
                self.tel["GGM-enumeraties behouden: nog in gebruik"] += 1
                self.meld.append(f"enumeratie {naam} blijft: nog gebruikt door {gebruik[0]['k']}.{gebruik[0]['a']}"
                                 + (f" en {len(gebruik) - 1} andere" if len(gebruik) > 1 else ""))
                continue
            for a in self.all("SELECT ID FROM t_attribute WHERE Object_ID=?", r["Object_ID"]):
                self.verwijder_attribuut(a["ID"])
            self.run("DELETE FROM t_objectproperties WHERE Object_ID=?", r["Object_ID"])
            self.run("DELETE FROM t_xref WHERE Client=?", r["ea_guid"])
            self.run("DELETE FROM t_diagramobjects WHERE Object_ID=?", r["Object_ID"])
            self.run("DELETE FROM t_object WHERE Object_ID=?", r["Object_ID"])
            self.tel["GGM-enumeraties vervallen"] += 1
        self.say(f"vervallen: {self.tel['GGM-enumeraties vervallen']}; nog in gebruik en dus behouden: "
                 f"{self.tel['GGM-enumeraties behouden: nog in gebruik']}")
        if self.p_2025 is not None:
            rest = (self.one("SELECT COUNT(*) FROM t_object WHERE Package_ID=?", self.p_2025)[0]
                    + self.one("SELECT COUNT(*) FROM t_diagram WHERE Package_ID=?", self.p_2025)[0]
                    + self.one("SELECT COUNT(*) FROM t_package WHERE Parent_ID=?", self.p_2025)[0])
            if rest:
                self.meld.append(f"package Model IMBOR 2025 is niet leeg ({rest} elementen) en blijft staan")
            else:
                g = self.one("SELECT ea_guid FROM t_package WHERE Package_ID=?", self.p_2025)["ea_guid"]
                self.run("DELETE FROM t_objectproperties WHERE Object_ID IN (SELECT Object_ID FROM t_object "
                         "WHERE ea_guid=? AND Object_Type='Package')", g)
                self.run("DELETE FROM t_xref WHERE Client=?", g)
                self.run("DELETE FROM t_object WHERE ea_guid=? AND Object_Type='Package'", g)
                self.run("DELETE FROM t_package WHERE Package_ID=?", self.p_2025)
                self.say("package Model IMBOR 2025 is leeg en vervallen")

    # -- 6. diagram ------------------------------------------------------------------------------
    def diagram(self):
        self.step(f"6. Diagram '{DIAGRAM_HOOFD}'")
        d = self.one("SELECT Diagram_ID FROM t_diagram WHERE Name=?", DIAGRAM_HOOFD)
        if d is None:
            self.meld.append(f"diagram {DIAGRAM_HOOFD} niet gevonden")
            return
        dia = d["Diagram_ID"]
        box = self.one("SELECT MIN(RectLeft) AS l, MAX(RectRight) AS r, MIN(RectBottom) AS b, MAX(Sequence) AS s "
                       "FROM t_diagramobjects WHERE Diagram_ID=?", dia)
        stijl = self.one("SELECT ObjectStyle FROM t_diagramobjects WHERE Diagram_ID=? LIMIT 1", dia)["ObjectStyle"] or ""
        rest = ";".join(p for p in stijl.split(";") if p and not p.startswith("DUID=")) + (";" if stijl else "")
        links, top, seq, n = box["l"], box["b"] - 60, box["s"] or 0, 0
        for naam in TUSSENLAGEN:
            o = self.one("SELECT Object_ID FROM t_object WHERE Name=? AND Package_ID=? AND Stereotype='Objecttype'",
                         naam, self.p_cls)
            if o is None or self.one("SELECT 1 FROM t_diagramobjects WHERE Diagram_ID=? AND Object_ID=?", dia, o["Object_ID"]):
                continue
            seq += 1
            self.insert("t_diagramobjects", {"Diagram_ID": dia, "Object_ID": o["Object_ID"], "RectTop": top,
                                             "RectLeft": links + n * 220, "RectRight": links + n * 220 + 180,
                                             "RectBottom": top - 90, "Sequence": seq,
                                             "ObjectStyle": "DUID=" + uuid.uuid4().hex[:8].upper() + ";" + rest})
            n += 1
        if n:
            self.set("t_diagram", "Diagram_ID", dia, ModifiedDate=self.now)
        self.say(f"{n} tussenlagen toegevoegd onder de bestaande vakken; de lijnen tekent EA bij het openen")

    # -- 7. eindcontrole -------------------------------------------------------------------------
    def verify(self):
        self.step("7. Eindcontrole")
        p = []
        ids = [self.t_oid[o["Object_ID"]] for o in self.s_cls]
        self.c.execute("CREATE TEMP TABLE IF NOT EXISTS imbor(id INTEGER PRIMARY KEY)")
        self.c.execute("DELETE FROM imbor")
        self.c.executemany("INSERT INTO imbor VALUES(?)", [(i,) for i in ids])
        q = lambda sql, *a: self.one(sql, *a)[0]
        n = q("SELECT COUNT(*) FROM t_object WHERE Object_ID IN (SELECT id FROM imbor) AND "
              "(Stereotype<>'Objecttype' OR Package_ID<>? OR Note IS NULL OR trim(Note)='')", self.p_cls)
        if n:
            p.append(f"{n} objecttypen zonder stereotype, definitie of in het verkeerde package")
        self.c.execute("CREATE TEMP TABLE IF NOT EXISTS sattr(g TEXT PRIMARY KEY)")
        self.c.execute("DELETE FROM sattr")
        self.c.executemany("INSERT OR IGNORE INTO sattr VALUES(?)",
                           [(gk(a["ea_guid"]),) for o in self.s_cls for a in self.s_attrs[o["Object_ID"]]])
        m3 = ("SELECT COUNT(*) FROM t_attribute a LEFT JOIN t_object c ON c.Object_ID=CAST(a.Classifier AS INTEGER) "
              "WHERE a.Object_ID IN (SELECT id FROM imbor) AND (a.Stereotype<>'Attribuutsoort' OR c.Name IS NULL OR c.Name<>a.Type) "
              "AND upper(trim(a.ea_guid, '{{}}')) {} (SELECT g FROM sattr)")
        n = q(m3.format("IN"))
        if n:
            p.append(f"{n} IMBOR 2025-attributen zonder «Attribuutsoort» of met een datatype zonder passende classifier (m3)")
        n = q(m3.format("NOT IN"))
        if n:
            self.meld.append(f"{n} behouden GGM-attributen hebben een datatype zonder classifier (m3); dat was al zo")
        m1 = ("SELECT COUNT(*) FROM t_attribute a WHERE a.Object_ID IN (SELECT id FROM imbor) AND "
              "(a.Notes IS NULL OR trim(a.Notes)='') AND upper(trim(a.ea_guid, '{{}}')) {} (SELECT g FROM sattr)")
        n = q(m1.format("IN"))
        if n:
            p.append(f"{n} IMBOR 2025-attributen zonder definitie (m1)")
        n = q(m1.format("NOT IN"))
        if n:
            self.meld.append(f"{n} behouden GGM-attributen hebben geen definitie (m1); dat was al zo")
        n = q("SELECT COUNT(*) FROM t_attribute a WHERE a.Object_ID IN (SELECT id FROM imbor) AND "
              "(a.LowerBound IS NULL OR a.LowerBound='' OR a.UpperBound IS NULL OR a.UpperBound='')")
        if n:
            p.append(f"{n} attributen zonder kardinaliteit (m7)")
        n = q("SELECT COUNT(*) FROM t_object o WHERE o.Package_ID=? AND o.Object_Type='Enumeration' AND NOT EXISTS "
              "(SELECT 1 FROM t_attribute a WHERE a.Object_ID=o.Object_ID)", self.p_enum)
        if n:
            p.append(f"{n} lege enumeraties (m5)")
        # elk objecttype heeft (eigen of geërfd) een attribuut (m4) en alle bronattributen zijn er
        sup = collections.defaultdict(set)
        for r in self.all("SELECT Start_Object_ID, End_Object_ID FROM t_connector WHERE Connector_Type='Generalization'"):
            sup[r["Start_Object_ID"]].add(r["End_Object_ID"])
        eigen = collections.Counter(r[0] for r in self.all("SELECT Object_ID FROM t_attribute"))

        def voorouders(i, uit=None):
            uit = set() if uit is None else uit
            for x in sup[i]:
                if x not in uit:
                    uit.add(x)
                    voorouders(x, uit)
            return uit
        leeg = [i for i in ids if not eigen[i] and not any(eigen[x] for x in voorouders(i))]
        if leeg:
            p.append(f"{len(leeg)} objecttypen zonder eigen of geërfd attribuut (m4)")
        basis = self.ggm_cls[BASIS]["Object_ID"]
        niet = sorted(self.one("SELECT Name FROM t_object WHERE Object_ID=?", i)[0] for i in ids if basis not in voorouders(i))
        if niet == sorted(DRAGERS):
            self.say("dragers zonder Beheerobject als voorouder, zoals bedoeld: " + ", ".join(niet))
        elif niet:
            p.append(f"IMBOR 2025-objecttypen die geen Beheerobject zijn: {', '.join(niet[:10])}")
        for nm in BLIJVERS:
            if basis not in voorouders(self.ggm_cls[nm]["Object_ID"]):
                p.append(f"blijvende klasse {nm} is geen Beheerobject meer")
        mis = 0
        for o in self.s_cls:
            for a in self.s_attrs[o["Object_ID"]]:
                r = self.one("SELECT Object_ID FROM t_attribute WHERE upper(ea_guid)=upper(?)", a["ea_guid"])
                if r is None or r["Object_ID"] != self.t_oid[o["Object_ID"]]:
                    mis += 1
        if mis:
            p.append(f"{mis} IMBOR 2025-attributen staan niet op hun klasse")
        n = q("SELECT COUNT(*) FROM (SELECT upper(ea_guid) g FROM (SELECT ea_guid FROM t_object UNION ALL SELECT ea_guid "
              "FROM t_attribute UNION ALL SELECT ea_guid FROM t_connector) GROUP BY 1 HAVING COUNT(*)>1)")
        if n:
            p.append(f"{n} dubbele GUID's")
        for tabel, sql in (("attribuuttags", "SELECT COUNT(*) FROM t_attributetag WHERE ElementID NOT IN (SELECT ID FROM t_attribute)"),
                           ("attributen", "SELECT COUNT(*) FROM t_attribute WHERE Object_ID NOT IN (SELECT Object_ID FROM t_object)"),
                           ("connectoren", "SELECT COUNT(*) FROM t_connector WHERE Start_Object_ID NOT IN (SELECT Object_ID FROM t_object) "
                                           "OR End_Object_ID NOT IN (SELECT Object_ID FROM t_object)"),
                           ("diagramobjecten", "SELECT COUNT(*) FROM t_diagramobjects WHERE Object_ID NOT IN (SELECT Object_ID FROM t_object)"),
                           ("diagramlinks", "SELECT COUNT(*) FROM t_diagramlinks WHERE ConnectorID NOT IN (SELECT Connector_ID FROM t_connector)"),
                           ("classifiers", "SELECT COUNT(*) FROM t_attribute WHERE Classifier GLOB '[1-9]*' AND CAST(Classifier AS INTEGER) "
                                           "NOT IN (SELECT Object_ID FROM t_object)")):
            n = q(sql)
            if n:
                p.append(f"{n} wezen: {tabel}")
        nb = q("SELECT COUNT(*) FROM t_attribute WHERE Object_ID=?", basis)
        na = q("SELECT COUNT(*) FROM t_connector WHERE Connector_Type='Association' AND (Start_Object_ID IN (SELECT id FROM imbor) "
               "OR End_Object_ID IN (SELECT id FROM imbor) OR Start_Object_ID=? OR End_Object_ID=?)", basis, basis)
        self.say(f"{len(ids)} objecttypen in Model IMBOR uit IMBOR 2025; Beheerobject houdt {nb} attributen; "
                 f"{na} associaties met de rest van het GGM")
        self.say(f"generalisaties in het hele model: {q('SELECT COUNT(*) FROM t_connector WHERE Connector_Type=?', 'Generalization')}")
        for m in self.meld:
            self.say(f"LET OP: {m}")
        for x in p:
            self.say(f"AFWIJKING: {x}")
        return len(p)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("qea", help="pad naar de .qea (SQLite) van het GGM")
    ap.add_argument("--imbor", required=True, help="pad naar 'IMBOR 2025 beheerobjecten - gesnoeid.qea'")
    ap.add_argument("--attributen", default=str(CSV_ATTR), help="match-CSV van de attributen")
    ap.add_argument("--enumeraties", default=str(CSV_ENUM), help="match-CSV van de enumeraties")
    ap.add_argument("--proef", help="proefdraai op een kopie die bewaard blijft op dit pad")
    ap.add_argument("--apply", action="store_true", help="wijzigingen vastleggen in de echte .qea")
    args = ap.parse_args()
    if args.apply and args.proef:
        raise SystemExit("kies --proef of --apply, niet beide")

    target = args.qea
    if args.proef:
        if pathlib.Path(args.proef).resolve() == pathlib.Path(args.qea).resolve():
            raise SystemExit("--proef mag niet het echte bestand zijn")
        shutil.copyfile(args.qea, args.proef)
        target = args.proef
    elif not args.apply:
        tmp = tempfile.NamedTemporaryFile(prefix="fix_imbor_2025-", suffix=".qea", delete=False)
        tmp.close()
        shutil.copyfile(args.qea, tmp.name)
        target = tmp.name
    csv_attr = list(csv.DictReader(open(args.attributen, encoding="utf-8")))
    csv_enum = list(csv.DictReader(open(args.enumeraties, encoding="utf-8")))
    bron = sqlite3.connect("file:" + args.imbor.replace("%", "%25").replace(" ", "%20").replace("#", "%23")
                           .replace("?", "%3f") + "?mode=ro", uri=True)
    conn = sqlite3.connect(target, isolation_level=None)
    conn.execute("BEGIN")
    f = Fixer(conn, bron, csv_attr, csv_enum)
    try:
        f.check()
        f.enumeraties()
        f.objecttypen()
        f.attributen()
        f.generalisaties()
        f.behouden_dubbel()
        f.volgorde()
        f.opruimen()
        f.diagram()
        problems = f.verify()
    except BaseException:
        conn.execute("ROLLBACK")
        conn.close()
        if not args.apply:
            pathlib.Path(target).unlink(missing_ok=True)
        raise

    print(f"\n{f.changes} gewijzigde rijen; {problems} afwijking(en) in de eindcontrole")
    if args.proef or (args.apply and problems == 0):
        conn.execute("COMMIT")
        ok = conn.execute("PRAGMA integrity_check").fetchone()[0]
        conn.close()
        print(f"{'TOEGEPAST' if args.apply else 'PROEFKOPIE'} vastgelegd in {target}; integrity_check: {ok}")
        return 0 if ok == "ok" else 1
    conn.execute("ROLLBACK")
    conn.close()
    if args.apply:
        print("NIET toegepast: de eindcontrole meldt afwijkingen")
        return 1
    pathlib.Path(target).unlink(missing_ok=True)
    print("DRY-RUN op een tijdelijke kopie: niets opgeslagen (gebruik --proef of --apply)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
