#!/usr/bin/env python3
"""Correctie uit GitHub-issue 59 (dec 2026): verdachte datatypes in de v3.0.0-.qea van het GGM.

Ashkan vond 109 attributen waarvan het datatype niet bij de naam past (datum als bedrag, bedrag
als datum, datum als tekst of geheel getal, Decimal zonder Lengte, een eigen attribuut 'id').
De meeste fouten komen uit de bronmodellen (vooral de Inkomen-proposal) en zijn bij de
MIM-omzetting van 4 nov 2026 getrouw overgenomen (Geldbedrag/bedrag werd Decimal 10,2 EUR).
Bij de analyse kwamen in dezelfde modellen nog 43 kopieerfouten boven die de naamcontrole niet
ziet (een attribuut kreeg het type van zijn buurman). Dit script corrigeert beide.

Het doeltype komt uit wat het GGM beschikbaar heeft (de «Extern»-pakketten): MIM11 Primitieve
datatypen (Boolean, CharacterString, Date, DateTime, Day, Decimal, Integer, Month, Real, URI, Year),
GGM Datatypes (Bedrag, Blob, Email, GUID, IBAN, NEN3610ID, OnvolledigeDatum, Telefoonnummer, Tijd;
Dag/Jaar/Maand dubbelen met MIM) en GML3 (GM_*), plus de enumeraties in het model.

Twee varianten (--variant), alleen verschillend voor geldbedragen en telefoonnummers:
  ggm  (standaard) bedragen worden het GGM-datatype Bedrag, telefoonnummers Telefoonnummer; daarna
       (groep 7) worden de attributen die op 4 nov 2026 van Bedrag/Geldbedrag, GUID, Email, IBAN en
       Telefoonnummer naar een MIM-primitief met tags gingen, terug op hun GGM-datatype gezet. De tags
       (Lengte 10,2, Eenheid EUR, Formeel patroon) blijven staan, zodat LOD en DDL niets verliezen.
  mim  de keuze van 4 nov 2026: Decimal 10,2 met Eenheid EUR, CharacterString 10 met patroon.

Per attribuut (opgezocht op ea_guid) zet het de gewenste stand:
  - typetekst en classifier (MIM-primitief, GGM-datatype, StdIndJN of een IMBOR-enumeratie);
  - de MIM-tags Lengte, Eenheid en Formeel patroon (leeg = NULL, zoals bij de andere attributen);
  - de EA-velden Length, Precision en Scale (voor de DDL-templates);
  - of het verwijdert het attribuut (de zes 'id'-attributen in Model ICT), met tags en xref.
Attributen met doel 'ongewijzigd' staan in het rapport maar worden niet aangeraakt.

Standaard dry-run: voert alles uit op een tijdelijke kopie, schrijft het rapport en laat de .qea
ongemoeid. Met --apply in één transactie in de .qea zelf (Enterprise Architect gesloten, back-up
gemaakt). Idempotent: een tweede run meldt 0 wijzigingen. Ontbreekt een GUID (bijvoorbeeld
Heffing.aantalOpgegeven in een .qea zonder de Leges-proposal), dan weigert --apply, tenzij
--ontbrekend-overslaan.

Gebruik:
  python3 -I tools/fixes/fix_issue_59.py "v3.0.0/Gemeentelijk Gegevensmodel.qea" --rapport tools/issue-59-datatypes.md
  python3 -I tools/fixes/fix_issue_59.py "v3.0.0/Gemeentelijk Gegevensmodel.qea" --apply [--variant mim]
"""
import argparse
import os
import shutil
import sqlite3
import sys
import tempfile
import uuid
from dataclasses import dataclass
from datetime import datetime

MIM11_PKG = "MIM11 Primitieve datatypen"
GGM_PKG = "GGM Datatypes"
MIM = ("CharacterString", "Integer", "Decimal", "Real", "Boolean", "Date")
GGM = ("Bedrag", "Telefoonnummer", "GUID", "Email", "IBAN", "OnvolledigeDatum")
# basistype voor de EA-velden Length/Precision/Scale (DDL-templates)
BASIS = {"Bedrag": "Decimal", "Telefoonnummer": "CharacterString", "GUID": "CharacterString",
         "Email": "CharacterString", "IBAN": "CharacterString"}
TAGS = ("Lengte", "Eenheid", "Formeel patroon")
# de patronen die tools/fixes/fix_datatypes_mim.py op 4 nov 2026 zette
PATROON = {
    "GUID": r"^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$",
    "Email": r"^[^@\s]+@[^@\s]+\.[^@\s]+$",
    "IBAN": r"^[A-Z]{2}[0-9]{2}[A-Z0-9]{1,30}$",
    "Telefoonnummer": r"^[0-9]{10}$",
}


@dataclass(frozen=True)
class Doel:
    type: str | None            # None = attribuut verwijderen; "=" = ongewijzigd laten
    lengte: str | None = None   # CharacterString: '8'; Decimal: '10,2'
    eenheid: str | None = None
    patroon: str | None = None  # tag Formeel patroon

    def tekst(self) -> str:
        if self.type is None:
            return "verwijderen"
        if self.type == "=":
            return "ongewijzigd"
        s = self.type
        if self.lengte:
            s += f" ({self.lengte})"
        if self.eenheid:
            s += f" {self.eenheid}"
        return s


DATE = Doel("Date")
CS = Doel("CharacterString")
INT = Doel("Integer")
BEDRAG = Doel("Bedrag", "10,2", "EUR")        # variant mim: Decimal 10,2 EUR (afspraak 4 nov 2026)
TELEFOON = Doel("Telefoonnummer", "10", None, PATROON["Telefoonnummer"])  # variant mim: CharacterString 10
ONVOLLEDIG = Doel("OnvolledigeDatum")


def REAL(eenheid=None):
    return Doel("Real", None, eenheid)
PERC = Doel("Decimal", "5,2", "%")
JN = Doel("StdIndJN")
LAAT = Doel("=")
WEG = Doel(None)

