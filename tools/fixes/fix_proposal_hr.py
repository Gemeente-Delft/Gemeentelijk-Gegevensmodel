#!/usr/bin/env python3
"""Proposal HR: aanstelling, inzet en verzuim (wijzigingsvoorstel v0.5, 18 november 2026).

Voert het wijzigingsvoorstel voor Model HR door in de v3.0.0-.qea. Het voorstel voegt de
uitbreiding voor het Verzuimportaal (VNG Risicobeheer) samen met de aanpassingen W1 tot en met
W12 uit de verkenning voor Venster voor Bedrijfsvoering. De inhoud (definities, toelichtingen,
kenmerken, waardelijsten en associaties) staat in fix_proposal_hr.json naast dit script.

Wat het script doet:

  1. Dienstverband wordt Arbeidsovereenkomst (zelfde element, zelfde ea_guid) en subtype van het
     nieuwe abstracte objecttype Aanstellingscontract; daarnaast de nieuwe objecttypen
     Inhuurovereenkomst, OverigeAanstelling, Looncomponent en Opleidingsbudget.
  2. De associaties 'soort verzuim' en 'soort verlof' en de objecttypen Verzuimsoort en
     Verlofsoort vervallen; beide worden een enumeratie met dezelfde naam.
  3. Veertien enumeraties in Model HR, met een definitie per waarde.
  4. Kenmerken: nieuwe kenmerken, gecorrigeerde datatypen en kardinaliteiten, en een definitie
     en toelichting voor elk kenmerk van de geraakte objecttypen. datumStart, datumEinde en
     urenPerWeek verhuizen van Dienstverband naar Aanstellingscontract (zelfde ea_guid).
  5. Associaties: verhuisd naar Aanstellingscontract, 'aantal volgens inzet' omgekeerd tot
     'heeft inzet', herstelde multipliciteiten, nieuwe associaties (ook naar Leverancier en
     Contract in Model Inkoop) en de drie generalisaties; overal «Relatiesoort», leesrichting,
     definitie en de MIM-tagset.
  6. Diagrammen: op 'Domain Objects' en 'Bezetting en Formatie' neemt Aanstellingscontract de
     plaats in van Dienstverband, zodat de verhuisde associaties getekend blijven. Een nieuw
     diagram 'Aanstelling en inzet' toont de subtypen, de inzet en de koppeling met Model Inkoop.
     Verder vervallen alleen de links die niet meer getekend kunnen worden. De nieuwe kenmerken
     en de vervallen objecttypen vragen geen handwerk; de diagramafbeeldingen in docs/ wel
     (export uit Enterprise Architect).
  7. Eindcontrole op de cookbookregels m1, m3, m4, m5 en m7 en de MIM-stereotypen.

Gebruik (Enterprise Architect gesloten, back-up gemaakt):

    python3 -I tools/fixes/fix_proposal_hr.py "v3.0.0/Gemeentelijk Gegevensmodel.qea"            # dry-run op een kopie
    python3 -I tools/fixes/fix_proposal_hr.py "v3.0.0/Gemeentelijk Gegevensmodel.qea" --apply

Het script is idempotent: een tweede run meldt 0 gewijzigde rijen. Alles gebeurt in één
transactie; bij een fout of een afwijking in de eindcontrole wordt niets vastgelegd.
"""
import argparse
import json
import pathlib
import re
import shutil
import sqlite3
import tempfile
import uuid
from datetime import datetime

# --- Vaste punten en sjablonen in de v3.0.0-.qea (ea_guid, verwachte naam) -----------------------
PKG_MODEL = ("{9ADEFB08-F150-4278-8D32-32465C57E8A7}", "Model HR")
PKG_DIAGRAM = ("{CBDBF4A5-72BE-4e6b-9028-141B290AEEAA}", "Diagram")
DIENSTVERBAND = "{63FF86E2-1BB0-48f6-8D95-3D82E8D2FA06}"
MEDEWERKER = ("{16EB3936-03CB-4854-9CD8-9F0911EEA51B}", "Medewerker")
TPL_CLASS = ("{BBBB63AC-B546-409b-B6D4-53DB561253B7}", "Werknemer")
TPL_ATTR = ("{96DB65D5-F296-4d9b-857F-8327DFF570DE}", "naam")
TPL_ENUM = ("{A030D866-E2E7-4854-ACFD-C62DB3ABDA38}", "Applicatiecategorie")
TPL_LITERAL = ("{EE0C3E87-BCB5-499e-ABBB-CB158AB71B84}", "Kernapplicatie")
TPL_ASSOC = ("{87F9EA19-0A1D-4c3f-ADCA-C8F48F216312}", "kan leiden tot")
TPL_ASSOC_TAGS = ("{1778947E-A0EE-C776-2C1C-281C33036576}", "leidt tot")
TPL_GEN = ("{05E467BB-6588-411b-9079-294A9FA41A1F}", None)
TPL_DIAGRAM = ("{891372E6-27FB-442d-9CC4-08C2659E8C53}", "Domain Objects")

AUTHOR = "Arjen Brienen"
HERKOMST = "Proposal HR: aanstelling, inzet en verzuim (Verzuimportaal en Venster voor Bedrijfsvoering, 2026)"
DATUM_OPNAME = "18 november 2026"
GEMMA_TAGS = {"GEMMA alternate name", "GEMMA bron", "GEMMA definitie", "GEMMA guid", "GEMMA naam",
              "GEMMA synoniemen", "GEMMA toelichting", "GEMMA type", "GEMMA url", "Datum tijd export"}
EXTERN = {"Leverancier": "Model Inkoop", "Contract": "Model Inkoop",
          "VestigingVanZaakbehandelendeOrganisatie": "Model Kern RGBZ"}

