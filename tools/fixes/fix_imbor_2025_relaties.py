#!/usr/bin/env python3
"""De relaties uit IMBOR 2025 toevoegen aan het GGM en de achtergebleven relatie-attributen van het oude
IMBOR-deel opruimen, volgens de besluiten van Arjen van 14 december 2026 (R1 t/m R5 in
tools/imbor-relaties-reparatie.md).

Bron:  imbor2025-mim.ttl                     (IMBOR 2025 Linked Data, MIM-vorm; IMBOR-map)
Doel:  v3.0.0/Gemeentelijk Gegevensmodel.qea  (EA-repository = SQLite)

Wat het script doet
  1. Relaties (R1, R2): de relatiesoorten 'heeft deel', 'bevat', 'is verbonden met' en 'is onderdeel van'
     tussen objecttypen die in het GGM staan (klasse via tag owl:equivalentClass, of soortwaarde via
     attribuuttag IMBOR-objecttype, dan de drager). Relaties die op dezelfde GGM-klassen uitkomen worden één
     associatie; 'is onderdeel van' vervalt als de omkering 'heeft deel' er is (die levert de bronkardinaliteit);
     wederzijdse 'is verbonden met' wordt één associatie; een relatie die een voorouder al met dezelfde soorten
     heeft, vervalt. Naam = alleen het werkwoord; de IMBOR-relaties staan in de tag Toelichting.
  2. Enumeraties: drie uit IMBOR 2025 in 'Enumeratiesoort' (bereikbaarheid gedetailleerd, modaliteit,
     type monument).
  3. Attributen R3: de twaalf vervallen attributen met een informatieobject als opvolger komen terug,
     platgeslagen op hun oude klasse, met IMBOR 2025-naam, -definitie en -type (de GUID van het oude attribuut).
  4. Attributen R4 en R5: 17 attributen vervallen; 12 houden hun plek met een ander type (en, met een
     IMBOR 2025-tegenhanger, de IMBOR 2025-naam en -definitie). Kardinaliteit 0..1.
  5. Drie eigen GGM-relaties als opvolger van een GUID-attribuut (R5, C2, C4, C5).

Diagrammen worden niet aangeraakt. Eén transactie. Standaard een dry-run op een tijdelijke kopie; met
--proef <pad> blijft die kopie bewaard; met --apply wordt de echte .qea gewijzigd (Enterprise Architect
gesloten); het script maakt dan eerst een back-up naast de .qea.

Gebruik (rdflib nodig; zit in de Homebrew-python):
  /opt/homebrew/bin/python3.11 -I tools/fixes/fix_imbor_2025_relaties.py "v3.0.0/Gemeentelijk Gegevensmodel.qea" \\
      --ttl "<IMBOR-map>/IMBOR-2025 (LinkedData zipfile)/imbor2025-mim.ttl" [--proef <pad> | --apply] [--csv <pad>]
"""
import argparse
import collections
import csv
import pathlib
import re
import shutil
import sqlite3
import sys
import tempfile
import uuid
from datetime import date, datetime

try:
    import rdflib
    from rdflib.namespace import RDF
except ImportError:  # pragma: no cover
    raise SystemExit("rdflib ontbreekt: draai met /opt/homebrew/bin/python3.11 -I")

NS = uuid.UUID("6f1b0d3e-9c2a-4f77-9a1e-1b2c3d4e5f60")          # zelfde namespace als fix_imbor_2025.py
MIM = rdflib.Namespace("http://bp4mc2.org/def/mim#")

PKG_MODEL_IMBOR = ("Model IMBOR", "Model Basis IMBOR")
PKG_ENUM = ("Enumeratiesoort", "Model Basis IMBOR")
PKG_MIM = "MIM11 Primitieve datatypen"

TPL_ASSOC = "{87F9EA19-0A1D-4c3f-ADCA-C8F48F216312}"          # 'kan leiden tot': Association «Relatiesoort»
TPL_ASSOC_TAGS = "{1778947E-A0EE-C776-2C1C-281C33036576}"     # 'leidt tot': MIM-tagset relatiesoort
TPL_ATTR = "{863D539B-2CBA-42bd-BB7A-558F2E464A56}"           # Boom.boombeleidsstatus (IMBOR 2025-attribuut)
TPL_ENUM = "{3E8EEDFE-BB93-4dce-97DB-4B61FA12D82F}"           # enum_BoomBoombeleidsstatus
ENUM_KLEUR = "{90C47FE0-0F7A-42FB-A437-BE9CB8C233E1}"         # enum_ConstructieKleur
ENUM_SOORTNAAM = "{BDCCAF2B-7D0F-474D-83C5-0774867CAF22}"     # enum_ObjectSoortnaam

HERKOMST = "IMBOR 2025 (CROW)"
MAANDEN = ["januari", "februari", "maart", "april", "mei", "juni", "juli", "augustus", "september", "oktober",
           "november", "december"]
VERBS = ("heeft deel", "bevat", "is verbonden met", "is onderdeel van")
ALLE_VERBS = VERBS + ("is beschreven door", "voert uit")
OMGEKEERD = {"heeft deel": "is onderdeel van", "is onderdeel van": "heeft deel", "is verbonden met": "is verbonden met"}
EENHEID = {"http://qudt.org/vocab/unit/M": "Meter", "http://qudt.org/vocab/unit/M2": "Vierkante meter"}

# Nieuwe enumeraties (stap 2): sleutel -> IMBOR 2025-enumeratienaam
ENUMS = {"bereikbaarheid": "Bereikbaarheid-InformatieBereikbaarheidGedetailleerd",
         "modaliteit": "ModaliteitInformatieModaliteit",
         "typemonument": "Monument-InformatieTypeMonument"}