# (groep, ea_guid, klasse, attribuut, doel, twijfel, toelichting)
G1, G2, G3, G4, G5, G6, G7 = "g1", "g2", "g3", "g4", "g5", "g6", "g7"
WIJZIGINGEN = [
    # 1. Vrijwel zeker fout (issue)
    (G1, "{886BAAEB-6CC6-46FD-834C-047093C9EFB6}", "Betaalcomponent", "Boekingsdatum", DATE, False, ""),
    (G1, "{3FB2F2C9-B4F9-4E80-886B-588FA5DFF8B1}", "Correctie", "Boekingsdatum", DATE, False, ""),
    (G1, "{CDF3DB90-C70C-452E-8AB2-E0BAB1DB108B}", "Gestopt betaald werk", "Laatste salarisdatum", DATE, False, ""),
    (G1, "{DEACC608-919A-4553-B20D-5172AA16EDF4}", "Gestopt of verkocht eigen bedrijf", "KvK-inschrijfnummer",
     Doel("CharacterString", "8"), False, "zoals KVKnummer bij NietNatuurlijkPersoon en MaatschappelijkeActiviteit"),
    (G1, "{DE7E7A25-DB88-4367-851A-FFC3AC67B5A1}", "Gestopt of verkocht eigen bedrijf", "Verkoopbedrag", BEDRAG, False, ""),
    (G1, "{12B62AA6-2988-4DFC-B22F-266D083991FD}", "Invorderingsbasis", "Vaststeldatum aflossingscapaciteit", DATE, False, ""),
    (G1, "{C2928694-F32F-46B6-B518-460EAB3556B6}", "Invorderingsbasis", "Vaststeldatum beslagvrije voet", DATE, False, ""),
    (G1, "{781E3360-4838-4403-9FD1-F3FE0CA8B1AD}", "Invorderingsbasis", "Vaststeldatum invorderingsmogelijkheid", DATE, False, ""),
    (G1, "{795B58C1-A47B-4EF9-A839-CDCEC8CDB660}", "Krediethypotheek", "Vestigingsdatum", DATE, False, ""),
    (G1, "{2BEE3AA8-376E-4FC2-AF6E-7A18868BD886}", "Kwijtschelding", "Boekingsdatum", DATE, False, ""),
    (G1, "{249D5D67-6A87-4DFB-923B-559FDB61DA08}", "Leveringscomponent", "Einddatum", DATE, False, ""),
    (G1, "{9D6481B8-5756-4A56-94DB-7D1937200CD8}", "Leveringscomponent", "Periode startdatum", DATE, False, ""),
    (G1, "{44761B7A-FD68-4041-BF26-762B673F99AD}", "Periodiek dienst Bijz. bijstand", "Einddatum", DATE, False, ""),
    (G1, "{1F6D9354-55C9-4C18-8914-849174A4366A}", "Periodiek dienst Bijz. bijstand", "Startdatum", DATE, False, ""),
    (G1, "{F3E69C32-28F2-4388-A312-E14C6C2A46FF}", "Restitutie", "Betaaldatum", DATE, False, ""),
    (G1, "{4C25CB47-7B36-4F97-BD21-A01ED24228AF}", "Restitutie", "Boekingsdatum", DATE, False, ""),
    (G1, "{1538451F-8A9B-404d-B995-F5089CA4A53F}", "Subsidie", "gerealiseerdeProjectkosten", BEDRAG, False, ""),
    (G1, "{6A2EEDA0-51D3-4474-A6C7-47ABE8F153A5}", "Vermindering terugvordering", "Boekingsdatum", DATE, False, ""),
    (G1, "{512C5DA1-9CCD-4FAB-BAEB-0943CE4F6176}", "Vermindering terugvordering", "Vaststeldatum", DATE, False, ""),
    (G1, "{AA0CB3B8-C4D4-41CA-81CE-DCD68E3867D2}", "Vertrek uit asielzoekerscentrum", "Einddatum weekgeld COA", DATE, False, ""),
    (G1, "{7511B935-5041-4ACA-9550-8A3C37BDDD99}", "Vertrek uit asielzoekerscentrum", "Ingangsdatum huurcontract", DATE, False, ""),
    (G1, "{89CB9C4E-1B5E-41CB-BC41-6F5A52A9400A}", "Voorwaarde", "Vastleggingsdatum", DATE, False, ""),
    (G1, "{F48B9436-C3E6-47D6-A441-214ED94AC9F5}", "Vordering", "Periode einddatum", DATE, False, ""),
    (G1, "{FD50AC53-71ED-45FB-B526-3643CD409BCC}", "Vordering", "Periode startdatum", DATE, False, ""),
    (G1, "{D12AA7E1-56C5-4E3B-B388-5119280247B2}", "Vordering", "Vaststeldatum terugvordering", DATE, False, ""),
    (G1, "{179EED91-D480-4BD4-8E0F-055B3F103F78}", "Vordering", "Verjaringsdatum", DATE, False, ""),
    (G1, "{79194D00-CC2D-448e-B3FC-356CC81AA20B}", "Werkervaring", "Aantal jaren werkzaam in beroep", INT, False, ""),
    # 2. Waarschijnlijk fout (issue): datums Date, bedragen Decimal 10,2 EUR
    (G2, "{DE59483F-ADD9-4364-B865-43D5138340D2}", "Aanvraagtype", "Einddatum", DATE, False, ""),
    (G2, "{0FCD439E-217D-4CA5-92FF-B16216B1E5E9}", "Aanvraagtype", "Startdatum", DATE, False, ""),
    (G2, "{CE88C09F-1827-4891-9BBF-6506FF4B9303}", "Aflossing", "Bedrag", BEDRAG, False, ""),
    (G2, "{C111FC35-8811-42F7-88DF-C001FF412050}", "Aflossing", "Boekingsdatum", DATE, False, ""),
    (G2, "{0C25BE94-A305-4EEF-B19F-F697B5D4061E}", "Aflossing", "Ontvangstdatum", DATE, False, ""),
    (G2, "{A39D4EB5-8BAA-4791-B563-3AF07140ECC3}", "Aflossingsafspraak", "Bedrag", BEDRAG, False, ""),
    (G2, "{E571E08E-25D3-437A-A4A8-105506772517}", "Aflossingsafspraak", "Einddatum", DATE, False, ""),
    (G2, "{8900CB18-EA10-43AF-987F-A8799CD327FE}", "Aflossingsafspraak", "Startdatum", DATE, False, ""),
    (G2, "{0681A6C4-E88E-4054-8136-8AEC2AF0169D}", "Aflossingsplan", "Einddatum", DATE, False, ""),
    (G2, "{879A7335-C4A1-4F30-AD28-D70525172E32}", "Aflossingsplan", "Startdatum", DATE, False, ""),
    (G2, "{7F1BCB59-5B92-430E-861A-102AF03F24A1}", "Betalingsblokkade", "Initiële aanmaakdatum", DATE, False, ""),
    (G2, "{AF5302E4-CFC7-4BA4-8FD1-182660BFA0D4}", "Debiteur", "Opvoerdatum", DATE, False, ""),
    (G2, "{74DF76BA-CA76-4362-A867-4DEE4525AA6C}", "Declaratie", "datumDeclaratie", DATE, False, ""),
    (G2, "{1EE13271-FF6B-4bae-BC43-65F878038F38}", "Declaratie", "declaratieBedrag", BEDRAG, False,
     "het iWmo/iJw-bericht rekent in eurocenten; het GGM legt het bedrag vast"),
    (G2, "{678A1A26-179B-477A-B9D6-908114338529}", "Dienst", "Begindatum", DATE, False, ""),
    (G2, "{043821FD-404A-4621-80D3-CCF1E2A8FA05}", "Dienst", "Einddatum", DATE, False, ""),
    (G2, "{FBD3DACC-E2E4-4A82-A6B4-1A065454A1F7}", "Dienst", "Startdatum statusformulier", DATE, False, ""),
    (G2, "{D76966D4-2D97-468B-9839-521992995802}", "Diensttype", "Einddatum", DATE, False, ""),
    (G2, "{E3177099-B77D-4696-9A66-5E791DB8A473}", "Diensttype", "Startdatum", DATE, False, ""),
    (G2, "{E9297A6D-6757-4DB5-B078-5935A3CE78B6}", "Interventieverzoek", "Verzoekdatum", DATE, False, ""),
    (G2, "{6610AF69-4DC9-4900-96C2-B4083907F5B7}", "Leenbijstand", "Bedrag", BEDRAG, False, ""),
    (G2, "{46E54340-C2A8-4E6C-9DB5-F406329D6857}", "Leenbijstand", "Boekingsdatum", DATE, False, ""),
    (G2, "{213E2979-209E-4846-B03C-C9F64AD32863}", "Leenbijstand", "Ontvangstdatum", DATE, False, ""),
    (G2, "{53BC9D9B-2352-4658-ACE9-B147B6E6EE82}", "Leveringscomponenttype", "Einddatum", DATE, False, ""),
    (G2, "{6A491E5A-BDEE-4981-9824-BEDAF8FB632F}", "Leveringscomponenttype", "Normbedrag", BEDRAG, False, ""),
    (G2, "{439050B9-A9D9-4357-AAA8-903818BE41A0}", "Leveringscomponenttype", "Startdatum", DATE, False, ""),
    (G2, "{295C0304-9F6D-425C-B145-8BD82BF6EA49}", "Leveringsspecificatie", "Periode einddatum", DATE, False, ""),
    (G2, "{61CCDED8-3A03-4BE1-822A-9C83A8186E82}", "Leveringsspecificatie", "Periode startdatum", DATE, False, ""),
    (G2, "{48066A01-0599-4757-B34D-8AB23E78E869}", "MAP", "DatumEindgesprekMAP", DATE, False, ""),
    (G2, "{9DFAB974-CF1F-4d8b-8A4C-13BD6A50D6D7}", "Nationaliteit", "Datum opnamen", DATE, False, ""),
    (G2, "{E1EB6152-0130-4649-A547-DFE890DDB884}", "NatuurlijkPersoon", "datumGeboorte", ONVOLLEDIG, True,
     "RSGB/BRP: geboortedatum kan deels onbekend zijn (was AN22); zoals datumVestigingNederland in Model Kern RSGB. "
     "GeboorteIngeschrevenPersoon.datumGeboorte is Date"),
    (G2, "{0C911D2A-0457-4a6e-9178-1089A4632DB1}", "NatuurlijkPersoon", "datumOverlijden", ONVOLLEDIG, True, "idem (OverlijdenIngeschrevenPersoon.datumOverlijden is Date)"),
    (G2, "{B89F1C27-F96E-4336-BF68-9E62BDE92C53}", "Onderdeel beschikking", "Datum beschikking diensttype", DATE, False, ""),
    (G2, "{0713CE16-DC59-4553-A61B-B6F128CCC0FA}", "Reden aanvraag", "Gewenste ingangsdatum", DATE, False, ""),
    (G2, "{03F674F1-951C-489E-B3E9-288F23D55DC8}", "Regeling", "Einddatum", DATE, False, ""),
    (G2, "{B5A15DE3-46C4-46A8-AFD0-FDED0D12E9EC}", "Regeling", "Startdatum", DATE, False, ""),
    (G2, "{9B45FA92-C999-4dc0-82CB-296FCD1401C9}", "SociaalTeamDossier", "datumVaststelling", DATE, False, ""),
    (G2, "{1E39A69A-43FD-428b-A2A0-FEAB42AD3EFD}", "Vastgoedcontractregel", "bedrag", BEDRAG, False, ""),
    (G2, "{891D01DE-9F02-4b68-BC05-C9D862AAB1D4}", "Verhuurbaar Eenheid", "huurprijs", BEDRAG, False, ""),
    (G2, "{93499A8A-FB74-4265-80A9-375E03FA35A8}", "Verplichting Wmo Jeugd", "Einddatumgepland", DATE, False, ""),
    (G2, "{BBDE5037-4E83-4346-A963-CD38188D04E7}", "Verplichting Wmo Jeugd", "Feitelijke Einddatum", DATE, False, ""),
    (G2, "{73E4A691-3DEC-4328-967C-5E868FD8D533}", "Werkzaamheden anders dan in arbeidsverhouding",
     "Bedrag netto inkomsten uit Wadia", BEDRAG, False, ""),
    (G2, "{BBE22FEB-797B-479d-80AC-97CD03396319}", "Wijk", "datumEinde", DATE, False, ""),
    # 3. Mogelijk bewust (issue): datum zonder ja/nee-lezing wordt Date, ja/nee-vragen blijven
    (G3, "{E432C0C6-4AD3-4d0b-9541-C44CA50F8D49}", "Alimentatie", "Bedrag in convenant", LAAT, True,
     "ja/nee-vraag: is het bedrag in een convenant vastgelegd? (het bedrag staat in Bedrag aan andere rekeningen)"),
    (G3, "{051C04EF-9807-4f2d-BE72-DA960DDF4EFD}", "Alimentatie", "Juiste bedrag betaald door ex partner", LAAT, True,
     "ja/nee-vraag: betaalt de ex-partner het juiste bedrag?"),
    (G3, "{5993B83E-690F-48AF-ADBD-1D72897F7B02}", "Gestopte detentie", "Einddatum detentie", DATE, False,
     "hele klasse heeft StdIndJN gekregen (ook Duur en Soort uitkering, groep 6)"),
    (G3, "{BC6A6D14-30D7-4546-B90E-8ADFEDFA8089}", "Gestopte uitkering", "Ingangsdatum WGA binnen periode", LAAT, True,
     "ja/nee-vraag: valt de ingangsdatum binnen de periode? (de datum zelf staat in Startdatum WW- of WGA-uitkering)"),
    (G3, "{BEA75159-0F62-4970-8F1E-1930F7AF72D6}", "Ingang bijstandsuitkering", "Afwijkende ingangsdatum", DATE, True,
     "of het ja/nee-feit staat al in Reden afwijkende startdatum.Reden afwijking aanwezig"),
    (G3, "{FAB4FEBD-7E9E-4481-9560-A1FF09583778}", "Ingang bijstandsuitkering", "Datum melding bij gemeente", DATE, False, ""),
    (G3, "{0011A5C3-02F8-4C6B-9D21-167F34DB0872}", "Ingang bijstandsuitkering", "Gewenste startdatum uitkering", DATE, False, ""),
    (G3, "{92BF36B6-9243-404c-891B-25E81887E6A0}", "Stage", "Maaltijdvergoeding", LAAT, True, "ja/nee-vraag: ontvangt u een maaltijdvergoeding?"),
    (G3, "{CE8F237D-9C0E-4600-B920-BCA69AEAB54C}", "Stage", "Onkostenvergoeding", LAAT, True, "idem"),
    (G3, "{D16DC212-E7A7-41aa-8068-3EB9C8FE9AB5}", "Stage", "Reiskostenvergoeding", LAAT, True, "idem"),
    (G3, "{774AC3B1-432B-44c1-B0A8-33FC0B042ABF}", "Stage", "Vergoeding in natura", LAAT, True, "idem"),
    (G3, "{E49733F7-7418-4166-AC76-EC40952C59F1}", "Verbroken relatie", "Datum relatie verbroken", DATE, False, ""),
    # 4. Decimal zonder Lengte (issue)
    (G4, "{3BD5A344-BF08-4538-A5C4-5D2398044149}", "Bestand", "grootte", REAL("MB"), False, "meetwaarde in MB: Real vraagt geen precisie"),
    (G4, "{3A1FC714-21E8-4595-A47E-7DA39712E338}", "Binnenlocatie", "klokurenOnderwijs", REAL("uur"), False, "was double vóór 4 nov; MIM-tegenhanger is Real"),
    (G4, "{9C245010-A095-4788-99CF-ECD52F21B21D}", "Binnenlocatie", "klokurenVerenigingen", REAL("uur"), False, "idem"),
    (G4, "{87F52FED-D057-4eb9-B199-29E1FB60F219}", "Heffing", "aantalOpgegeven", Doel("Decimal", "12,2"), True,
     "maatstaf, bijv. bouwkosten: eenheid wisselt, dus zonder Eenheid; alleen in de .qea met de Leges-proposal"),
    (G4, "{88DEBCCE-0E9E-4bb8-AFED-6364E210D047}", "Heffing", "aantalVastgesteld", Doel("Decimal", "12,2"), True, "idem"),
    (G4, "{B54EA3B4-D019-460b-8972-EC1C86276D83}", "Inburgeringstermijn", "BoeteBedrag", BEDRAG, False, "was double; een geldbedrag"),
    (G4, "{CCB4C7D6-6ABF-4634-BF8C-CBAE6D353D28}", "Inkooporderregel", "BTWPercentage", PERC, False, ""),
    (G4, "{01AC324E-1B0A-4CD3-849B-D360801CDA59}", "Inkooporderregel", "aantal", Doel("Decimal", "10,2"), True, "bestelde hoeveelheid"),
    (G4, "{23cd7435-cea2-4b5a-82e5-72a023df5743}", "Kunstwerk", "orientatie", Doel("enum_Oriëntatie"), False,
     "IMBOR/CROW: enumeratie (Boven, In, Links, Onder, Op, Rechts); typetekst was de afgekapte 'ntatie'"),
    (G4, "{919E7CB6-9488-4f7b-B4B9-6115E836BF9D}", "Loonkostensubsidie", "PercentageLoonwaardeWML", PERC, False, "was double; percentages exact, zoals BTWPercentage"),
    (G4, "{83CC1F0E-1C0A-43c3-94CB-29B05B58C8D7}", "Normwaarde", "kwantitatieveWaardeOmvang", REAL(), True,
     "generieke normwaarde (Omgevingswet), eenheid en precisie per norm; of Decimal met Lengte"),
    (G4, "{36FDA38D-FF4D-4296-8015-2C2C16CAB942}", "Samenwerkomgeving", "grootte", REAL("MB"), False, "meetwaarde in MB"),
    (G4, "{43F42B1B-DBA9-4e92-9473-EAA4A6177B9C}", "Sportvereniging", "aantalNormTeams", REAL(), False, "was double (rekengetal, niet geteld)"),
    (G4, "{5506FB89-8DC8-42d9-8075-69C3B2F71C75}", "Strooidag", "maximumtemperatuur", REAL("°C"), False, "was double; meetwaarde"),
    (G4, "{83D74E70-5123-4578-9DDC-DBACEA602912}", "Strooidag", "minimumtemperatuur", REAL("°C"), False, "idem"),
    (G4, "{9B84A226-2C1E-4C03-9188-9567148C5C1C}", "Verdeelkenmerk", "waarde", Doel("Decimal", "12,4"), True, "verdeelsleutel"),
    (G4, "{9a2e7092-00e8-4f2b-a7c9-30ab6e632a97}", "Verhardingsobject", "plaatsorientatie", Doel("enum_Plaatsoriëntatie"), False,
     "IMBOR/CROW: enumeratie (L, LL, LM, LR, M, O, R, RL, RM, RR); typetekst was de afgekapte 'ntatie'"),
    (G4, "{EEA3A442-EA8B-447C-9154-D02F9CB6C538}", "Zwembad", "breedte", REAL("m"), False, "meetwaarde"),
    (G4, "{558A8999-BC76-43F8-BB78-DE0A3EFA88B4}", "Zwembad", "diepteMaximaal", REAL("m"), False, "meetwaarde"),
    (G4, "{16198EEF-698D-49D1-868F-838515D8242B}", "Zwembad", "diepteMinimaal", REAL("m"), False, "meetwaarde"),
    (G4, "{7AD748BB-D1BB-48B2-AC3A-F550F813CB14}", "Zwembad", "lengte", REAL("m"), False, "meetwaarde"),
    # 5. Attribuut id (issue): verwijderen (cookbook, 'Veel gemaakte fouten' 1)
    (G5, "{ACF103BB-0C28-44ff-B7CF-C4F738D3CA27}", "Attribuutsoort", "id", WEG, False, ""),
    (G5, "{D96573A1-0FB1-4cb0-B9EB-67136F4D9CE7}", "Datatype", "id", WEG, False, ""),
    (G5, "{6B3544C9-70EE-46fe-B559-C5BAE8D87275}", "Gegeven", "id", WEG, False, ""),
    (G5, "{6B65B7E4-A323-463b-995B-C0DE6F26C086}", "Generalisatie", "id", WEG, False, ""),
    (G5, "{3C2D5CD8-59AC-409a-AB6B-7D4246117009}", "Objecttype", "id", WEG, False, ""),
    (G5, "{1C6CDF87-9C52-4d40-8AD6-5ECF98D165C4}", "Relatiesoort", "id", WEG, False, ""),
    # 6. Aanvullend gevonden (niet in het issue): kopieerfouten in de Inkomen-modellen
    (G6, "{4F7F4960-98BA-41ED-A094-4F9C0B249519}", "Aanvraag", "AanvraagId", CS, True, "was Date; GUID alleen als de bron GUID's uitgeeft; cookbook: technische sleutel?"),
    (G6, "{8139CED9-8475-4D5D-90D5-392418342C27}", "Aanvraag", "Code ontvangende gemeente", Doel("CharacterString", "4"), False,
     "was Date; gemeentecode is vier cijfers"),
    (G6, "{B4B37A65-8AF0-409A-BAB4-C58698B111C0}", "Leveringscomponent", "Omschrijving afwijking", CS, False, "was Decimal 10,2 EUR"),
    (G6, "{D4516C2A-D984-4411-9785-01AAA35B996B}", "Leveringscomponent", "Percentage", PERC, False, "was Decimal 10,2 EUR"),
    (G6, "{B977AFEF-3909-44F0-9320-AC487E105D9B}", "Leveringscomponent", "Soort", CS, False, "was Decimal 10,2 EUR"),
    (G6, "{5B1AB332-2005-4751-94A8-504AB0EC9E31}", "Recht", "Beschrijving", CS, False, "was Date"),
    (G6, "{7BBCA0C8-6BC1-49DD-9F30-4350BABCC734}", "Recht", "RechtId", CS, True, "idem"),
    (G6, "{257A5689-12A0-486C-B694-DD94E617CD7F}", "Voorliggende voorziening", "Voorliggende voorziening Id", CS, True,
     "had de typetekst CdTypeVerstrekkingsvorm van het buurattribuut Type; idem"),
    (G6, "{A93BBA01-5178-42EB-A7DE-5918CC0087C8}", "Voorwaarde", "Conclusie", CS, True,
     "had de typetekst Brontype; of Boolean als het 'voorwaarde voldaan' betekent"),
    (G6, "{19C317C6-C17C-49F9-87B3-A48BF1527AEB}", "Afwijkende maatregel", "Code reden afwijking maatregel", CS, True,
     "was Decimal 10,2 EUR; er is geen enumeratie voor redenen van afwijking"),
    (G6, "{1F204CAF-6922-4772-822A-542BE5A1093D}", "Afwijkende maatregel", "Motivatie afwijking maatregel", CS, False, "was Decimal 10,2 EUR"),
    (G6, "{FD08099F-0DE4-4DC0-B391-23D574C015BF}", "Afwijkende maatregel", "Percentage", PERC, False, "was Decimal 10,2 EUR"),
    (G6, "{F25A9164-4A0B-44B5-B053-F3087FDD8843}", "Boete", "Boetevorm", CS, False, "was Decimal 10,2 EUR"),
    (G6, "{63A50914-77B2-4CB4-B31B-62934C4FBEAF}", "Boete", "Reden boete", CS, False, "was Decimal 10,2 EUR"),
    (G6, "{B8A7BED9-6A36-4ACA-8AF5-8CBD38598723}", "Boete", "Voorwaarde boete", CS, False, "was Decimal 10,2 EUR"),
    (G6, "{FADFC7E4-72C9-471B-B343-B60C3C21D4E6}", "Maatregel", "identificatie", CS, False, "was Date; CharacterString zoals 30 van de 36 identificaties (5× NEN3610ID)"),
    (G6, "{78D02067-FFF4-4A54-BEDA-A2A4DE82E8DA}", "Maatregel op uitkering", "Motivatie vermindering maatregel", CS, False,
     "had de typetekst CodeRedenMaatregel"),
    (G6, "{52F6DBB7-0B3D-464B-B274-9C4761D74A11}", "Maatregel op uitkering", "Percentage maatregel", PERC, False,
     "had de typetekst CodeRedenMaatregel"),
    (G6, "{BA504DC3-092E-47FE-8E36-60446B80C636}", "Normafwijking", "identificatie", CS, False, "was Date"),
    (G6, "{CA5347C3-0AEF-418E-AB7A-8C8D1D050A2E}", "Normafwijking", "Motivatie verwijtbaarheid", CS, False, "was Date"),
    (G6, "{F210833D-AA4A-495D-856B-040867ABB11B}", "Afschrijving", "Reden afschrijving", CS, False, "was Date"),
    (G6, "{46D56291-47F4-4F1C-9B6F-5A6DBE4176EC}", "Kwijtschelding", "Reden", Doel("RedenKwijtscheldingVordering"), True,
     "was Decimal 10,2 EUR; de enumeratie RedenKwijtscheldingVordering (Reden aanvraag › Datatypes) past precies"),
    (G6, "{07670AC3-69EE-4F56-8455-3F6ED7F8F3D8}", "Terugvorderingsverzoek", "Priotype", CS, True, "was Date; geen enumeratie voor prioriteit"),
    (G6, "{B202DD63-8B35-4BE4-BA18-9B08A056A10D}", "Vorderingscomponent", "Priotype", CS, True, "was Date"),
    (G6, "{A7CB0091-812D-4157-83A9-E9559EF0A1F4}", "Vordering", "Priotype", CS, True, "had de typetekst CategorieAnderInkomen"),
    (G6, "{1EE73210-EC40-4525-87DA-8D63B4D47C2E}", "Vordering", "Stuitingsvoortgangsindicator", CS, True,
     "had de typetekst CategorieAnderInkomen; betekenis onbekend (code of ja/nee)"),
    (G6, "{2CE7AEAD-2E23-4CB3-B9DC-CA5DF82389AF}", "Vermindering terugvordering", "Motivatie vermindering", CS, False, "was Decimal 10,2 EUR"),
    (G6, "{6ADAF3E4-687F-4F42-9AE6-667F2CD531E8}", "Vermindering terugvordering", "Verminderingtype", CS, False, "was Decimal 10,2 EUR"),
    (G6, "{B6B5972D-4FFE-4FF3-AA9A-64914A129261}", "Gestopt betaald werk", "Bedrijfsadres", CS, True,
     "had de typetekst CdRedenAanvraagWwafgewezen; vrije tekst zoals 15 andere adressen, of Adresaanduiding"),
    (G6, "{65D1058E-5F31-4BC7-8732-01A855836E9F}", "Gestopt betaald werk", "Bedrijfstelefoonnummer", TELEFOON, False, "idem"),
    (G6, "{FC0D93B5-40C4-4C80-82C0-6E227F26D766}", "Gestopt betaald werk", "Naam bedrijf", CS, False, "idem"),
    (G6, "{88888ED7-3088-4655-9B5C-B71B4A9D153A}", "Gestopt betaald werk", "Specificatie reden einde werk", CS, False,
     "idem; de reden zelf staat in Reden einde werk"),
    (G6, "{3FE51012-7B01-4E58-BCE5-16B850D6ED90}", "Gestopte bijstanduitkering", "Specificatie reden einde bijstand", CS, False,
     "had de typetekst CdRedenAanvraagEindeBijstand van Reden einde bijstandsuitkering"),
    (G6, "{D861410E-399D-4B4C-B69C-4A9D4FBC7C5A}", "Gestopte bijstanduitkering", "Specificatie wijziging situatie", CS, False, "idem"),
    (G6, "{C67DB452-59F7-4F15-8E64-D8C2D47FE209}", "Gestopte detentie", "Duur detentie", CS, True,
     "was StdIndJN; eenheid van de duur onbekend, anders Integer (maanden)"),
    (G6, "{21DE729C-AA9B-4F3C-BB2F-0161E7478750}", "Gestopte detentie", "Soort uitkering voor detentie", CS, True,
     "was StdIndJN; mogelijk de enumeratie CdRedenAanvraagEindeUitkering (WW, Wga, Wao/Wia, Ziektewet, Andere uitkering)"),
    (G6, "{887B197D-04A0-46B3-BBE0-84DFD45EA989}", "Gestopte detentie", "Specificatie uitkering voor detentie", CS, False, "was StdIndJN"),
    (G6, "{D510FAAE-A87F-4545-AC2E-0C548A41A6C1}", "Gestopte of verlaagde alimentatie", "Opgave financiële ondersteuning", JN, True,
     "was Date; hetzelfde attribuut bij Verbroken relatie is StdIndJN"),
    (G6, "{4EB2ADCC-3316-4BEE-8A34-771547D127EE}", "Gestopte of verlaagde alimentatie", "Reden einde of verlaagde alimentatie", CS, False, "was Date"),
    (G6, "{C52E2A4C-38CA-4397-8773-1F138E8BF726}", "Gestopte studiefinanciering", "Specificatie studiefinanciering", CS, False, "was Date"),
    (G6, "{AAA1C238-D34F-4008-88B8-8F277D17CA50}", "Gestopte uitkering", "Specificatie andere uitkering", CS, False, "was Date"),
    (G6, "{DA3A35CB-8AEE-4AC6-A708-DE2A840813DF}", "Gestopte uitkering", "Specificatie reden einde uitkering", CS, False, "was Date"),
    (G6, "{71640F4E-1E17-46EC-84F7-B41633F30EA0}", "Reden afwijkende startdatum", "Reden Niet Eerder Aanvragen", CS, True,
     "was StdIndJN; het ja/nee-feit staat al in Reden afwijking aanwezig"),
]