# Kenmerken die onder een andere naam bestaan: (objecttype, nieuwe naam) -> oude naam.
OUDE_NAMEN = {("Formatieplaats", "urenPerWeek"): "uren per week"}
# Kenmerken die van Dienstverband naar het nieuwe supertype verhuizen.
VERHUIZEN = {("Aanstellingscontract", n): "Arbeidsovereenkomst" for n in ("datumStart", "datumEinde", "urenPerWeek")}
# Kenmerken die vervallen: (objecttype, naam).
KENMERKEN_VERVALLEN = [("Geweldsincident", "type")]
# Associaties die onder een andere naam of tussen andere objecttypen bestaan:
# (naam, van, naar) -> (bestaande naam, bestaand begin, bestaand eind); de richting mag omgekeerd zijn.
BESTAANDE_ASSOCIATIES = {
    ("heeft aanstellingscontract", "Werknemer", "Aanstellingscontract"):
        ("medewerker heeft dienstverband", "Werknemer", "Arbeidsovereenkomst"),
    ("conform functie", "Aanstellingscontract", "Functie"):
        ("dienstverband conform functie", "Arbeidsovereenkomst", "Functie"),
    ("heeft inzet", "Aanstellingscontract", "Inzet"): ("aantal volgens inzet", "Inzet", "Arbeidsovereenkomst"),
    ("onderdeel van", "Aanstellingscontract", "OrganisatorischeEenheidHR"):
        ("onderdeel van", "Arbeidsovereenkomst", "OrganisatorischeEenheidHR"),
    ("toegewezen aan", "Formatieplaats", "Aanstellingscontract"):
        ("toegewezen aan", "Formatieplaats", "Arbeidsovereenkomst"),
    ("is op vestiging", "Aanstellingscontract", "VestigingVanZaakbehandelendeOrganisatie"):
        ("is op vestiging", "Arbeidsovereenkomst", "VestigingVanZaakbehandelendeOrganisatie"),
}
# Associatie die alleen van eindpunt wisselt (niet in het voorstel beschreven): Uren - Dienstverband.
MEEVERHUIZEN = [("aantal volgens inzet", "Uren", "Arbeidsovereenkomst", "Aanstellingscontract")]
OBJECTTYPEN_VERVALLEN = ["Verzuimsoort", "Verlofsoort"]

DIAGRAM = "Aanstelling en inzet"
DIAGRAMMEN_VERVANGEN = ["Domain Objects", "Bezetting en Formatie"]
DIAGRAM_OBJECT_STYLE = ("NSL=0;BCol=-1;BFol=-1;LCol=-1;LWth=-1;fontsz=0;bold=0;black=0;italic=0;ul=0;charset=0;"
                        "pitch=0;AttPro=0;AttPri=0;AttPub=0;AttPkg=0;OpPro=0;OpPri=0;OpPub=0;OpPkg=0;AttCustom=0;"
                        "OpCustom=0;RzO=1;")
GEOMETRY = "SX=0;SY=0;EX=0;EY=0;EDGE=1;$LLB=;LLT=;LMT=;LMB=;LRT=;LRB=;IRHS=;ILHS=;"
# objecttype -> (midden x, bovenkant y, breedte)
LAYOUT = {
    "Medewerker": (130, 60, 190), "Werknemer": (430, 60, 240), "Rol": (1503, 60, 300),
    "Aanstellingscontract": (430, 300, 290), "Functie": (980, 300, 300),
    "Arbeidsovereenkomst": (200, 545, 352), "Inhuurovereenkomst": (500, 545, 220), "OverigeAanstelling": (705, 545, 170),
    "Inzet": (1090, 560, 300), "OrganisatorischeEenheidHR": (1503, 560, 300),
    "Looncomponent": (150, 800, 250), "Leverancier": (430, 800, 150), "Contract": (595, 800, 150),
    "Opleidingsbudget": (1503, 760, 240),
}


def new_guid() -> str:
    return "{" + str(uuid.uuid4()).upper() + "}"


def new_duid() -> str:
    return uuid.uuid4().hex[:8].upper()


def parse_type(tekst: str):
    """'CharacterString(80)' -> ('CharacterString', 80, 0, 0, '80'); 'Decimal(10,2)' -> ('Decimal', 0, 10, 2, '10,2')."""
    m = re.fullmatch(r"(\w+)(?:\((\d+)(?:,(\d+))?\))?", tekst)
    naam, a, b = m.group(1), m.group(2), m.group(3)
    if a and b:
        return naam, 0, int(a), int(b), f"{a},{b}"
    if a:
        return naam, int(a), 0, 0, a
    return naam, 0, 0, 0, ""