# R3: de twaalf attributen die terugkomen: (klasse, oude naam, oude GUID, informatieobject, IMBOR-attribuut, type)
# type: MIM-datatype, 'enum:<sleutel>' (nieuw, stap 2) of 'guid:<ea_guid>' (bestaande enumeratie)
R3 = [
    ("Speeltoestel", "valruimteHoogte", "{bf1e93ea-908b-4b59-9648-a03bd0cc2bca}", "Valruimte-informatie",
     "hoogte valruimte", "Decimal"),
    ("Speeltoestel", "valruimteOmvang", "{f7adc1ca-40c3-4e9f-89da-93d57eeea73f}", "Valruimte-informatie",
     "omvang valruimte", "Decimal"),
    ("Speeltoestel", "vrijeValhoogte", "{2b09eb97-0ec1-4797-93c2-ff2720bec498}", "Valruimte-informatie",
     "vrije valhoogte", "Decimal"),
    ("Kunstwerk", "monument", "{600a330d-3ab0-47e4-b39f-cdc0bb0ea691}", None, None, "Boolean"),
    ("Kunstwerk", "monumentnummer", "{ed7208f7-6ec3-46d8-9c28-b0d31675df31}", "Monument-informatie",
     "monumentnummer", "CharacterString"),
    ("Kunstwerk", "typeMonument", "{11ea7eb9-9daa-4d88-8785-aa464bc1b782}", "Monument-informatie",
     "type monument", "enum:typemonument"),
    ("Installatie", "EANCode", "{15e56450-0708-4e9a-b392-fbf6fd43b9a0}", "Communicatie-informatie",
     "ean-code", "CharacterString"),
    ("Kast", "EANCode", "{73e6c575-ff74-4f0c-93f2-9914ea3ca17e}", "Communicatie-informatie",
     "ean-code", "CharacterString"),
    ("Installatie", "inbelgegevens", "{833b63ca-cb12-49d7-b0f5-bc85e7cca748}", "Communicatie-informatie",
     "inbelgegevens", "CharacterString"),
    ("Kast", "inbelgegevens", "{ee3bf905-b447-496f-9dee-3a4d49b68379}", "Communicatie-informatie",
     "inbelgegevens", "CharacterString"),
    ("Groenobject", "groenobjectSoortnaam", "{8f10d388-bb0d-45d9-b2a6-f6fe66101ebf}", "Soortnaam-informatie",
     "soortnaam", "guid:" + ENUM_SOORTNAAM),
    # Overbruggingsobject is geen klasse meer: het attribuut komt op Overbrugging
    ("Overbrugging", "overbruggingsobjectModaliteit", "{47d76ca7-2dd0-4e28-923e-f9172229b9c8}",
     "Modaliteit-informatie", "modaliteit", "enum:modaliteit"),
]
# Kunstwerk.monument heeft geen IMBOR 2025-tegenhanger: de definitie uit het oude model
DEF_MONUMENT = "Is het beheerobject een monument of monumentaal?"

# R4 en R5: attributen die vervallen (GUID -> klasse.attribuut, besluit)
VERVALT = {
    "{9d646dc2-28a8-449f-a9e1-5b149b9ca717}": ("Bord.drager", "R5 A1"),
    "{08e8fd70-3db6-4bcd-8dca-106d04505f40}": ("Pomp.onderdeelMetPomp", "R5 A2"),
    "{2308f8b6-ea2e-417c-9e11-0e20b0537061}": ("Rioleringsgebied.zuiveringsgebied", "R5 A3"),
    "{1d39ac16-c05d-4f31-bf95-548edd29ed45}": ("Beheerobject.beheerobjectBeheervak", "R5 C1"),
    "{203a99c6-e080-453e-a57f-735d069ed986}": ("Sportterrein.sportcomplex", "R5 C2"),
    "{0fe2f834-8778-431d-b23a-cd6bf3ad4f37}": ("Verhardingsobject.rijstrook", "R5 C3"),
    "{78e654f7-413e-483c-94f0-806dd8355778}": ("Verhardingsobject.wegvak", "R5 C4"),
    "{d211ebc1-1a17-4daa-ba38-a7c1ebccc929}": ("Meubilair.ondergrond", "R5 C5"),
    "{30ccfc4b-8828-41ad-9e64-c22a79c8badc}": ("Verhardingsobject.wegas", "R5 D1"),
    "{45efbc32-8d34-4cc7-92c3-ea9b36b0113c}": ("Waterobject.lozingspunt", "R5 D2"),
    "{913d2973-73e1-4757-b93e-f0a33c4d8a54}": ("Beheerobject.beheerobjectGebruiksfunctie", "R5 E1"),
    "{1b498cdd-7c24-469c-a98a-c0c8719be63f}": ("Boom.boomTypeBeschermingsstatusPlus", "R5 E2"),
    "{33acd2b7-9f60-4b3d-b418-669c92f84af0}": ("Verhardingsobject.verhardingsobjectWegfunctie", "R5 E6"),
    "{fa9a5e88-6348-4f30-a414-f50808bbeec5}": ("Weginrichtingsobject.weginrichtingsobjectWegfunctie", "R5 E7"),
    "{0aac0396-2356-4710-bcc3-839775b80a98}": ("Speeltoestel.toestelnaam", "R4"),
    "{986018c1-ae38-4694-9aac-61faacc59224}": ("Speeltoestel.toestelcode", "R4"),
    "{a5e4ce1f-db76-4e87-9540-8d74fbb6ace4}": ("Sportterrein.verlicht", "R4"),
}
# R4 en R5: attributen die blijven met een ander type:
# GUID -> (klasse.attribuut, besluit, type, (informatieobject, IMBOR-attribuut) of None)
OMZETTEN = {
    "{21eb620a-e427-43e5-9310-3a658b96dcd9}": ("Kast.adresTelecom", "R5 B1", "CharacterString",
                                               ("Communicatie-informatie", "telecomadres")),
    "{47929f55-3fd3-42f6-8869-77b27100c87e}": ("Groenobject.groenobjectBereikbaarheidPlus", "R5 B2", "enum:bereikbaarheid",
                                               ("Bereikbaarheid-informatie", "bereikbaarheid gedetailleerd")),
    "{55b0f6b3-1e95-4042-9693-62c439752113}": ("Kunstwerk.kunstwerkBereikbaarheidPlus", "R5 B3", "enum:bereikbaarheid",
                                               ("Bereikbaarheid-informatie", "bereikbaarheid gedetailleerd")),
    "{ef7f6cac-307c-460a-994f-a8132f49af96}": ("Vegetatieobject.vegetatieobjectBereikbaarheidPlus", "R5 B4",
                                               "enum:bereikbaarheid",
                                               ("Bereikbaarheid-informatie", "bereikbaarheid gedetailleerd")),
    "{8a6daed1-b22c-4ce1-a90f-9bc81b7aaf36}": ("Meubilair.kleur", "R5 B5", "guid:" + ENUM_KLEUR,
                                               ("Kleur-informatie", "kleur")),
    "{0fa1868f-22d6-47a0-ab45-f7d5f36d8eec}": ("Verhardingsobject.kleur", "R5 B6", "guid:" + ENUM_KLEUR,
                                               ("Kleur-informatie", "kleur")),
    "{10897126-d53a-4576-9426-94b3b84f68d6}": ("Verhardingsobject.verhardingsobjectModaliteit", "R5 B7", "enum:modaliteit",
                                               ("Modaliteit-informatie", "modaliteit")),
    "{a05c2211-2147-4cfa-a101-e2a6435e6852}": ("Kast.BAGCode", "R5 C6", "CharacterString", None),
    "{893982a0-acdd-4ce0-934a-d93179b52c01}": ("Groenobject.knipfrequentie", "R5 E3", "Integer", None),
    "{7df72fab-ead7-425c-b3cb-7803e1da7b11}": ("Klimplant.knipfrequentie", "R5 E4", "Integer", None),
    "{a91713de-21f5-4b4d-966d-c280e3360d5b}": ("Groenobject.maaifrequentie", "R5 E5", "Integer", None),
    "{9d33db3e-9447-4835-bc94-dd4bc26ab933}": ("Speeltoestel.speeltoestelToestelonderdeel", "R4 / R5 F1",
                                               "CharacterString", None),
}
# R5: eigen GGM-relaties als opvolger van een GUID-attribuut: (bron, naam, doel, vervangt)
GGM_RELATIES = [
    ("Sportterrein", "is onderdeel van", "Functionele zonering", "Sportterrein.sportcomplex"),
    ("Verhardingsobject", "is onderdeel van", "Wegvak", "Verhardingsobject.wegvak"),
    ("Meubilair", "staat op", "Geo-object", "Meubilair.ondergrond"),
]
ONOPGELOSTE_TYPES = ("GUID", "Gebruiksfunctie", "TypeBeschermingsstatusPlus", "BereikbaarheidPlus", "Frequentie",
                     "Kleuren", "Modaliteit", "Wegfunctie", "Toestelonderdeel")