GROEPEN = {
    G1: ("1. Vrijwel zeker fout (uit het issue)",
         "Zoals in het issue voorgesteld. De datums die bij de MIM-omzetting Decimal 10,2 EUR werden (was Geldbedrag/bedrag) "
         "verliezen ook hun tags Lengte en Eenheid en de EA-velden Precision en Scale. Bedragen worden het GGM-datatype "
         "Bedrag (variant mim: Decimal 10,2 EUR). KvK-nummer krijgt lengte 8; het palet heeft geen KvK-type."),
    G2: ("2. Waarschijnlijk fout (uit het issue)",
         "Administratieve datums (boeking, start, einde, vaststelling) zijn altijd volledig: Date. Geboorte- en "
         "overlijdensdatum van NatuurlijkPersoon (RSGB) kunnen deels onbekend zijn: OnvolledigeDatum, het GGM-datatype dat "
         "Model Kern RSGB en RGBZ al 16 keer gebruiken. Bedragen worden Bedrag (variant mim: Decimal 10,2 EUR)."),
    G3: ("3. Mogelijk bewust (uit het issue)",
         "Vijf attributen zijn naar hun naam een datum en hebben geen zinnige ja/nee-lezing: Date. Zeven zijn te lezen als "
         "ja/nee-vraag uit het aanvraagformulier; die blijven ongewijzigd."),
    G4: ("4. Decimal zonder Lengte (uit het issue)",
         "Zeven hiervan waren vóór 4 nov 'double' en werden toen Decimal; het MIM heeft daarvoor Real (drijvende komma, "
         "zonder precisie). Meetwaarden (uren, temperaturen, meters, MB, normteams) worden Real met hun Eenheid. Exacte "
         "waarden houden Decimal met Lengte 'cijfers,decimalen' (percentages, aantallen en maatstaven); het bedrag wordt "
         "Bedrag. Twee attributen zijn volgens IMBOR (CROW) geen getal "
         "maar een enumeratie: de typetekst 'ntatie' was een afgekapte enum_Oriëntatie of enum_Plaatsoriëntatie. Beide "
         "enumeraties staan al, onverwezen, in Model Basis IMBOR › Enumeratiesoort."),
    G5: ("5. Attribuut id (uit het issue)",
         "Verwijderen. Cookbook, Uitbreiden, 'Veel gemaakte fouten' 1: technische sleutels passen niet in een conceptueel "
         "model. Het element wordt al geïdentificeerd door ea_guid; de generatoren maken de technische sleutel zelf. Met het "
         "attribuut gaan ook zijn tags en stereotype-rij weg."),
    G6: ("6. Aanvullend gevonden: kopieerfouten (niet in het issue)",
         "Zelfde oorzaak, maar de naam noemt geen datum of bedrag, dus de naamcontrole uit het issue ziet ze niet: een "
         "attribuut kreeg het type van zijn buurman (Date, Decimal 10,2 EUR, StdIndJN of een enumeratie zonder classifier). "
         "Tekstattributen worden CharacterString, percentages Decimal 5,2 %, het telefoonnummer Telefoonnummer (variant "
         "mim: CharacterString 10 met patroon). Identificaties blijven CharacterString: het palet heeft GUID en NEN3610ID, "
         "maar niets wijst erop dat de bron die uitgeeft. OrganisatorischeEenheidHR.naam (Integer) staat hier niet in: de "
         "HR-proposal corrigeert die al."),
    G7: ("7. Terug op het GGM-datatype (alleen variant ggm)",
         "Zonder deze stap zou het model twee conventies naast elkaar hebben. Dit zijn de attributen die de MIM-omzetting van "
         "4 nov 2026 van Bedrag/Geldbedrag, GUID, Email, IBAN en Telefoonnummer naar Decimal of CharacterString met tags "
         "bracht. Alleen typetekst en classifier veranderen; Lengte, Eenheid en Formeel patroon blijven op het attribuut, "
         "zodat SHACL (sh:pattern, mim:lengte) en DDL hetzelfde blijven. Dag, Jaar en Maand blijven MIM Day, Year en Month."),
}