class Fixer:
    def __init__(self, conn: sqlite3.Connection, data: dict):
        self.c = conn
        self.c.row_factory = sqlite3.Row
        self.data = data
        self.now = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
        self.changes = 0
        self.ids: dict[str, int] = {}
        self.guids: dict[str, str] = {}
        self.enums: dict[str, int] = {}
        self.handled: list[int] = []        # connectors uit het voorstel
        self.model_pid = self.diagram_pid = 0

    # -- hulpfuncties ----------------------------------------------------------------------
    def say(self, msg: str) -> None:
        print(f"    {msg}")

    def step(self, title: str) -> None:
        print(f"\n{title}")

    def one(self, sql: str, *params):
        return self.c.execute(sql, params).fetchone()

    def all(self, sql: str, *params):
        return self.c.execute(sql, params).fetchall()

    def run(self, sql: str, *params) -> int:
        n = self.c.execute(sql, params).rowcount
        self.changes += n
        return n

    def insert(self, table: str, vals: dict) -> int:
        cols = list(vals)
        self.c.execute(f"INSERT INTO {table} ({', '.join(f'\"{k}\"' for k in cols)}) "
                       f"VALUES ({', '.join('?' * len(cols))})", [vals[k] for k in cols])
        self.changes += 1
        return self.c.execute("SELECT last_insert_rowid()").fetchone()[0]

    def set(self, table: str, key: str, keyval, **vals) -> list[str]:
        """Zet kolommen op de doelwaarde; geeft de namen van de kolommen die echt veranderden."""
        r = self.one(f"SELECT * FROM {table} WHERE {key}=?", keyval)
        if r is None:
            raise SystemExit(f"rij {keyval} niet gevonden in {table}; niets gewijzigd")
        diff = {k: v for k, v in vals.items() if r[k] != v and str(r[k] if r[k] is not None else "") != str(v if v is not None else "")}
        if diff:
            self.c.execute(f"UPDATE {table} SET {', '.join(f'\"{k}\"=?' for k in diff)} WHERE {key}=?",
                           [*diff.values(), keyval])
            self.changes += 1
        return list(diff)

    def row(self, table: str, ref: tuple, name_col: str = "Name"):
        r = self.one(f"SELECT * FROM {table} WHERE upper(ea_guid)=upper(?)", ref[0])
        if r is None or (ref[1] is not None and r[name_col] != ref[1]):
            raise SystemExit(f"{ref[1]} ({ref[0]}) niet gevonden in {table}; niets gewijzigd")
        return r

    def stereotype_xref(self, guid: str, template_guid: str) -> int:
        """Stereotype-xref gelijk maken aan die van het sjabloon (profiel VNGR SIM+Grouping NL)."""
        tpl = self.one("SELECT * FROM t_xref WHERE upper(Client)=upper(?) AND Name='Stereotypes'", template_guid)
        cur = self.all("SELECT XrefID, Description FROM t_xref WHERE upper(Client)=upper(?) AND Name='Stereotypes'", guid)
        if len(cur) == 1 and cur[0]["Description"] == tpl["Description"]:
            return 0
        for x in cur:
            self.run("DELETE FROM t_xref WHERE XrefID=?", x["XrefID"])
        vals = {k: tpl[k] for k in tpl.keys()}
        vals.update({"XrefID": new_guid(), "Client": guid})
        self.insert("t_xref", vals)
        return 1

    @staticmethod
    def memo(text: str) -> tuple:
        """EA bewaart lange tagwaarden als <memo> met de tekst in Notes."""
        if not text:
            return "", None
        return (text, None) if len(text) <= 255 else ("<memo>", text)

    def tag(self, table: str, key: str, keyval: int, prop: str, text: str, val_col: str, notes_col: str) -> int:
        """Tagged value zetten (aanmaken of bijwerken); geeft 1 als er iets veranderde."""
        value, notes = self.memo(text)
        cur = self.one(f"SELECT * FROM {table} WHERE {key}=? AND Property=?", keyval, prop)
        if cur is None:
            self.insert(table, {key: keyval, "Property": prop, val_col: value, notes_col: notes, "ea_guid": new_guid()})
            return 1
        if (cur[val_col] or "") != value or (notes is not None and (cur[notes_col] or "") != notes):
            self.run(f"UPDATE {table} SET {val_col}=?, {notes_col}=? WHERE PropertyID=?", value, notes, cur["PropertyID"])
            return 1
        return 0

    def object_tags(self, tpl_oid: int, oid: int, overrides: dict) -> None:
        """Ontbrekende tags van het sjabloon aanvullen (GEMMA-tags leeg) en de overrides zetten."""
        for t in self.all("SELECT Property, Value, Notes FROM t_objectproperties WHERE Object_ID=? ORDER BY PropertyID", tpl_oid):
            if self.one("SELECT 1 FROM t_objectproperties WHERE Object_ID=? AND Property=?", oid, t["Property"]):
                continue
            value = "" if t["Property"] in GEMMA_TAGS else t["Value"]
            self.insert("t_objectproperties", {"Object_ID": oid, "Property": t["Property"], "Value": value,
                                               "Notes": t["Notes"], "ea_guid": new_guid()})
        for prop, text in overrides.items():
            self.tag("t_objectproperties", "Object_ID", oid, prop, text, "Value", "Notes")

    # -- 0. controle -------------------------------------------------------------------------
    def check(self) -> None:
        self.step("0. Controle van de vaste punten")
        for attr, ref in (("model_pid", PKG_MODEL), ("diagram_pid", PKG_DIAGRAM)):
            r = self.one("SELECT Package_ID, Name FROM t_package WHERE upper(ea_guid)=upper(?)", ref[0])
            if r is None or r["Name"] != ref[1]:
                raise SystemExit(f"package {ref[1]} ({ref[0]}) niet gevonden; niets gewijzigd")
            setattr(self, attr, r["Package_ID"])
        for ref, table in ((TPL_CLASS, "t_object"), (TPL_ATTR, "t_attribute"), (TPL_ENUM, "t_object"),
                           (TPL_LITERAL, "t_attribute"), (TPL_ASSOC, "t_connector"), (TPL_ASSOC_TAGS, "t_connector"),
                           (TPL_GEN, "t_connector"), (TPL_DIAGRAM, "t_diagram"), (MEDEWERKER, "t_object")):
            self.row(table, ref)
        dv = self.one("SELECT Object_ID, Name FROM t_object WHERE upper(ea_guid)=upper(?)", DIENSTVERBAND)
        if dv is None or dv["Name"] not in ("Dienstverband", "Arbeidsovereenkomst"):
            raise SystemExit(f"Dienstverband ({DIENSTVERBAND}) niet gevonden; niets gewijzigd")
        for r in self.all("SELECT Object_ID, Name, ea_guid FROM t_object WHERE Package_ID=? AND Object_Type='Class'", self.model_pid):
            self.ids[r["Name"]], self.guids[r["Name"]] = r["Object_ID"], r["ea_guid"]
        for naam, pkg in EXTERN.items():
            r = self.one("SELECT o.Object_ID, o.ea_guid FROM t_object o JOIN t_package p ON p.Package_ID=o.Package_ID "
                         "WHERE o.Name=? AND p.Name=? AND o.Object_Type='Class'", naam, pkg)
            if r is None:
                raise SystemExit(f"objecttype {naam} in {pkg} niet gevonden; niets gewijzigd")
            self.ids[naam], self.guids[naam] = r["Object_ID"], r["ea_guid"]
        med = self.row("t_object", MEDEWERKER)
        self.ids["Medewerker"], self.guids["Medewerker"] = med["Object_ID"], med["ea_guid"]
        for naam, ot in self.data["objecttypen"].items():
            if ot["status"] != "N" and naam not in self.ids and ot.get("was") not in self.ids:
                raise SystemExit(f"objecttype {naam} niet gevonden in Model HR; niets gewijzigd")
        self.dt = {r["Name"]: r["Object_ID"] for r in
                   self.all("SELECT Object_ID, Name FROM t_object WHERE Object_Type='DataType' AND Package_ID=6")}
        self.say(f"packages, sjablonen en {len(self.ids)} objecttypen gevonden")

    # -- 1. objecttypen ----------------------------------------------------------------------
    def classes(self) -> None:
        self.step("1. Objecttypen: hernoemen, aanmaken, definitie en toelichting")
        tpl = self.row("t_object", TPL_CLASS)
        for naam, ot in self.data["objecttypen"].items():
            was = ot.get("was")
            if was and was in self.ids and naam not in self.ids:
                if self.one("SELECT 1 FROM t_object WHERE Package_ID=? AND Name=?", self.model_pid, naam):
                    raise SystemExit(f"er bestaat al een element {naam} in Model HR; niets gewijzigd")
                oid = self.ids.pop(was)
                self.ids[naam], self.guids[naam] = oid, self.guids.pop(was)
                self.set("t_object", "Object_ID", oid, Name=naam)
                self.run("UPDATE t_attribute SET Type=? WHERE Classifier=?", naam, str(oid))
                self.say(f"hernoemd: {was} -> {naam}")
            abstract = "1" if ot.get("abstract") else "0"
            if naam in self.ids:
                oid = self.ids[naam]
                d = self.set("t_object", "Object_ID", oid, Note=ot["definitie"], Abstract=abstract, Stereotype="Objecttype")
                if d:
                    self.set("t_object", "Object_ID", oid, ModifiedDate=self.now)
                    self.say(f"bijgewerkt: {naam} ({', '.join(d)})")
                self.stereotype_xref(self.guids[naam], TPL_CLASS[0])
                self.object_tags(tpl["Object_ID"], oid, {"Toelichting": ot["toelichting"]})
            else:
                guid = new_guid()
                vals = {k: tpl[k] for k in tpl.keys() if k != "Object_ID"}
                vals.update({"Name": naam, "Note": ot["definitie"], "Abstract": abstract, "Package_ID": self.model_pid,
                             "ea_guid": guid, "Author": AUTHOR, "Version": "1.0", "Status": "Proposed",
                             "CreatedDate": self.now, "ModifiedDate": self.now})
                oid = self.insert("t_object", vals)
                self.ids[naam], self.guids[naam] = oid, guid
                self.stereotype_xref(guid, TPL_CLASS[0])
                self.object_tags(tpl["Object_ID"], oid, {"Toelichting": ot["toelichting"], "Herkomst": HERKOMST,
                                                         "Datum opname": DATUM_OPNAME})
                self.say(f"aangemaakt: «Objecttype» {naam}" + (" (abstract)" if abstract == "1" else ""))

    # -- 2. vervallen ------------------------------------------------------------------------
    def drop_connector(self, cid: int, guid: str) -> None:
        self.run("DELETE FROM t_diagramlinks WHERE ConnectorID=?", cid)
        self.run("DELETE FROM t_connectortag WHERE ElementID=?", cid)
        self.run("DELETE FROM t_xref WHERE upper(Client)=upper(?)", guid)
        self.run("DELETE FROM t_connector WHERE Connector_ID=?", cid)

    def drop_attribute(self, aid: int, guid: str) -> None:
        self.run("DELETE FROM t_attributetag WHERE ElementID=?", aid)
        self.run("DELETE FROM t_attributeconstraints WHERE ID=?", aid)
        self.run("DELETE FROM t_xref WHERE upper(Client)=upper(?)", guid)
        self.run("DELETE FROM t_attribute WHERE ID=?", aid)

    def drops(self) -> None:
        self.step("2. Vervallen: associaties 'soort verzuim' en 'soort verlof', objecttypen Verzuimsoort en Verlofsoort")
        for an, van, _mv, naar, _mn, st, _d, _t in self.data["associaties"]:
            if st != "V" or van not in self.ids or naar not in self.ids:
                continue
            for r in self.all("SELECT Connector_ID, ea_guid FROM t_connector WHERE Connector_Type='Association' AND Name=? "
                              "AND ((Start_Object_ID=? AND End_Object_ID=?) OR (Start_Object_ID=? AND End_Object_ID=?))",
                              an, self.ids[van], self.ids[naar], self.ids[naar], self.ids[van]):
                self.drop_connector(r["Connector_ID"], r["ea_guid"])
                self.say(f"vervallen: associatie {van} '{an}' {naar}")
        for naam in OBJECTTYPEN_VERVALLEN:
            r = self.one("SELECT Object_ID, ea_guid FROM t_object WHERE Package_ID=? AND Name=? AND Object_Type='Class'",
                         self.model_pid, naam)
            if r is None:
                continue
            oid = r["Object_ID"]
            rest = self.one("SELECT COUNT(*) FROM t_connector WHERE Start_Object_ID=? OR End_Object_ID=?", oid, oid)[0]
            used = self.one("SELECT COUNT(*) FROM t_attribute WHERE Classifier=?", str(oid))[0]
            if rest or used:
                raise SystemExit(f"{naam} heeft nog {rest} relatie(s) en {used} verwijzing(en); niets gewijzigd")
            for a in self.all("SELECT ID, ea_guid FROM t_attribute WHERE Object_ID=?", oid):
                self.drop_attribute(a["ID"], a["ea_guid"])
            self.run("DELETE FROM t_objectproperties WHERE Object_ID=?", oid)
            self.run("DELETE FROM t_xref WHERE upper(Client)=upper(?)", r["ea_guid"])
            self.run("DELETE FROM t_diagramobjects WHERE Object_ID=?", oid)
            self.run("DELETE FROM t_object WHERE Object_ID=?", oid)
            self.ids.pop(naam, None)
            self.say(f"vervallen: objecttype {naam}")

    # -- 3. enumeraties ----------------------------------------------------------------------
    def enumerations(self) -> None:
        self.step("3. Enumeraties in Model HR")
        tpl = self.row("t_object", TPL_ENUM)
        lit = self.row("t_attribute", TPL_LITERAL)
        lit_tags = self.all("SELECT Property, VALUE, NOTES FROM t_attributetag WHERE ElementID=?", lit["ID"])
        for naam, e in self.data["waardelijsten"].items():
            cur = self.one("SELECT Object_ID, ea_guid FROM t_object WHERE Package_ID=? AND Name=? AND Object_Type='Enumeration'",
                           self.model_pid, naam)
            before = self.changes
            if cur:
                oid, guid = cur["Object_ID"], cur["ea_guid"]
                self.set("t_object", "Object_ID", oid, Note=e["definitie"])
            else:
                guid = new_guid()
                vals = {k: tpl[k] for k in tpl.keys() if k != "Object_ID"}
                vals.update({"Name": naam, "Note": e["definitie"], "Package_ID": self.model_pid, "ea_guid": guid,
                             "Author": AUTHOR, "Version": "1.0", "Status": "Proposed", "CreatedDate": self.now,
                             "ModifiedDate": self.now})
                oid = self.insert("t_object", vals)
                self.stereotype_xref(guid, TPL_ENUM[0])
                self.object_tags(tpl["Object_ID"], oid, {"Herkomst": HERKOMST, "Datum opname": DATUM_OPNAME})
            if e.get("toelichting"):
                self.object_tags(tpl["Object_ID"], oid, {"Toelichting": e["toelichting"]})
            for pos, (waarde, definitie) in enumerate(e["waarden"]):
                a = self.one("SELECT ID FROM t_attribute WHERE Object_ID=? AND Name=?", oid, waarde)
                if a:
                    self.set("t_attribute", "ID", a["ID"], Notes=definitie, Pos=pos)
                    continue
                lvals = {k: lit[k] for k in lit.keys() if k != "ID"}
                lvals.update({"Object_ID": oid, "Name": waarde, "Pos": pos, "Notes": definitie, "Style": "",
                              "ea_guid": new_guid()})
                lid = self.insert("t_attribute", lvals)
                for t in lit_tags:
                    self.insert("t_attributetag", {"ElementID": lid, "Property": t["Property"], "VALUE": "",
                                                   "NOTES": t["NOTES"], "ea_guid": new_guid()})
                self.stereotype_xref(lvals["ea_guid"], TPL_LITERAL[0])
            self.enums[naam] = oid
            if self.changes != before:
                self.say(f"{'bijgewerkt' if cur else 'aangemaakt'}: «Enumeratie» {naam} met {len(e['waarden'])} waarden")

    # -- 4. kenmerken ------------------------------------------------------------------------
    def attributes(self) -> None:
        self.step("4. Kenmerken: datatype, kardinaliteit, definitie en toelichting")
        tpl = self.row("t_attribute", TPL_ATTR)
        tpl_tags = self.all("SELECT Property, VALUE, NOTES FROM t_attributetag WHERE ElementID=? ORDER BY PropertyID", tpl["ID"])
        for cname, aname in KENMERKEN_VERVALLEN:
            a = self.one("SELECT ID, ea_guid FROM t_attribute WHERE Object_ID=? AND Name=?", self.ids[cname], aname)
            if a:
                self.drop_attribute(a["ID"], a["ea_guid"])
                self.say(f"vervallen: kenmerk {cname}.{aname}")
        for cname, ot in self.data["objecttypen"].items():
            oid, lines = self.ids[cname], []
            for pos, (naam, typetekst, kard, status, definitie, toelichting) in enumerate(ot["kenmerken"]):
                tnaam, length, precision, scale, lengte = parse_type(typetekst)
                classifier = self.enums.get(tnaam) or self.dt.get(tnaam)
                if classifier is None:
                    raise SystemExit(f"datatype {tnaam} van {cname}.{naam} niet gevonden; niets gewijzigd")
                lower, upper = ("0", "1") if kard == "0..1" else ("1", "1")
                cur = self.one("SELECT * FROM t_attribute WHERE Object_ID=? AND lower(Name) IN (lower(?), lower(?))",
                               oid, naam, OUDE_NAMEN.get((cname, naam), naam))
                bron = VERHUIZEN.get((cname, naam))
                if cur is None and bron:
                    cur = self.one("SELECT * FROM t_attribute WHERE Object_ID=? AND Name=?", self.ids[bron], naam)
                target = {"Object_ID": oid, "Name": naam, "Type": tnaam, "Classifier": str(classifier), "Length": length,
                          "Precision": precision, "Scale": scale, "LowerBound": lower, "UpperBound": upper,
                          "Stereotype": "Attribuutsoort", "Scope": "Public", "Notes": definitie, "Pos": pos}
                if cur is None:
                    vals = {k: tpl[k] for k in tpl.keys() if k != "ID"}
                    vals.update(target)
                    vals.update({"Default": "", "Style": "", "ea_guid": new_guid()})
                    aid, aguid, nieuw = self.insert("t_attribute", vals), vals["ea_guid"], True
                    lines.append(f"+ {naam} : {typetekst} [{kard}]")
                else:
                    aid, aguid, nieuw = cur["ID"], cur["ea_guid"], False
                    d = self.set("t_attribute", "ID", aid, **target)
                    if d:
                        was = f"{cur['Name']} : {cur['Type']} [{cur['LowerBound']}..{cur['UpperBound']}]"
                        lines.append(f"{was} -> {naam} : {typetekst} [{kard}] ({', '.join(d)})")
                self.stereotype_xref(aguid, TPL_ATTR[0])
                for t in tpl_tags:
                    if not self.one("SELECT 1 FROM t_attributetag WHERE ElementID=? AND Property=?", aid, t["Property"]):
                        self.insert("t_attributetag", {"ElementID": aid, "Property": t["Property"], "VALUE": t["VALUE"],
                                                       "NOTES": t["NOTES"], "ea_guid": new_guid()})
                overrides = {"Lengte": lengte, "Toelichting": toelichting,
                             "Eenheid": "EUR" if typetekst == "Decimal(10,2)" else ""}
                if nieuw:
                    overrides.update({"Herkomst": HERKOMST, "Datum opname": DATUM_OPNAME})
                for prop, text in overrides.items():
                    self.tag("t_attributetag", "ElementID", aid, prop, text, "VALUE", "NOTES")
            if lines:
                self.set("t_object", "Object_ID", oid, ModifiedDate=self.now)
                self.say(f"{cname}:")
                for line in lines:
                    self.say(f"    {line}")

    # -- 5. relaties -------------------------------------------------------------------------
    def find_assoc(self, naam: str, a: int, b: int):
        return self.one("SELECT * FROM t_connector WHERE Connector_Type='Association' AND Name=? AND "
                        "((Start_Object_ID=? AND End_Object_ID=?) OR (Start_Object_ID=? AND End_Object_ID=?))",
                        naam, a, b, b, a)

    def relations(self) -> None:
        self.step("5. Relaties: «Relatiesoort», leesrichting, multipliciteit, definitie en MIM-tagset")
        tpl = self.row("t_connector", TPL_ASSOC)
        tag_tpl = self.row("t_connector", TPL_ASSOC_TAGS)
        tpl_tags = self.all("SELECT Property, VALUE, NOTES FROM t_connectortag WHERE ElementID=? ORDER BY PropertyID",
                            tag_tpl["Connector_ID"])
        gen = self.row("t_connector", TPL_GEN)
        style = {k: tpl[k] for k in ("Direction", "SourceStyle", "DestStyle", "SourceIsNavigable", "DestIsNavigable")}

        for naam, uren, oud, nieuw in MEEVERHUIZEN:
            if uren not in self.ids:
                continue
            r = self.find_assoc(naam, self.ids[uren], self.ids[oud])
            if r:
                kol = "Start_Object_ID" if r["Start_Object_ID"] == self.ids[oud] else "End_Object_ID"
                self.run(f"UPDATE t_connector SET {kol}=? WHERE Connector_ID=?", self.ids[nieuw], r["Connector_ID"])
                self.say(f"verhuisd: {uren} '{naam}' {oud} -> {nieuw}")

        for an, van, mv, naar, mn, st, definitie, toelichting in self.data["associaties"]:
            if st == "V":
                continue
            src, dst = self.ids[van], self.ids[naar]
            if an == "is een":
                cur = self.one("SELECT Connector_ID, ea_guid FROM t_connector WHERE Start_Object_ID=? AND End_Object_ID=? "
                               "AND Connector_Type='Generalization'", src, dst)
                if cur is None:
                    vals = {k: gen[k] for k in gen.keys() if k != "Connector_ID"}
                    vals.update({"Start_Object_ID": src, "End_Object_ID": dst, "DiagramID": 0, "Notes": None,
                                 "ea_guid": new_guid()})
                    cid = self.insert("t_connector", vals)
                    self.stereotype_xref(vals["ea_guid"], TPL_GEN[0])
                    self.say(f"nieuw: «Generalisatie» {van} -> {naar}")
                else:
                    cid = cur["Connector_ID"]
                self.handled.append(cid)
                continue
            cur = self.find_assoc(an, src, dst)
            oud = BESTAANDE_ASSOCIATIES.get((an, van, naar))
            if cur is None and oud:
                cur = self.find_assoc(oud[0], self.ids[oud[1]], self.ids[oud[2]])
            if cur is None and st != "N":
                raise SystemExit(f"associatie {van} '{an}' {naar} niet gevonden; niets gewijzigd")
            target = {"Name": an, "Stereotype": "Relatiesoort", "Notes": definitie, "Start_Object_ID": src,
                      "End_Object_ID": dst, "SourceCard": mv, "DestCard": mn, "Top_Mid_Label": an,
                      "Btm_Start_Label": mv, "Btm_End_Label": mn, **style}
            if cur is None:
                vals = {k: tpl[k] for k in tpl.keys() if k != "Connector_ID"}
                vals.update(target)
                vals.update({"DiagramID": 0, "ea_guid": new_guid()})
                cid, guid = self.insert("t_connector", vals), vals["ea_guid"]
                self.say(f"nieuw: {van} {mv} '{an}' {naar} {mn}")
            else:
                cid, guid = cur["Connector_ID"], cur["ea_guid"]
                omgekeerd = cur["Start_Object_ID"] == dst and cur["End_Object_ID"] == src and src != dst
                d = self.set("t_connector", "Connector_ID", cid, **target)
                if omgekeerd:
                    for link in self.all("SELECT Instance_ID, Style FROM t_diagramlinks WHERE ConnectorID=?", cid):
                        parts = dict(p.split("=", 1) for p in (link["Style"] or "").split(";") if "=" in p)
                        parts["SOID"], parts["EOID"] = parts.get("EOID", ""), parts.get("SOID", "")
                        self.run("UPDATE t_diagramlinks SET Style=?, Geometry=? WHERE Instance_ID=?",
                                 "".join(f"{k}={v};" for k, v in parts.items()), GEOMETRY, link["Instance_ID"])
                if d:
                    self.say(f"{van} {mv} '{an}' {naar} {mn}   (was: '{cur['Name']}' {cur['SourceCard']} / {cur['DestCard']}"
                             f"{', omgekeerd' if omgekeerd else ''})")
            self.stereotype_xref(guid, TPL_ASSOC[0])
            for t in tpl_tags:
                if not self.one("SELECT 1 FROM t_connectortag WHERE ElementID=? AND Property=?", cid, t["Property"]):
                    over = {"Herkomst": HERKOMST, "Datum opname": DATUM_OPNAME} if cur is None else {}
                    self.insert("t_connectortag", {"ElementID": cid, "Property": t["Property"],
                                                   "VALUE": over.get(t["Property"], t["VALUE"]), "NOTES": t["NOTES"],
                                                   "ea_guid": new_guid()})
            self.tag("t_connectortag", "ElementID", cid, "Toelichting", toelichting, "VALUE", "NOTES")
            self.handled.append(cid)

    # -- 6. diagrammen -----------------------------------------------------------------------
    def diagram(self) -> None:
        self.step("6. Diagrammen: links opruimen en diagram 'Aanstelling en inzet'")
        # Op de bestaande diagrammen neemt Aanstellingscontract de plaats in van Dienstverband: de
        # associaties zijn daarheen verhuisd, zodat de getekende lijnen blijven kloppen.
        for naam in DIAGRAMMEN_VERVANGEN:
            d = self.one("SELECT Diagram_ID FROM t_diagram WHERE Package_ID=? AND Name=?", self.diagram_pid, naam)
            if d is None:
                raise SystemExit(f"diagram {naam} niet gevonden; niets gewijzigd")
            oud, nieuw = self.ids["Arbeidsovereenkomst"], self.ids["Aanstellingscontract"]
            if (self.one("SELECT 1 FROM t_diagramobjects WHERE Diagram_ID=? AND Object_ID=?", d["Diagram_ID"], oud)
                    and not self.one("SELECT 1 FROM t_diagramobjects WHERE Diagram_ID=? AND Object_ID=?", d["Diagram_ID"], nieuw)):
                self.run("UPDATE t_diagramobjects SET Object_ID=? WHERE Diagram_ID=? AND Object_ID=?", nieuw, d["Diagram_ID"], oud)
                self.set("t_diagram", "Diagram_ID", d["Diagram_ID"], ModifiedDate=self.now)
                self.say(f"diagram {naam}: Aanstellingscontract op de plaats van Dienstverband")
        # Links die niet meer getekend kunnen worden omdat een eindpunt niet (meer) op het diagram staat.
        n = self.run("DELETE FROM t_diagramlinks WHERE Instance_ID IN (SELECT l.Instance_ID FROM t_diagramlinks l "
                     "JOIN t_connector c ON c.Connector_ID=l.ConnectorID JOIN t_diagram d ON d.Diagram_ID=l.DiagramID "
                     "WHERE d.Package_ID=? AND (NOT EXISTS (SELECT 1 FROM t_diagramobjects o WHERE o.Diagram_ID=l.DiagramID "
                     "AND o.Object_ID=c.Start_Object_ID) OR NOT EXISTS (SELECT 1 FROM t_diagramobjects o "
                     "WHERE o.Diagram_ID=l.DiagramID AND o.Object_ID=c.End_Object_ID)))", self.diagram_pid)
        if n:
            self.say(f"{n} link(s) verwijderd van bestaande HR-diagrammen (eindpunt staat niet op het diagram)")
        cur = self.one("SELECT Diagram_ID FROM t_diagram WHERE Package_ID=? AND Name=?", self.diagram_pid, DIAGRAM)
        if cur:
            did = cur["Diagram_ID"]
        else:
            tpl = self.row("t_diagram", TPL_DIAGRAM)
            vals = {k: tpl[k] for k in tpl.keys() if k != "Diagram_ID"}
            vals.update({"Package_ID": self.diagram_pid, "ParentID": 0, "Name": DIAGRAM, "Author": AUTHOR, "Version": "1.0",
                         "CreatedDate": self.now, "ModifiedDate": self.now, "ea_guid": new_guid(),
                         "PDATA": (tpl["PDATA"] or "").replace("HideAtts=1", "HideAtts=0"),
                         "StyleEx": "SaveTag=" + new_duid() + ";" + (tpl["StyleEx"] or "").split(";", 1)[-1]})
            did = self.insert("t_diagram", vals)
            self.say(f"aangemaakt: diagram {DIAGRAM} ({did})")
        duids: dict[int, str] = {}
        seq = (self.one("SELECT MAX(Sequence) FROM t_diagramobjects WHERE Diagram_ID=?", did)[0] or 0) + 1
        placed = 0
        for naam, (cx, top, breedte) in LAYOUT.items():
            oid = self.ids[naam]
            r = self.one("SELECT ObjectStyle FROM t_diagramobjects WHERE Diagram_ID=? AND Object_ID=?", did, oid)
            if r:
                duids[oid] = r["ObjectStyle"].split("DUID=")[1].split(";")[0]
                continue
            n_attrs = self.one("SELECT COUNT(*) FROM t_attribute WHERE Object_ID=?", oid)[0] if naam in self.data["objecttypen"] else 0
            hoogte = max(60, 46 + 17 * n_attrs)
            duids[oid] = new_duid()
            self.insert("t_diagramobjects", {"Diagram_ID": did, "Object_ID": oid, "RectTop": -top, "RectLeft": int(cx - breedte / 2),
                                             "RectRight": int(cx + breedte / 2), "RectBottom": -(top + hoogte), "Sequence": seq,
                                             "ObjectStyle": "DUID=" + duids[oid] + ";" + DIAGRAM_OBJECT_STYLE})
            seq += 1
            placed += 1
        marks = ", ".join("?" * len(duids))
        linked = 0
        for c in self.all(f"SELECT Connector_ID, Start_Object_ID, End_Object_ID FROM t_connector WHERE Start_Object_ID IN ({marks}) "
                          f"AND End_Object_ID IN ({marks}) AND Connector_Type IN ('Association', 'Generalization')",
                          *duids, *duids):
            if self.one("SELECT 1 FROM t_diagramlinks WHERE DiagramID=? AND ConnectorID=?", did, c["Connector_ID"]):
                continue
            self.insert("t_diagramlinks", {"DiagramID": did, "ConnectorID": c["Connector_ID"], "Geometry": GEOMETRY,
                                           "Style": f"Mode=3;EOID={duids[c['End_Object_ID']]};SOID={duids[c['Start_Object_ID']]};"
                                                    f"Color=-1;LWidth=0;", "Hidden": 0, "Path": ""})
            linked += 1
        if placed or linked:
            self.say(f"{placed} objecten geplaatst, {linked} links toegevoegd")

    # -- 7. eindcontrole ---------------------------------------------------------------------
    def verify(self) -> int:
        self.step("7. Eindcontrole (cookbook m1, m3, m4, m5, m7 en MIM-stereotypen)")
        problems = []
        ids = [self.ids[n] for n in self.data["objecttypen"]]
        marks = ", ".join("?" * len(ids))
        for r in self.all(f"SELECT o.Object_ID, o.Name, o.Stereotype, o.Note, "
                          f"(SELECT COUNT(*) FROM t_attribute a WHERE a.Object_ID=o.Object_ID) AS n, "
                          f"(SELECT COUNT(*) FROM t_connector g WHERE g.Start_Object_ID=o.Object_ID "
                          f"AND g.Connector_Type='Generalization') AS sup FROM t_object o WHERE o.Object_ID IN ({marks})", *ids):
            if r["Stereotype"] != "Objecttype" or not r["Note"] or (r["n"] == 0 and r["sup"] == 0):
                problems.append(f"objecttype {r['Name']}")
        for r in self.all(f"SELECT o.Name AS o, a.Name, a.Type, a.Stereotype, a.Notes, c.Name AS cls FROM t_attribute a "
                          f"JOIN t_object o ON o.Object_ID=a.Object_ID LEFT JOIN t_object c ON c.Object_ID=a.Classifier "
                          f"WHERE a.Object_ID IN ({marks})", *ids):
            if r["Stereotype"] != "Attribuutsoort" or not r["Notes"] or r["cls"] != r["Type"]:
                problems.append(f"kenmerk {r['o']}.{r['Name']}")
        for naam, oid in self.enums.items():
            r = self.one("SELECT Stereotype, Note FROM t_object WHERE Object_ID=?", oid)
            lits = [x["Name"].casefold() for x in self.all("SELECT Name FROM t_attribute WHERE Object_ID=?", oid)]
            if r["Stereotype"] != "Enumeratie" or not r["Note"] or not lits or len(lits) != len(set(lits)):
                problems.append(f"enumeratie {naam}")
        for cid in self.handled:
            r = self.one("SELECT c.Connector_Type, c.Stereotype, c.Name, c.SourceCard, c.DestCard, c.Direction, c.Notes, "
                         "s.Name AS s, d.Name AS d FROM t_connector c JOIN t_object s ON s.Object_ID=c.Start_Object_ID "
                         "JOIN t_object d ON d.Object_ID=c.End_Object_ID WHERE c.Connector_ID=?", cid)
            ok = (r["Stereotype"] == "Relatiesoort" and r["SourceCard"] and r["DestCard"] and r["Notes"]
                  and r["Direction"] == "Source -> Destination") if r["Connector_Type"] == "Association" \
                else r["Stereotype"] == "Generalisatie"
            if not ok:
                problems.append(f"relatie {r['s']} '{r['Name']}' {r['d']}")
        rest = self.one("SELECT COUNT(*) FROM t_object WHERE Package_ID=? AND Name IN ('Dienstverband', 'Verzuimsoort', "
                        "'Verlofsoort') AND Object_Type='Class'", self.model_pid)[0]
        if rest:
            problems.append("Dienstverband, Verzuimsoort of Verlofsoort bestaat nog als objecttype")
        n_attr = self.one(f"SELECT COUNT(*) FROM t_attribute WHERE Object_ID IN ({marks})", *ids)[0]
        self.say(f"{len(ids)} objecttypen, {n_attr} kenmerken, {len(self.enums)} enumeraties, {len(self.handled)} relaties; "
                 f"{len(problems)} afwijking(en)")
        for p in problems:
            self.say(f"    AFWIJKING: {p}")
        return len(problems)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("qea", help="pad naar de .qea (SQLite) van Enterprise Architect")
    ap.add_argument("--apply", action="store_true", help="wijzigingen vastleggen (zonder: dry-run op een kopie)")
    args = ap.parse_args()
    data = json.loads(pathlib.Path(__file__).with_suffix(".json").read_text(encoding="utf-8"))

    target = args.qea
    if not args.apply:
        tmp = tempfile.NamedTemporaryFile(prefix="fix_proposal_hr-", suffix=".qea", delete=False)
        tmp.close()
        shutil.copyfile(args.qea, tmp.name)
        target = tmp.name
    conn = sqlite3.connect(target, isolation_level=None)
    conn.execute("BEGIN")
    f = Fixer(conn, data)
    try:
        f.check()
        f.classes()
        f.drops()
        f.enumerations()
        f.attributes()
        f.relations()
        f.diagram()
        problems = f.verify()
    except BaseException:
        conn.execute("ROLLBACK")
        if not args.apply:
            conn.close()
            pathlib.Path(target).unlink(missing_ok=True)
        raise

    print(f"\n{f.changes} gewijzigde rijen; {problems} afwijking(en) in de eindcontrole")
    if args.apply and problems == 0:
        conn.execute("COMMIT")
        ok = conn.execute("PRAGMA integrity_check").fetchone()[0]
        print(f"TOEGEPAST en vastgelegd in {args.qea}; integrity_check: {ok}")
        return 0 if ok == "ok" else 1
    conn.execute("ROLLBACK")
    conn.close()
    if args.apply:
        print("NIET toegepast: de eindcontrole meldt afwijkingen")
        return 1
    pathlib.Path(target).unlink(missing_ok=True)
    print("DRY-RUN op een tijdelijke kopie: niets opgeslagen (gebruik --apply om door te voeren)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