def g5(sleutel: str) -> str:
    return "{%s}" % str(uuid.uuid5(NS, sleutel)).upper()


def memo(tekst):
    if not tekst:
        return None, None
    return (tekst, None) if len(tekst) <= 255 else ("<memo>", tekst)


def kard_ruimst(kards, ondergrens_nul=False):
    if not kards:
        return None
    kards = [k if ".." in k else f"{k}..{k}" for k in kards]
    lo = min(int(k.split("..")[0]) for k in kards)
    hi = [k.split("..")[1] for k in kards]
    hi = "*" if "*" in hi else str(max(int(h) for h in hi))
    return f"{0 if ondergrens_nul else lo}..{hi}"


# ---------------------------------------------------------------------------------------------------------------
class Imbor:
    """IMBOR 2025 in MIM-vorm: relatiesoorten, attributen van informatieobjecten en enumeraties."""

    def __init__(self, ttl):
        self.g = g = rdflib.Graph()
        g.parse(ttl, format="turtle")
        self.eq = {s: o for s, o in g.subject_objects(MIM.equivalent)}      # domein-URI -> mim-URI
        self.rev = collections.defaultdict(list)                            # mim-URI -> domein-URI's
        for s, o in self.eq.items():
            self.rev[o].append(s)
        if len(list(g.subjects(RDF.type, MIM.Relatiesoort))) < 1500:
            raise SystemExit("de ttl lijkt niet imbor2025-mim.ttl (te weinig relatiesoorten); niets gewijzigd")

    def naam(self, u):
        m = self.eq.get(u, u)
        n = self.g.value(m, MIM.naam) or self.g.value(u, MIM.naam)
        return str(n) if n is not None else str(u)

    def domein(self, u):
        """De domein-URI (https://data.crow.nl/imbor/def/...) bij een mim-URI, anders de URI zelf."""
        d = [str(x) for x in self.rev.get(u, []) if "/imbor/def/" in str(x)]
        return d[0] if d else str(u)

    def relaties(self):
        for r in self.g.subjects(RDF.type, MIM.Relatiesoort):
            n = str(self.g.value(r, MIM.naam)).strip()
            b, d = self.g.value(r, MIM.bron), self.g.value(r, MIM.doel)
            bn, dn = self.naam(b), self.naam(d)
            verb = None
            if n.startswith(bn + " ") and n.endswith(" " + dn):
                verb = n[len(bn):len(n) - len(dn)].strip()
            if verb not in ALLE_VERBS:
                hits = [v for v in ALLE_VERBS if f" {v} " in f" {n} "]
                verb = hits[0] if len(hits) == 1 else None
            yield dict(uri=str(r), naam=n, verb=verb, kard=str(self.g.value(r, MIM.kardinaliteit) or "0..*"),
                       bron=b, doel=d, bron_naam=bn, doel_naam=dn)

    def attribuut(self, objecttype, attr):
        for o in self.g.subjects(RDF.type, MIM.Objecttype):
            if self.naam(o) != objecttype:
                continue
            for a in self.g.objects(o, MIM.attribuut):
                if self.naam(a) == attr:
                    t = self.g.value(a, MIM.type)
                    return dict(uri=str(a), domein=self.domein(a), definitie=str(self.g.value(a, MIM.definitie) or ""),
                                type=self.naam(t) if t is not None else None,
                                eenheid=str(self.g.value(a, MIM.eenheid) or ""))
        raise SystemExit(f"IMBOR 2025-attribuut {objecttype}.{attr} niet gevonden; niets gewijzigd")

    def enumeratie(self, naam):
        for e in self.g.subjects(RDF.type, MIM.Enumeratie):
            if str(self.g.value(e, MIM.naam)) == naam:
                waarden = []
                for w in self.g.objects(e, MIM.waarde):
                    waarden.append(dict(uri=str(w), domein=self.domein(w), naam=str(self.g.value(w, MIM.naam)),
                                        definitie=str(self.g.value(w, MIM.definitie) or "")))
                return dict(uri=str(e), domein=self.domein(e), naam=naam,
                            waarden=sorted(waarden, key=lambda x: x["naam"].lower()))
        raise SystemExit(f"IMBOR 2025-enumeratie {naam} niet gevonden; niets gewijzigd")