def new_guid() -> str:
    return "{" + str(uuid.uuid4()).upper() + "}"


def as_int(v) -> int:
    try:
        return int(str(v).strip()) if v is not None and str(v).strip() else 0
    except ValueError:
        return 0


class Fix:
    def __init__(self, conn: sqlite3.Connection, variant: str = "ggm"):
        self.variant = variant
        self.c = conn
        self.c.row_factory = sqlite3.Row
        self.now = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
        self.rijen = 0
        self.uitkomst = []  # (wijziging, status, nu-tekst, details)
        self.pakket = {}    # ea_guid -> pakketnaam (ook na verwijderen)
        self.classifier = {}
        for naam in MIM:
            r = self.c.execute("SELECT o.Object_ID FROM t_object o JOIN t_package p ON p.Package_ID=o.Package_ID "
                               "WHERE p.Name=? AND o.Name=?", (MIM11_PKG, naam)).fetchall()
            if len(r) != 1:
                raise SystemExit(f"MIM-datatype {naam} niet eenduidig gevonden ({len(r)})")
            self.classifier[naam] = r[0][0]
        for naam in GGM:
            r = self.c.execute("SELECT o.Object_ID FROM t_object o JOIN t_package p ON p.Package_ID=o.Package_ID "
                               "WHERE p.Name=? AND o.Name=?", (GGM_PKG, naam)).fetchall()
            if len(r) != 1:
                raise SystemExit(f"GGM-datatype {naam} niet eenduidig gevonden ({len(r)})")
            self.classifier[naam] = r[0][0]
        for naam in ("StdIndJN", "enum_Oriëntatie", "enum_Plaatsoriëntatie", "RedenKwijtscheldingVordering"):
            r = self.c.execute("SELECT Object_ID FROM t_object WHERE Name=? AND Object_Type='Enumeration'", (naam,)).fetchall()
            if len(r) != 1:
                raise SystemExit(f"enumeratie {naam} niet eenduidig gevonden ({len(r)})")
            self.classifier[naam] = r[0][0]
        self.cls_naam = {v: k for k, v in self.classifier.items()}

    def vertaal(self, doel: Doel) -> Doel:
        """Variant mim: de keuze van 4 nov 2026 (MIM-primitief met tags) in plaats van het GGM-datatype."""
        if self.variant == "mim" and doel.type in ("Bedrag", "Telefoonnummer"):
            return Doel(BASIS[doel.type], doel.lengte, doel.eenheid, doel.patroon)
        return doel

    def run(self, sql: str, *params) -> int:
        n = self.c.execute(sql, params).rowcount
        self.rijen += max(n, 0)
        return n

    def attribuut(self, guid: str):
        return self.c.execute(
            "SELECT a.*, o.Name AS owner, p.Name AS pkg FROM t_attribute a JOIN t_object o ON o.Object_ID=a.Object_ID "
            "JOIN t_package p ON p.Package_ID=o.Package_ID WHERE upper(a.ea_guid)=upper(?)", (guid,)).fetchone()

    def tags(self, aid: int) -> dict:
        return {r["Property"]: (r["PropertyID"], r["VALUE"]) for r in self.c.execute(
            "SELECT PropertyID, Property, VALUE FROM t_attributetag WHERE ElementID=? AND Property IN (?,?,?)", (aid, *TAGS))}

    def nu(self, a, t: dict) -> str:
        s = a["Type"] or "(leeg)"
        lengte = (t.get("Lengte") or (None, None))[1]
        eenheid = (t.get("Eenheid") or (None, None))[1]
        if lengte:
            s += f" ({lengte})"
        if eenheid:
            s += f" {eenheid}"
        return s

    def verwerk(self, w) -> None:
        groep, guid, klasse, naam, doel, twijfel, toelichting = w
        a = self.attribuut(guid)
        if not a:
            # een te verwijderen attribuut dat al weg is, is in orde (herhaalrun)
            self.uitkomst.append((w, "al goed" if doel.type is None else "niet gevonden", "", []))
            return
        if (a["owner"], a["Name"]) != (klasse, naam):
            raise SystemExit(f"{guid}: verwacht {klasse}.{naam}, gevonden {a['owner']}.{a['Name']}")
        self.pakket[guid] = a["pkg"]
        t = self.tags(a["ID"])
        nu = self.nu(a, t)
        if doel.type == "=":
            self.uitkomst.append((w, "ongewijzigd", nu, []))
            return
        if doel.type is None:
            n = self.run("DELETE FROM t_attributetag WHERE ElementID=?", a["ID"])
            n += self.run("DELETE FROM t_xref WHERE upper(Client)=upper(?)", a["ea_guid"])
            n += self.run("DELETE FROM t_attributeconstraints WHERE Object_ID=? AND AttName=?", a["Object_ID"], a["Name"])
            self.run("DELETE FROM t_attribute WHERE ID=?", a["ID"])
            self.run("UPDATE t_object SET ModifiedDate=? WHERE Object_ID=?", self.now, a["Object_ID"])
            self.uitkomst.append((w, "gewijzigd", nu, [f"attribuut verwijderd met {n} tag-/xref-rijen"]))
            return
        doel = self.vertaal(doel)
        w = w[:4] + (doel,) + w[5:]
        d = []
        cid = self.classifier[doel.type]
        sets, vals = [], []
        if (a["Type"] or "") != doel.type:
            sets.append("Type=?"); vals.append(doel.type); d.append(f"Type {a['Type']} → {doel.type}")
        if as_int(a["Classifier"]) != cid:
            sets.append("Classifier=?"); vals.append(str(cid))
            d.append(f"Classifier {self.cls_naam.get(as_int(a['Classifier']), a['Classifier'])} → {doel.type}")
        length = precision = scale = 0
        basis = BASIS.get(doel.type, doel.type)
        if doel.lengte and basis == "CharacterString":
            length = int(doel.lengte)
        elif doel.lengte and basis == "Decimal":
            precision, scale = (int(x) for x in doel.lengte.split(","))
        for veld, waarde in (("Length", length), ("Precision", precision), ("Scale", scale)):
            if as_int(a[veld]) != waarde:
                sets.append(f"{veld}=?"); vals.append(waarde); d.append(f"{veld} {a[veld]} → {waarde}")
        if sets:
            self.run(f"UPDATE t_attribute SET {', '.join(sets)} WHERE ID=?", *vals, a["ID"])
        for prop, gewenst in (("Lengte", doel.lengte), ("Eenheid", doel.eenheid), ("Formeel patroon", doel.patroon)):
            rij = t.get(prop)
            huidig = rij[1] if rij else None
            if (huidig or None) == gewenst:
                continue
            if rij:
                self.run("UPDATE t_attributetag SET VALUE=? WHERE PropertyID=?", gewenst, rij[0])
            else:
                self.run("INSERT INTO t_attributetag (ElementID, Property, VALUE, NOTES, ea_guid) VALUES (?,?,?,?,?)",
                         a["ID"], prop, gewenst, "", new_guid())
            d.append(f"tag {prop} {huidig or '∅'} → {gewenst or '∅'}")
        if d:
            self.run("UPDATE t_object SET ModifiedDate=? WHERE Object_ID=?", self.now, a["Object_ID"])
        self.uitkomst.append((w, "gewijzigd" if d else "al goed", nu, d))

    def alles(self) -> None:
        guids = [w[1].upper() for w in WIJZIGINGEN]
        dubbel = {g for g in guids if guids.count(g) > 1}
        if dubbel:
            raise SystemExit(f"dubbele GUID's in de lijst: {dubbel}")
        for w in WIJZIGINGEN:
            self.verwerk(w)
        if self.variant == "ggm":
            self.gelijktrekken()

    def gelijktrekken(self) -> None:
        """Groep 7: attributen die op 4 nov 2026 van een GGM-datatype naar een MIM-primitief met tags gingen,
        terug op het GGM-datatype. Herkend aan de tags die fix_datatypes_mim.py toen zette; de tags blijven."""
        regels = [("Bedrag", "Decimal", "Eenheid", "EUR")] + [
            (naam, "CharacterString", "Formeel patroon", PATROON[naam]) for naam in ("GUID", "Email", "IBAN", "Telefoonnummer")]
        for doeltype, van, prop, waarde in regels:
            rows = self.c.execute(
                "SELECT a.ID, a.ea_guid, a.Name, a.Object_ID, o.Name AS owner, p.Name AS pkg FROM t_attribute a "
                "JOIN t_object o ON o.Object_ID=a.Object_ID JOIN t_package p ON p.Package_ID=o.Package_ID "
                "JOIN t_attributetag t ON t.ElementID=a.ID AND t.Property=? AND t.VALUE=? "
                "WHERE a.Type=? AND o.Object_Type<>'Enumeration' ORDER BY p.Name, o.Name, a.Name",
                (prop, waarde, van)).fetchall()
            for r in rows:
                self.run("UPDATE t_attribute SET Type=?, Classifier=? WHERE ID=?", doeltype,
                         str(self.classifier[doeltype]), r["ID"])
                self.run("UPDATE t_object SET ModifiedDate=? WHERE Object_ID=?", self.now, r["Object_ID"])
                self.pakket[r["ea_guid"]] = r["pkg"]
                toel = f"{prop} {waarde if prop == 'Eenheid' else 'van ' + doeltype} blijft"
                w = (G7, r["ea_guid"], r["owner"], r["Name"], Doel(doeltype), False, toel)
                self.uitkomst.append((w, "gewijzigd", van, [f"Type {van} → {doeltype}"]))

    def rapport(self, pad: str | None, modus: str, qea: str) -> None:
        if modus == "dry-run":  # in een dry-run is er nog niets gewijzigd
            self.uitkomst = [(w, "te wijzigen" if s == "gewijzigd" else s, nu, d) for w, s, nu, d in self.uitkomst]
        tel = {}
        for _, status, _, _ in self.uitkomst:
            tel[status] = tel.get(status, 0) + 1
        out = [f"# Issue 59: verdachte datatypes ({modus}, variant {self.variant})", "",
               f"*{self.now}, script `tools/fixes/fix_issue_59.py` op `{os.path.basename(qea)}`. "
               f"Issue: https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/issues/59*", "",
               f"{len(self.uitkomst)} attributen ({len(WIJZIGINGEN)} uit het issue en de analyse, "
               f"{len(self.uitkomst) - len(WIJZIGINGEN)} in groep 7): " + ", ".join(f"{n} {s}" for s, n in sorted(tel.items())) +
               f"; {self.rijen} rijen in de .qea. Twijfelgevallen (⚑) zijn een keuze van de beheerder; het script "
               "volgt het voorstel in de kolom 'Wordt'.", ""]
        for g, (titel, uitleg) in GROEPEN.items():
            rijen = [u for u in self.uitkomst if u[0][0] == g]
            out += [f"## {titel} ({len(rijen)})", "", uitleg, "",
                    "| Klasse | Attribuut | Pakket | Nu | Wordt | Status | Toelichting |",
                    "| :--- | :--- | :--- | :--- | :--- | :--- | :--- |"]
            for w, status, nu, _ in rijen:
                _, guid, klasse, naam, doel, twijfel, toel = w
                pkg = self.pakket.get(guid, "")
                out.append(f"| {klasse} | {naam} | {pkg} | {nu} | {'⚑ ' if twijfel else ''}{doel.tekst()} | {status} | {toel} |")
            out.append("")
        tekst = "\n".join(out)
        if pad:
            with open(pad, "w", encoding="utf-8") as fh:
                fh.write(tekst)
            print(f"rapport geschreven: {pad}")
        for w, status, _, d in self.uitkomst:
            if d:
                print(f"  {w[2]}.{w[3]}: " + "; ".join(d))
        print(", ".join(f"{n} {s}" for s, n in sorted(tel.items())) + f"; {self.rijen} rijen")


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("qea", help="pad naar de .qea (SQLite) van Enterprise Architect")
    ap.add_argument("--apply", action="store_true", help="wijzigingen vastleggen (zonder: dry-run op een kopie)")
    ap.add_argument("--rapport", help="markdown-rapport met de stand per attribuut")
    ap.add_argument("--variant", choices=("ggm", "mim"), default="ggm",
                    help="ggm: GGM-datatypen Bedrag/Telefoonnummer en groep 7; mim: keuze van 4 nov 2026")
    ap.add_argument("--ontbrekend-overslaan", action="store_true", help="ontbrekende GUID's overslaan bij --apply")
    args = ap.parse_args()

    doel = args.qea
    if not args.apply:
        tmp = tempfile.NamedTemporaryFile(prefix="fix_issue_59-", suffix=".qea", delete=False)
        tmp.close()
        shutil.copyfile(args.qea, tmp.name)
        doel = tmp.name
    conn = sqlite3.connect(doel, isolation_level=None)
    conn.execute("BEGIN")
    try:
        f = Fix(conn, args.variant)
        f.alles()
        missend = [u for u in f.uitkomst if u[1] == "niet gevonden"]
        for u in missend:
            print(f"NIET GEVONDEN: {u[0][2]}.{u[0][3]} {u[0][1]}")
        if args.apply and missend and not args.ontbrekend_overslaan:
            raise SystemExit("ontbrekende GUID's: niets vastgelegd (gebruik de .qea met de Leges-proposal, "
                             "of --ontbrekend-overslaan)")
        f.rapport(args.rapport, "doorgevoerd" if args.apply else "dry-run", args.qea)
    except BaseException:
        conn.execute("ROLLBACK")
        conn.close()
        if not args.apply:
            os.unlink(doel)
        raise
    conn.execute("COMMIT")
    ok = conn.execute("PRAGMA integrity_check").fetchone()[0]
    conn.close()
    if args.apply:
        print(f"TOEGEPAST en vastgelegd in {args.qea}; integrity_check: {ok}")
    else:
        os.unlink(doel)
        print(f"DRY-RUN op een tijdelijke kopie (integrity_check: {ok}); de .qea is niet gewijzigd. "
              "Gebruik --apply om door te voeren.")
    return 0 if ok == "ok" else 1


if __name__ == "__main__":
    sys.exit(main())