# ---------------------------------------------------------------------------------------------------------------
class Fixer:
    def __init__(self, conn, imbor):
        self.c, self.i = conn, imbor
        self.c.row_factory = sqlite3.Row
        self.changes = 0
        self.tel = collections.Counter()
        self.meld = []
        self.now = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
        v = date.today()
        self.datum_opname = f"{v.day} {MAANDEN[v.month - 1]} {v.year}"
        self.rapport = []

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
        diff = {k: v for k, v in vals.items() if r[k] != v}
        if diff:
            self.c.execute(f"UPDATE {tabel} SET {', '.join(chr(34) + k + chr(34) + '=?' for k in diff)} "
                           f"WHERE {sleutel}=?", [*diff.values(), waarde])
            self.changes += 1
        return list(diff)

    def guid_vrij(self, guid):
        for tabel in ("t_object", "t_attribute", "t_connector", "t_package", "t_diagram", "t_operation"):
            if self.one(f"SELECT 1 FROM {tabel} WHERE upper(ea_guid)=upper(?)", guid):
                return False
        return True

    def xref_als(self, guid, sjabloon_guid):
        tpl = self.one("SELECT * FROM t_xref WHERE upper(Client)=upper(?) AND Name='Stereotypes'", sjabloon_guid)
        cur = self.all("SELECT XrefID, Description FROM t_xref WHERE upper(Client)=upper(?) AND Name='Stereotypes'", guid)
        if len(cur) == 1 and cur[0]["Description"] == tpl["Description"]:
            return
        for x in cur:
            self.run("DELETE FROM t_xref WHERE XrefID=?", x["XrefID"])
        self.insert("t_xref", {"XrefID": g5(f"xref|{guid}"), "Name": "Stereotypes", "Type": tpl["Type"],
                               "Visibility": tpl["Visibility"], "Partition": tpl["Partition"],
                               "Description": tpl["Description"], "Client": guid, "Supplier": "<none>"})

    def tag(self, tabel, sleutel, eid, prop, waarde, v_kol, n_kol, alleen_nieuw=False, als_leeg=False):
        """alleen_nieuw: een bestaande tag niet wijzigen; als_leeg: alleen vullen als de tag nog leeg is."""
        v, n = memo(waarde)
        cur = self.one(f"SELECT PropertyID, {v_kol} AS v, {n_kol} AS n FROM {tabel} WHERE {sleutel}=? AND Property=?",
                       eid, prop)
        if cur is None:
            self.insert(tabel, {sleutel: eid, "Property": prop, v_kol: v, n_kol: n, "ea_guid": g5(f"{tabel}|{eid}|{prop}")})
        elif als_leeg:
            if not (cur["v"] or cur["n"]) and (v or n):
                self.run(f"UPDATE {tabel} SET {v_kol}=?, {n_kol}=? WHERE PropertyID=?", v, n, cur["PropertyID"])
        elif not alleen_nieuw and (cur["v"], cur["n"]) != (v, n):
            self.run(f"UPDATE {tabel} SET {v_kol}=?, {n_kol}=? WHERE PropertyID=?", v, n, cur["PropertyID"])

    def obj_tag(self, oid, prop, waarde, alleen_nieuw=False, als_leeg=False):
        self.tag("t_objectproperties", "Object_ID", oid, prop, waarde, "Value", "Notes", alleen_nieuw, als_leeg)

    def attr_tag(self, aid, prop, waarde, alleen_nieuw=False, als_leeg=False):
        self.tag("t_attributetag", "ElementID", aid, prop, waarde, "VALUE", "NOTES", alleen_nieuw, als_leeg)

    def con_tag(self, cid, prop, waarde, alleen_nieuw=False, als_leeg=False):
        self.tag("t_connectortag", "ElementID", cid, prop, waarde, "VALUE", "NOTES", alleen_nieuw, als_leeg)

    def verwijder_attribuut(self, aid):
        r = self.one("SELECT ea_guid FROM t_attribute WHERE ID=?", aid)
        self.run("DELETE FROM t_attributetag WHERE ElementID=?", aid)
        self.run("DELETE FROM t_xref WHERE upper(Client)=upper(?)", r["ea_guid"])
        self.run("DELETE FROM t_attribute WHERE ID=?", aid)

    def pakket(self, naam, ouder):
        r = self.all("SELECT p.Package_ID FROM t_package p JOIN t_package q ON q.Package_ID=p.Parent_ID "
                     "WHERE p.Name=? AND q.Name=?", naam, ouder)
        if len(r) != 1:
            raise SystemExit(f"package {ouder} > {naam} niet (eenduidig) gevonden; niets gewijzigd")
        return r[0]["Package_ID"]

    def klasse(self, naam):
        r = self.all("SELECT * FROM t_object WHERE Package_ID=? AND Object_Type='Class' AND Name=?", self.p_cls, naam)
        if len(r) != 1:
            raise SystemExit(f"klasse {naam} niet (eenduidig) gevonden in Model IMBOR; niets gewijzigd")
        return r[0]

    def type_van(self, spec):
        """(Type, Classifier) bij 'Decimal', 'enum:<sleutel>' of 'guid:<ea_guid>'."""
        if spec.startswith("enum:"):
            oid = self.enum_oid[spec[5:]]
        elif spec.startswith("guid:"):
            oid = self.one("SELECT Object_ID FROM t_object WHERE upper(ea_guid)=upper(?)", spec[5:])["Object_ID"]
        else:
            oid = self.dt[spec]
        return self.one("SELECT Name FROM t_object WHERE Object_ID=?", oid)["Name"], str(oid)

    def voorouders(self, oid):
        uit, st = set(), [oid]
        while st:
            x = st.pop()
            for y in self.sup[x]:
                if y not in uit:
                    uit.add(y)
                    st.append(y)
        return uit

    # -- 0. controle en inlezen ------------------------------------------------------------------
    def check(self):
        self.step("0. Controle van de vaste punten en inlezen")
        self.p_cls = self.pakket(*PKG_MODEL_IMBOR)
        self.p_enum = self.pakket(*PKG_ENUM)
        self.tpl_assoc = self.one("SELECT * FROM t_connector WHERE upper(ea_guid)=upper(?)", TPL_ASSOC)
        tag_tpl = self.one("SELECT Connector_ID FROM t_connector WHERE upper(ea_guid)=upper(?)", TPL_ASSOC_TAGS)
        self.tpl_attr = self.one("SELECT * FROM t_attribute WHERE upper(ea_guid)=upper(?)", TPL_ATTR)
        self.tpl_enum = self.one("SELECT * FROM t_object WHERE upper(ea_guid)=upper(?)", TPL_ENUM)
        if not (self.tpl_assoc and tag_tpl and self.tpl_attr and self.tpl_enum):
            raise SystemExit("sjabloon (associatie, attribuut of enumeratie) niet gevonden; niets gewijzigd")
        self.tpl_assoc_tags = [t["Property"] for t in self.all(
            "SELECT Property FROM t_connectortag WHERE ElementID=? ORDER BY PropertyID", tag_tpl["Connector_ID"])]
        self.tpl_attr_tags = self.all("SELECT Property, VALUE, NOTES FROM t_attributetag WHERE ElementID=? "
                                      "ORDER BY PropertyID", self.tpl_attr["ID"])
        self.tpl_enum_tags = self.all("SELECT Property, Value, Notes FROM t_objectproperties WHERE Object_ID=? "
                                      "ORDER BY PropertyID", self.tpl_enum["Object_ID"])
        self.tpl_waarde = self.one("SELECT * FROM t_attribute WHERE Object_ID=? ORDER BY Pos LIMIT 1",
                                   self.tpl_enum["Object_ID"])
        self.tpl_waarde_tags = [t["Property"] for t in self.all(
            "SELECT Property FROM t_attributetag WHERE ElementID=? ORDER BY PropertyID", self.tpl_waarde["ID"])]
        self.dt = {}
        for naam in ("CharacterString", "Integer", "Decimal", "Boolean"):
            r = self.all("SELECT o.Object_ID FROM t_object o JOIN t_package p ON p.Package_ID=o.Package_ID "
                         "WHERE o.Name=? AND p.Name=?", naam, PKG_MIM)
            if len(r) != 1:
                raise SystemExit(f"datatype {naam} niet eenduidig in {PKG_MIM}; niets gewijzigd")
            self.dt[naam] = r[0]["Object_ID"]
        for g in (ENUM_KLEUR, ENUM_SOORTNAAM):
            if not self.one("SELECT 1 FROM t_object WHERE upper(ea_guid)=upper(?) AND Object_Type='Enumeration'", g):
                raise SystemExit(f"enumeratie {g} niet gevonden; niets gewijzigd")
        self.sup = collections.defaultdict(set)
        for s, e in self.c.execute("SELECT Start_Object_ID, End_Object_ID FROM t_connector "
                                   "WHERE Connector_Type='Generalization'"):
            self.sup[s].add(e)
        self.naam_van = {r["Object_ID"]: r["Name"] for r in self.all("SELECT Object_ID, Name FROM t_object")}
        n = sum(1 for _ in self.i.g.subjects(RDF.type, MIM.Relatiesoort))
        self.say(f"IMBOR 2025: {n} relatiesoorten; sjablonen en datatypes gevonden")

    # -- 1. relaties uit IMBOR 2025 --------------------------------------------------------------
    def ggm_koppeling(self):
        """IMBOR-URI -> [(soort, Object_ID)] via owl:equivalentClass (klasse) of IMBOR-objecttype (soortwaarde)."""
        klasse = collections.defaultdict(set)
        for r in self.all("SELECT p.Object_ID, p.Value FROM t_objectproperties p JOIN t_object o ON o.Object_ID=p.Object_ID "
                          "WHERE p.Property='owl:equivalentClass' AND o.Object_Type='Class'"):
            klasse[(r["Value"] or "").strip()].add(r["Object_ID"])
        drager = collections.defaultdict(set)
        for r in self.all("SELECT a.Object_ID, a.Classifier FROM t_attribute a JOIN t_object o ON o.Object_ID=a.Object_ID "
                          "WHERE o.Object_Type='Class' AND a.Classifier GLOB '[1-9]*'"):
            drager[int(r["Classifier"])].add(r["Object_ID"])
        soort = collections.defaultdict(set)
        for r in self.all("SELECT t.VALUE, a.Object_ID FROM t_attributetag t JOIN t_attribute a ON a.ID=t.ElementID "
                          "WHERE t.Property='IMBOR-objecttype'"):
            for d in drager.get(r["Object_ID"], ()):
                soort[(r["VALUE"] or "").strip()].add(d)

        def resolve(u):
            for kand in [u] + self.i.rev.get(u, []):
                k = str(kand)
                if k in klasse:
                    return "klasse", klasse[k]
                if k in soort:
                    return "soortwaarde", soort[k]
            return None, set()
        return resolve

    def afleiden(self):
        resolve = self.ggm_koppeling()
        paren = collections.defaultdict(list)
        n_struct = 0
        onbekend = 0
        for r in self.i.relaties():
            if r["verb"] is None:
                onbekend += 1
                continue
            if r["verb"] not in VERBS:
                continue
            bs, bids = resolve(r["bron"])
            ds, dids = resolve(r["doel"])
            if not bids or not dids:
                continue
            n_struct += 1
            r["soortwaarde"] = "soortwaarde" in (bs, ds)
            for b in bids:
                for d in dids:
                    paren[(b, r["verb"], d)].append(r)
        if onbekend:
            self.meld.append(f"{onbekend} IMBOR-relaties met een naam zonder herkenbaar werkwoord overgeslagen")
        heeft_deel = {(b, d) for (b, v, d) in paren if v == "heeft deel"}
        houd = {k: rs for k, rs in paren.items() if not (k[1] == "is onderdeel van" and (k[2], k[0]) in heeft_deel)}
        n_inv = len(paren) - len(houd)
        n_sym = 0
        for (b, v, d) in list(houd):
            if v == "is verbonden met" and (d, v, b) in houd and (b, v, d) in houd and b != d \
                    and self.naam_van[b] > self.naam_van[d]:
                del houd[(b, v, d)]
                n_sym += 1

        def soorten(rs):
            return {r["doel_naam"] for r in rs}
        geerfd = set()
        for k in houd:
            for a in self.voorouders(k[0]):
                ka = (a, k[1], k[2])
                if ka in houd and soorten(houd[k]) <= soorten(houd[ka]):
                    geerfd.add(k)
                    break
        final = {k: rs for k, rs in houd.items() if k not in geerfd}
        self.say(f"structurele relaties met beide kanten in het GGM: {n_struct}; samengevallen op GGM-klassen: "
                 f"{len(paren)}; inverse 'is onderdeel van' weg: {n_inv}; wederzijds 'is verbonden met' samengevoegd: "
                 f"{n_sym}; al geërfd van een voorouder: {len(geerfd)}")
        return final, paren

    def relaties(self):
        self.step("1. Relaties uit IMBOR 2025 (R1, R2)")
        final, paren = self.afleiden()
        tpl = {k: self.tpl_assoc[k] for k in self.tpl_assoc.keys() if k != "Connector_ID"}
        teller = collections.Counter()
        for (b, v, d), rs in sorted(final.items(), key=lambda x: (self.naam_van[x[0][0]], x[0][1],
                                                                  self.naam_van[x[0][2]])):
            sw = any(r["soortwaarde"] for r in rs)
            dest = kard_ruimst([r["kard"] for r in rs], sw)
            inv = paren.get((d, OMGEKEERD.get(v), b), []) if v in OMGEKEERD else []
            if b == d:
                inv = []
            src = kard_ruimst([r["kard"] for r in inv], any(r["soortwaarde"] for r in inv)) or "0..*"
            uuids = sorted(r["uri"].rsplit("mim-", 1)[-1] for r in rs)
            guid = "{%s}" % uuids[0].upper() if len(uuids) == 1 and re.fullmatch(r"[0-9a-f-]{36}", uuids[0]) \
                else g5("imbor-relatie|" + "|".join(uuids))
            toelichting = "Afgeleid uit IMBOR 2025: " + "; ".join(sorted({f"{r['naam']} [{r['kard']}]" for r in rs}))
            if inv:
                toelichting += ". Omgekeerd: " + "; ".join(sorted({f"{r['naam']} [{r['kard']}]" for r in inv}))
            toelichting += "."
            cur = self.one("SELECT * FROM t_connector WHERE upper(ea_guid)=upper(?)", guid)
            doel = {"Name": v, "Stereotype": "Relatiesoort", "Start_Object_ID": b, "End_Object_ID": d,
                    "SourceCard": src, "DestCard": dest, "Top_Mid_Label": v, "Btm_Start_Label": src,
                    "Btm_End_Label": dest, "Connector_Type": "Association", "Direction": "Source -> Destination"}
            if cur is None:
                if not self.guid_vrij(guid):
                    guid = g5("imbor-relatie|" + "|".join(uuids))
                dubbel = self.one("SELECT 1 FROM t_connector WHERE Connector_Type='Association' AND Start_Object_ID=? "
                                  "AND End_Object_ID=? AND Name=?", b, d, v)
                if dubbel:
                    self.meld.append(f"bestaat al: {self.naam_van[b]} '{v}' {self.naam_van[d]}")
                    teller["al aanwezig"] += 1
                    continue
                vals = dict(tpl)
                vals.update(doel)
                vals.update({"Notes": None, "DiagramID": 0, "ea_guid": guid, "Btm_Mid_Label": None})
                cid = self.insert("t_connector", vals)
                teller["nieuw"] += 1
            else:
                cid = cur["Connector_ID"]
                if self.set("t_connector", "Connector_ID", cid, **doel):
                    teller["bijgewerkt"] += 1
                else:
                    teller["ongewijzigd"] += 1
            self.xref_als(guid, TPL_ASSOC)
            for prop in self.tpl_assoc_tags:
                self.con_tag(cid, prop, None, alleen_nieuw=True)
            self.con_tag(cid, "Herkomst", HERKOMST)
            self.con_tag(cid, "Toelichting", toelichting)
            self.con_tag(cid, "Datum opname", self.datum_opname, als_leeg=True)
            self.tel[v] += 1
            self.rapport.append([self.naam_van[b], v, self.naam_van[d], src, dest, "ja" if sw else "nee",
                                 "ja" if b == d else "nee", len(rs), toelichting, guid])
        self.say(f"associaties: {dict(teller)}; per werkwoord: " + ", ".join(f"{v} {self.tel[v]}" for v in VERBS))
        self.say(f"reflexief: {sum(1 for r in self.rapport if r[6] == 'ja')}; via soortwaarde: "
                 f"{sum(1 for r in self.rapport if r[5] == 'ja')}")

    # -- 2. enumeraties --------------------------------------------------------------------------
    def enumeraties(self):
        self.step("2. Enumeraties uit IMBOR 2025")
        self.enum_oid = {}
        tpl = {k: self.tpl_enum[k] for k in self.tpl_enum.keys() if k != "Object_ID"}
        tplw = {k: self.tpl_waarde[k] for k in self.tpl_waarde.keys() if k != "ID"}
        for sleutel, inaam in ENUMS.items():
            e = self.i.enumeratie(inaam)
            guid = g5(f"enum|{e['uri']}")
            naam = "enum_" + inaam
            cur = self.one("SELECT * FROM t_object WHERE upper(ea_guid)=upper(?)", guid)
            if cur is None:
                if self.one("SELECT 1 FROM t_object WHERE Name=? AND Object_Type='Enumeration'", naam):
                    raise SystemExit(f"enumeratie {naam} bestaat al met een andere GUID; niets gewijzigd")
                vals = dict(tpl)
                vals.update({"Name": naam, "Note": f"Domeinwaardelijst {inaam} uit IMBOR 2025.", "ea_guid": guid,
                             "Package_ID": self.p_enum, "Alias": None, "CreatedDate": self.now,
                             "ModifiedDate": self.now, "Author": "Arjen Brienen"})
                oid = self.insert("t_object", vals)
                self.tel["enumeraties nieuw"] += 1
            else:
                oid = cur["Object_ID"]
            self.enum_oid[sleutel] = oid
            self.xref_als(guid, TPL_ENUM)
            for t in self.tpl_enum_tags:
                self.obj_tag(oid, t["Property"], None, alleen_nieuw=True)
            self.obj_tag(oid, "Herkomst", HERKOMST)
            self.obj_tag(oid, "Herkomst definitie", HERKOMST)
            self.obj_tag(oid, "Datum opname", self.datum_opname, als_leeg=True)
            self.obj_tag(oid, "owl:equivalentClass", e["domein"])
            for pos, w in enumerate(e["waarden"]):
                wg = g5(f"waarde|{w['uri']}")
                rw = self.one("SELECT ID FROM t_attribute WHERE upper(ea_guid)=upper(?)", wg)
                if rw is None:
                    vals = dict(tplw)
                    vals.update({"Object_ID": oid, "Name": w["naam"], "Notes": w["definitie"] or None, "Pos": pos,
                                 "ea_guid": wg})
                    aid = self.insert("t_attribute", vals)
                    self.tel["enumeratiewaarden nieuw"] += 1
                else:
                    aid = rw["ID"]
                    self.set("t_attribute", "ID", aid, Name=w["naam"], Notes=w["definitie"] or None, Pos=pos)
                self.xref_als(wg, self.tpl_waarde["ea_guid"])
                for prop in self.tpl_waarde_tags:
                    self.attr_tag(aid, prop, None, alleen_nieuw=True)
                self.attr_tag(aid, "owl:sameAs", w["domein"])
            self.say(f"{naam}: {len(e['waarden'])} waarden")

    # -- 3 en 4. attributen ----------------------------------------------------------------------
    def attribuut_tags(self, aid, imbor_attr=None, oude_naam=None, domeinlijst=None, imbor_datatype=None):
        for t in self.tpl_attr_tags:
            self.attr_tag(aid, t["Property"], None if t["Property"] not in ("Mogelijk geen waarde",
                          "Heeft tijdlijn geldigheid", "Heeft tijdlijn registratie", "Indicatie formele historie",
                          "Indicatie materiele historie", "Indicatie in onderzoek") else t["VALUE"], alleen_nieuw=True)
        self.attr_tag(aid, "Mogelijk geen waarde", "Ja")
        if imbor_attr is not None:
            self.attr_tag(aid, "Herkomst", HERKOMST)
            self.attr_tag(aid, "Herkomst definitie", HERKOMST)
            if imbor_attr["eenheid"]:
                self.attr_tag(aid, "Eenheid", EENHEID.get(imbor_attr["eenheid"], imbor_attr["eenheid"]))
        if oude_naam:
            self.attr_tag(aid, "GGM-naam", oude_naam)
        if domeinlijst is not None:
            self.attr_tag(aid, "Domeinwaardelijst", domeinlijst)
        if imbor_datatype is not None:
            self.attr_tag(aid, "IMBOR-datatype", imbor_datatype)

    def naam_botst(self, oid, naam, eigen_aid=None):
        ids = {oid} | self.voorouders(oid)
        m = ", ".join("?" * len(ids))
        r = self.all(f"SELECT a.ID, o.Name FROM t_attribute a JOIN t_object o ON o.Object_ID=a.Object_ID "
                     f"WHERE a.Object_ID IN ({m}) AND a.Name=?", *ids, naam)
        return [x["Name"] for x in r if x["ID"] != eigen_aid]

    def attributen_r3(self):
        self.step("3. Attributen R3: twaalf vervallen attributen komen terug")
        tpl = {k: self.tpl_attr[k] for k in self.tpl_attr.keys() if k != "ID"}
        for klasse, oud, guid, io, inaam, spec in R3:
            k = self.klasse(klasse)
            ia = self.i.attribuut(io, inaam) if io else None
            naam = inaam or oud
            notes = ia["definitie"] if ia else DEF_MONUMENT
            typ, cls = self.type_van(spec)
            dl = None
            if spec.startswith(("enum:", "guid:")):
                dl = typ[5:] if typ.startswith("enum_") else typ
            cur = self.one("SELECT * FROM t_attribute WHERE upper(ea_guid)=upper(?)", guid)
            botst = self.naam_botst(k["Object_ID"], naam, cur["ID"] if cur else None)
            if botst:
                raise SystemExit(f"{klasse}.{naam} botst met een attribuut van {', '.join(botst)}; niets gewijzigd")
            doel = {"Object_ID": k["Object_ID"], "Name": naam, "Notes": notes, "Type": typ, "Classifier": cls,
                    "LowerBound": "0", "UpperBound": "1", "Stereotype": "Attribuutsoort"}
            if cur is None:
                pos = self.one("SELECT coalesce(max(Pos), -1) + 1 AS p FROM t_attribute WHERE Object_ID=?",
                               k["Object_ID"])["p"]
                vals = dict(tpl)
                vals.update(doel)
                vals.update({"Pos": pos, "ea_guid": guid, "Default": None, "Style": None, "Container": None})
                aid = self.insert("t_attribute", vals)
                self.attr_tag(aid, "Datum opname", self.datum_opname)
                self.tel["R3 teruggezet"] += 1
                self.say(f"terug: {klasse}.{naam} ({typ}; was {oud})")
            else:
                aid = cur["ID"]
                self.set("t_attribute", "ID", aid, **doel)
            self.xref_als(guid, TPL_ATTR)
            self.attribuut_tags(aid, ia, oud if oud != naam else None, dl,
                                "Enumeratie" if spec.startswith("enum:") else ("Referentie" if spec.startswith("guid:")
                                                                                else None))

    def attributen_r4_r5(self):
        self.step("4. Attributen R4 en R5: vervallen en omzetten")
        for guid, (wat, besluit) in VERVALT.items():
            r = self.one("SELECT ID FROM t_attribute WHERE upper(ea_guid)=upper(?)", guid)
            if r is None:
                self.tel["vervallen: al weg"] += 1
                continue
            self.verwijder_attribuut(r["ID"])
            self.tel["vervallen"] += 1
            self.say(f"vervalt: {wat} ({besluit})")
        for guid, (wat, besluit, spec, imb) in OMZETTEN.items():
            r = self.one("SELECT * FROM t_attribute WHERE upper(ea_guid)=upper(?)", guid)
            if r is None:
                raise SystemExit(f"attribuut {wat} ({guid}) niet gevonden; niets gewijzigd")
            ia = self.i.attribuut(*imb) if imb else None
            typ, cls = self.type_van(spec)
            doel = {"Type": typ, "Classifier": cls, "LowerBound": "0", "UpperBound": "1", "Stereotype": "Attribuutsoort"}
            oud = wat.split(".", 1)[1]
            if ia:
                doel.update({"Name": imb[1], "Notes": ia["definitie"]})
                botst = self.naam_botst(r["Object_ID"], imb[1], r["ID"])
                if botst:
                    raise SystemExit(f"{wat} -> {imb[1]} botst met een attribuut van {', '.join(botst)}; niets gewijzigd")
            d = self.set("t_attribute", "ID", r["ID"], **doel)
            if d:
                self.tel["omgezet"] += 1
                self.say(f"omgezet: {wat} -> {doel.get('Name', oud)} : {typ} [0..1] ({besluit})")
            self.xref_als(r["ea_guid"], TPL_ATTR)
            dl = None
            if spec.startswith(("enum:", "guid:")):
                dl = typ[5:] if typ.startswith("enum_") else typ
            self.attribuut_tags(r["ID"], ia, oud if ia and oud != imb[1] else None, dl,
                                "Enumeratie" if spec.startswith("enum:") else ("Referentie" if spec.startswith("guid:")
                                                                                else None))
            if not ia and spec in self.dt:
                self.attr_tag(r["ID"], "Domeinwaardelijst", None)
                self.attr_tag(r["ID"], "IMBOR-datatype", None)

    # -- 5. eigen GGM-relaties -------------------------------------------------------------------
    def ggm_relaties(self):
        self.step("5. Eigen GGM-relaties als opvolger van een GUID-attribuut (R5)")
        tpl = {k: self.tpl_assoc[k] for k in self.tpl_assoc.keys() if k != "Connector_ID"}
        for bron, naam, doel, vervangt in GGM_RELATIES:
            b, d = self.klasse(bron)["Object_ID"], self.klasse(doel)["Object_ID"]
            guid = g5(f"ggm-relatie|{bron}|{naam}|{doel}")
            velden = {"Name": naam, "Stereotype": "Relatiesoort", "Start_Object_ID": b, "End_Object_ID": d,
                      "SourceCard": "0..*", "DestCard": "0..1", "Top_Mid_Label": naam, "Btm_Start_Label": "0..*",
                      "Btm_End_Label": "0..1", "Connector_Type": "Association", "Direction": "Source -> Destination"}
            cur = self.one("SELECT * FROM t_connector WHERE upper(ea_guid)=upper(?)", guid)
            if cur is None:
                vals = dict(tpl)
                vals.update(velden)
                vals.update({"Notes": None, "DiagramID": 0, "ea_guid": guid, "Btm_Mid_Label": None})
                cid = self.insert("t_connector", vals)
                self.say(f"nieuw: {bron} 0..* '{naam}' {doel} 0..1 (vervangt {vervangt})")
            else:
                cid = cur["Connector_ID"]
                self.set("t_connector", "Connector_ID", cid, **velden)
            self.xref_als(guid, TPL_ASSOC)
            for prop in self.tpl_assoc_tags:
                self.con_tag(cid, prop, None, alleen_nieuw=True)
            self.con_tag(cid, "Toelichting", f"Opvolger van het GUID-attribuut {vervangt} uit het oude IMBOR-deel "
                                             f"(besluit R5); geen IMBOR 2025-relatie.")
            self.con_tag(cid, "Datum opname", self.datum_opname, als_leeg=True)
            self.rapport.append([bron, naam, doel, "0..*", "0..1", "nee", "nee", 0,
                                 f"Eigen GGM-relatie; vervangt {vervangt}.", guid])

    # -- 6. eindcontrole -------------------------------------------------------------------------
    def verify(self):
        self.step("6. Eindcontrole")
        p = []
        q = lambda sql, *a: self.one(sql, *a)[0]  # noqa: E731
        m = ", ".join("?" * len(ONOPGELOSTE_TYPES))
        n = q(f"SELECT COUNT(*) FROM t_attribute a JOIN t_object o ON o.Object_ID=a.Object_ID WHERE o.Package_ID=? "
              f"AND a.Type IN ({m})", self.p_cls, *ONOPGELOSTE_TYPES)
        if n:
            p.append(f"{n} attributen in Model IMBOR met GUID of een niet-bestaand type")
        n = q("SELECT COUNT(*) FROM t_attribute a JOIN t_object o ON o.Object_ID=a.Object_ID WHERE o.Package_ID=? "
              "AND o.Object_Type='Class' AND (a.Classifier IS NULL OR a.Classifier IN ('', '0'))", self.p_cls)
        if n:
            p.append(f"{n} attributen in Model IMBOR zonder classifier")
        for tabel, sql in (
                ("dubbele GUID's", "SELECT COUNT(*) FROM (SELECT upper(ea_guid) g FROM (SELECT ea_guid FROM t_object "
                 "UNION ALL SELECT ea_guid FROM t_attribute UNION ALL SELECT ea_guid FROM t_connector) "
                 "GROUP BY 1 HAVING COUNT(*)>1)"),
                ("connectoren", "SELECT COUNT(*) FROM t_connector WHERE Start_Object_ID NOT IN (SELECT Object_ID FROM t_object) "
                                "OR End_Object_ID NOT IN (SELECT Object_ID FROM t_object)"),
                ("connectortags", "SELECT COUNT(*) FROM t_connectortag WHERE ElementID NOT IN (SELECT Connector_ID FROM t_connector)"),
                ("attribuuttags", "SELECT COUNT(*) FROM t_attributetag WHERE ElementID NOT IN (SELECT ID FROM t_attribute)"),
                ("classifiers", "SELECT COUNT(*) FROM t_attribute WHERE Classifier GLOB '[1-9]*' AND CAST(Classifier AS INTEGER) "
                                "NOT IN (SELECT Object_ID FROM t_object)")):
            n = q(sql)
            if n:
                p.append(f"{n} {'gevallen' if tabel.startswith('dubbele') else 'wezen'}: {tabel}")
        n = q("SELECT COUNT(*) FROM t_connector c JOIN t_object s ON s.Object_ID=c.Start_Object_ID "
              "JOIN t_object e ON e.Object_ID=c.End_Object_ID WHERE c.Connector_Type='Association' "
              "AND s.Package_ID=? AND e.Package_ID=?", self.p_cls, self.p_cls)
        dub = q("SELECT COUNT(*) FROM (SELECT Start_Object_ID, Name FROM t_connector WHERE Connector_Type='Association' "
                "AND Start_Object_ID IN (SELECT Object_ID FROM t_object WHERE Package_ID=?) GROUP BY 1, 2 HAVING COUNT(*)>1)",
                self.p_cls)
        self.say(f"associaties binnen Model IMBOR: {n}; (klasse, naam)-combinaties die vaker voorkomen: {dub} (R2)")
        for mld in self.meld:
            self.say(f"LET OP: {mld}")
        for x in p:
            self.say(f"AFWIJKING: {x}")
        return len(p)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("qea", help="pad naar de .qea (SQLite) van het GGM")
    ap.add_argument("--ttl", required=True, help="pad naar imbor2025-mim.ttl")
    ap.add_argument("--proef", help="proefdraai op een kopie die bewaard blijft op dit pad")
    ap.add_argument("--apply", action="store_true", help="wijzigingen vastleggen in de echte .qea (met back-up)")
    ap.add_argument("--csv", help="schrijf de toegevoegde relaties naar dit CSV-bestand")
    args = ap.parse_args()
    if args.apply and args.proef:
        raise SystemExit("kies --proef of --apply, niet beide")

    print("IMBOR 2025 inlezen ...")
    imbor = Imbor(args.ttl)
    target = args.qea
    if args.proef:
        if pathlib.Path(args.proef).resolve() == pathlib.Path(args.qea).resolve():
            raise SystemExit("--proef mag niet het echte bestand zijn")
        shutil.copyfile(args.qea, args.proef)
        target = args.proef
    elif args.apply:
        backup = f"{args.qea}.backup-{date.today().isoformat()}-voor-imbor-relaties"
        if pathlib.Path(backup).exists():
            raise SystemExit(f"back-up {backup} bestaat al; niets gewijzigd")
        shutil.copyfile(args.qea, backup)
        print(f"back-up: {backup}")
    else:
        tmp = tempfile.NamedTemporaryFile(prefix="fix_imbor_2025_relaties-", suffix=".qea", delete=False)
        tmp.close()
        shutil.copyfile(args.qea, tmp.name)
        target = tmp.name
    conn = sqlite3.connect(target, isolation_level=None)
    conn.execute("BEGIN")
    f = Fixer(conn, imbor)
    try:
        f.check()
        f.relaties()
        f.enumeraties()
        f.attributen_r3()
        f.attributen_r4_r5()
        f.ggm_relaties()
        problems = f.verify()
    except BaseException:
        conn.execute("ROLLBACK")
        conn.close()
        if not args.apply:
            pathlib.Path(target).unlink(missing_ok=True)
        raise

    if args.csv:
        with open(args.csv, "w", newline="", encoding="utf-8") as fh:
            w = csv.writer(fh, delimiter=";")
            w.writerow(["bron (GGM)", "relatie", "doel (GGM)", "kardinaliteit bron", "kardinaliteit doel",
                        "via soortwaarde", "reflexief", "aantal IMBOR-relaties", "toelichting", "ea_guid"])
            w.writerows(f.rapport)
        print(f"CSV: {args.csv} ({len(f.rapport)} relaties)")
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
