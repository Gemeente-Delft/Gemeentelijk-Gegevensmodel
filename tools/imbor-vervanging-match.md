# IMBOR in het GGM vervangen door IMBOR 2025: match en gesnoeid beheerobjectenmodel

Notitie, 2 en 3 december 2026. De overname is op **3 december 2026 doorgevoerd** in
`v3.0.0/Gemeentelijk Gegevensmodel.qea` met [fix_imbor_2025.py](fixes/fix_imbor_2025.py) (zie Doorgevoerd). Daarvoor
is een nieuw IMBOR-bestand opgebouwd en een match gemaakt tussen het bestaande IMBOR in het GGM en IMBOR 2025.

## Besluiten (Arjen, 2 december 2026)

1. `Beheerobject` blijft de basis van alles wat je kunt beheren. Alle beheerbare IMBOR 2025-objecttypen zijn
   beheerobject; technisch één generalisatie `Geo-object` → `Beheerobject`.
2. Alleen beheerobjecten gaan mee: alles onder `Geo-object`, plus de dragers `Object`, `FysiekObject`,
   `ReëelObject` en `RuimtelijkGebied`. Functies, materialen, rollen, actoren, informatieobjecten en
   geometrische representaties niet.
3. Gesnoeid: een objecttype zonder eigen attributen wordt soortwaarde van zijn drager.
4. Subtypes mogen de `soort`-attributen van hun voorouders erven.
5. De negen GGM-klassen zonder tegenhanger blijven: `Brug`, `FunctioneelGebied`, `Leidingelement`, `Meubilair`,
   `Terreindeel`, `Tunnelobject`, `Verhardingsobject`, `Verlichtingsobject`, `Waterobject`.
6. Matchen gaat eerst op GUID; klopt die niet, dan op naam en omschrijving.
7. De zeven dubbele attributen verdwijnen uit `Beheerobject`.
8. Attributen en enumeraties zonder IMBOR 2025-tegenhanger verdwijnen in de nieuwe versie, behalve op klassen
   die zelf blijven: de attributen van `Beheerobject` (op de zeven dubbele na) en van de negen klassen uit
   punt 5 blijven, met de enumeraties die zij gebruiken. De documentatie
   geeft waar mogelijk aan hoe ze gemigreerd worden. Voorwaarde: ze moeten echt van de vorige IMBOR-versie
   afstammen.

9. De acht IMBOR 2025-klassen die in het GGM subtype zijn van `Meubilair` of `FunctioneelGebied` blijven dat,
   en `Brug` blijft subtype van `Overbruggingsobject` (`Overbrugging`). Attributen mogen daarbij niet dubbel
   worden geërfd.

10. De acht blijvende klassen die nu direct onder `Beheerobject` hangen (`Meubilair`, `FunctioneelGebied`,
    `Leidingelement`, `Terreindeel`, `Tunnelobject`, `Verhardingsobject`, `Verlichtingsobject`, `Waterobject`)
    komen onder het IMBOR 2025-objecttype `Geo-object`. Zo houden ze `geometrie`, `status`, `identificatie` en
    `aanlegjaar` en blijven ze beheerobject.

11. `Meubilair.diameter` blijft staan; `Bank` en `Speeltoestel` erven het dubbel (aanvaarde uitzondering).
12. De 108 vervallende attributen waarvan de herkomst niet in IMBOR 2022 of 2025 is gevonden, blijven als
    GGM-attribuut op de IMBOR 2025-klasse staan, met de 6 enumeraties die alleen zij gebruiken.
13. Alleen de directe generalisaties gaan mee naar het GGM (615), niet de 2.656 afgeleide. De volledige
    samenstelling blijft leesbaar in de tag `Samengesteld uit`.
14. Naamgenoten elders in het GGM houden hun naam (18, zoals `Geo-object`, `Object`, `Gebouw`, `Kast`, `Put`).
    Het onderscheid zit in het pakket; in de Linked Data krijgt de tweede een IRI met volgnummer.
15. `Afvoerend oppervlak`, `Bordopschrift` en `Watergang-dimensionering` gaan niet mee.
16. De IMBOR 2025-objecttypen komen in het bestaande pakket `Model IMBOR`; `Zwembadgebouw` verhuist ernaartoe
    en het pakket `Model IMBOR 2025` vervalt. `Beheerobject` en de negen blijvende klassen blijven in
    hetzelfde pakket.
17. De 19 lege enumeraties krijgen één waarde `Organisatiespecifieke domeinwaarden`.
18. In het diagram `Hoofdobjecten IMBOR en Geo-object` komen de tussenlagen erbij (`Geo-object`, `Constructie`,
    `ReëelObject`, `Paalconstructie`, `Kunstwerk`), zodat elke klasse via zijn directe supertype met
    `Beheerobject` verbonden is.

19. `Beheerobject.zettingsgevoeligheid` blijft staan (besluit 3 december 2026). De 95 klassen waar IMBOR 2025 het
    attribuut ook plaatst, erven het dubbel; klassen zoals `Boom` zouden het anders verliezen. `postcode` is op
    dezelfde manier behandeld (`Nummeraanduiding` heeft het ook zelf); dat laatste is mijn invulling.

## Het nieuwe model

`IMBOR 2025 beheerobjecten - gesnoeid.qea` (18,7 MB), in de kDrive-map
`Projecten/Delft/Delft Gemeentelijk Gegevensmodel/Ontwikkeling/IMBOR GGM v3.0.0/`.

| | Aantal |
|---|---|
| Objecttypen | 554 |
| waarvan zonder eigen attribuut | 62 |
| Attributen | 1.624 |
| Enumeraties | 509 (95 nieuwe `…Soort`-enumeraties) |
| Enumeratiewaarden | 6.030 |
| Platgeslagen objecttypen (nu soortwaarde) | 1.129 |
| Generalisaties `mixin` / `mixin (afgeleid)` | 615 / 2.656 |
| Lege enumeraties | 19 |
| Objecttypen met 0 / 1 / 2 / 3 / 4 `soort`-attributen (eigen en geërfd) | 72 / 292 / 152 / 33 / 5 |

Opbouw: kopie van `IMBOR 2025 mixin-model.qea` → uitlijnen op het GGM en afbakenen (script 31) → snoeien
(script 20 met `--mixin --ggm`). De bron is ongewijzigd.

Controles (script 21 en eigen toetsen): `integrity_check` in orde; geen dubbele of misvormde GUID's; geen
weestags, losse connectoren of kapotte classifiers. Alle 49 gekoppelde GGM-klassen zijn objecttype met de
GGM-GUID, ook de negen zonder eigen attributen (`Aansluitput`, `Bemalingsgebied`, `Filterput`, `Keermuur`,
`Overstortconstructie`, `Putdeksel`, `Rioleringsgebied`, `Stuwgebied`, `Zwembadgebouw`).

Nog niet gedaan in dit bestand: omzetting naar het profiel VNGR SIM, MIM-datatypes, de 19 lege enumeraties,
naamgenoten elders in het GGM. `Beheerobject` en de negen blijvende klassen staan er niet in; dat zijn
GGM-klassen. Het bestand is niet in EA geopend.

## De match

Bestanden: [imbor-match-klassen-2026-12-02.csv](output/imbor-match-klassen-2026-12-02.csv),
[imbor-match-attributen-2026-12-02.csv](output/imbor-match-attributen-2026-12-02.csv),
[imbor-match-enumeraties-2026-12-02.csv](output/imbor-match-enumeraties-2026-12-02.csv).

### Klassen (59: Model IMBOR en Zwembadgebouw)

| Uitkomst | Aantal |
|---|---|
| GUID gelijk op de aanvulling van 5 november na | 48 |
| Op naam (`Zwembadgebouw`; omschrijving vrijwel gelijk) | 1 |
| Blijft GGM-klasse (`Beheerobject` en de negen) | 10 |

De mixin-bestanden hadden voor de 48 nog de korte GUID van vóór 5 november; in het nieuwe model staat de
huidige GGM-GUID. Twee namen wijzigen: `Overbruggingsobject` → `Overbrugging`, `SolitairePlant` →
`Solitaire plant`.

### Attributen (669)

| Uitkomst | Aantal |
|---|---|
| Tegenhanger in IMBOR 2025: GUID gelijk | 101 |
| Tegenhanger: naam gelijk | 27 |
| Tegenhanger: beoordeeld op naam en omschrijving | 25 |
| Blijft op `Beheerobject` | 36 |
| Blijft op een van de negen blijvende klassen | 160 |
| Blijft als GGM-attribuut, herkomst niet gevonden (besluit 12) | 108 |
| Vervalt | 212 |

- Van de 153 tegenhangers staan er 55 in IMBOR 2025 op een superklasse. Koppelen meerdere GGM-attributen aan
  hetzelfde IMBOR-attribuut, dan houdt één de GUID (het attribuut op de hoogste GGM-klasse); de andere 29 staan
  in de tag `GGM-duplicaten van dit attribuut`.
- De zeven van `Beheerobject` zijn bevestigd: `conversieID`, `geometrie`, `relatieveHoogteligging` en `status`
  op naam en omschrijving; `jaarVanAanleg` (`aanlegjaar`), `identificatieIMBOR` (`identificatie`) en
  `identificatieIMGeo` (`identificatie geovoorziening`) op omschrijving en strekking.
- De 25 beoordeelde koppelingen staan in `scripts/30_besluiten.json` in de IMBOR-map, bijvoorbeeld
  `objectnummer` → `ReëelObject.nummer`, `zwaarsteVoertuig` → `Overbrugging.referentie zwaarste voertuig`,
  `toegangBreedte` → `breedte toegang`.
- Bewust niet gekoppeld, wel als migratieaanwijzing opgenomen: `belastingklasseNieuw`/`Oud` (IMBOR 2025 kent
  `originele` en `herbeoordeelde belastingklasse`), `beleidsstatus` (waardenlijst geheel anders),
  `beoogdeOmlooptijd` en `aanslagniveau` (gesplitst), `type` en `typePlus` (nu het objecttype zelf, in het
  gesnoeide model de waarde van `soort <klasse>`).

Van de 320 attributen zonder tegenhanger op klassen die wel een tegenhanger hebben (212 vervallen, 108 blijven):

| | Aantal |
|---|---|
| Met migratieaanwijzing | 161 |
| Zonder | 159 |

Herkomst van die 320 (zie Herkomsttoets); de onderste groep blijft:

| Herkomst | Aantal |
|---|---|
| Naam komt voor in IMBOR 2025 | 119 |
| Naam komt voor in IMBOR 2022, niet in 2025 | 58 |
| Verwant label in IMBOR 2022 of 2025 (zwakker bewijs) | 35 |
| Niet gevonden in IMBOR 2022 of 2025 | 108 |

### Enumeraties (115)

| Uitkomst | Aantal |
|---|---|
| Tegenhanger in IMBOR 2025, binnen de afbakening | 45 |
| Tegenhanger buiten de afbakening (vervalt) | 6 |
| Blijft, gebruikt door `Beheerobject` | 11 |
| Blijft, gebruikt door een van de negen blijvende klassen | 18 |
| Blijft, gebruikt door een behouden GGM-attribuut | 6 |
| Vervalt | 29 |

Van de 51 tegenhangers: 15 op GUID, 9 op waardenlijst, 27 beoordeeld. In die 51 zijn 296 enumeratiewaarden op
naam gekoppeld; 39 GGM-waarden hebben geen tegenhanger. `enum_Vorm` en `enum_TypeVoegvulling` zijn in IMBOR
2025 opgesplitst per klasse en hebben daarom geen enkele opvolger.

## Herkomsttoets

Het GGM legt per attribuut geen herkomst vast (de tags `Herkomst` zijn leeg); het pakket zegt alleen
"overgenomen uit IMBOR", en de klassen zijn op 2 oktober 2018 aangemaakt. Getoetst is daarom of de naam
voorkomt als label in de linked data van IMBOR 2025 (13.028 labels) en van IMBOR 2022 (14.898 labels; release
2022.02 van 24 november 2022, opgehaald van github.com/Stichting-CROW/imbor en bewaard als
`IMBOR-2022 (LinkedData zipfile).zip` in de IMBOR-map).

- **Naam komt voor**: genormaliseerde naam gelijk aan een label (hoofdletters, spaties en leestekens tellen niet).
- **Verwant label**: dezelfde woorden in een andere volgorde (`groenobjectRand` ↔ "Rand groenobject",
  `typePlus` ↔ "plus-type"), of de naam zonder klassenaam vooraan, `type` vooraan of `Plus` achteraan. Dit is
  zwakker bewijs en per geval na te lopen.
- **Niet gevonden**: 108 attributen met 58 verschillende namen. De meest voorkomende: `jaarOnderhoudUitgevoerd`
  (14), `kwaliteitsniveauGewenst` en `kwaliteitsniveauActueel` (elk 8), `materiaal` (7), `jaarConserveren`,
  `belastingklasseOud` en `belastingklasseNieuw` (elk 4). Of ze uit IMBOR 2018 of 2020 komen is niet te
  toetsen: die versies staan niet openbaar (de GitHub-release 2020-08 heeft geen bestanden; de tag bevat
  alleen het metamodel en de RML-mappings, waaronder `REF_Type`, `REF_TypePlus` en `REF_TypePlus2`).

De kolom `herkomst` in de attributen-CSV geeft de uitkomst per attribuut. Voor de 36 attributen die op
`Beheerobject` blijven is de verdeling 21 / 6 / 9 (naam komt voor / verwant / niet gevonden); voor de 160 op de
negen blijvende klassen 109 / 13 / 38.

## Uitwerking van besluit 9 (niet dubbel overerven)

Het dubbele attribuut verdwijnt van de GGM-klasse, zoals bij `Beheerobject`.

- `Brug`: 5 van de 17 (`aantalOverspanningen`, `draagvermogen`, `maximaalToelaatbaarVoertuiggewicht`,
  `maximaleAsbelasting`, `maximaleOverspanning`); hij erft ze van `Overbrugging`.
- `Meubilair`: 9 van de 26 (`aanleghoogte` via `Constructie`; `breedte`, `gewicht`, `hoogte`, `lengte`,
  `oppervlakte`, `serienummer`, `transponder`, `transponderlocatie` via `Straatmeubilair`). `Meubilair` zelf
  heeft ze daarna niet meer.
- `FunctioneelGebied`: 2 van de 4 (`omtrek`, `oppervlakte`, via `Virtuele ruimte`). `FunctioneelGebied` zelf
  heeft ze daarna niet meer.

## Proefdraai van de overname (2 december 2026)

Script: [fix_imbor_2025.py](fixes/fix_imbor_2025.py). Gedraaid met `--proef` op een kopie; het echte
GGM-bestand is niet gewijzigd. De proefkopie staat in de IMBOR-map als
`GGM v3.0.0 - proefkopie met IMBOR 2025.qea` (81 MB) en is nog niet in EA geopend.

| | Vóór | Proefkopie |
|---|---|---|
| Klassen in het hele GGM | 1.006 | 1.511 |
| Enumeraties | 404 | 835 |
| Attributen en enumeratiewaarden | 8.900 | 15.506 |
| Generalisaties | 308 | 884 |
| Klassen in `Model IMBOR` | 58 | 564 (554 uit IMBOR 2025 en 10 GGM-eigen) |

Wat het script deed:

- **Objecttypen:** 505 nieuw; 49 bijgewerkt met behoud van Object_ID en GUID. `Model IMBOR 2025` is vervallen.
- **Attributen:** 1.500 nieuw; 124 bijgewerkt op hun bestaande GUID, waarvan 32 verhuisd naar de klasse waar
  IMBOR 2025 ze plaatst. Vervallen: 212 zonder tegenhanger, 29 die hetzelfde IMBOR 2025-attribuut waren als
  een ander GGM-attribuut, 16 volgens besluit 9, en 6 behouden attributen van `Overbrugging` die ook op
  `Kunstwerk` staan (in IMBOR 2025 is `Overbrugging` een subtype van `Kunstwerk`). Behouden op IMBOR
  2025-klassen: 102.
- **Enumeraties:** 464 nieuw; 45 bijgewerkt en hernoemd naar de IMBOR-naam, waarbij 48 GGM-attributen de nieuwe
  naam volgen. 33 vervallen; `enum_IMKLThema` en `enum_TypeBewerking` blijven, want behouden attributen
  gebruiken ze nog. 19 lege enumeraties hebben de plaatshouderwaarde.
- **Waarden:** 5.808 nieuw, 222 bijgewerkt, 32 GGM-waarden vervallen. 151 soortwaarden hebben een eigen GUID
  gekregen in plaats van de GUID uit `enum_Type`/`enum_TypePlus`, omdat die twee enumeraties blijven.
- **Generalisaties:** 600 nieuw, 16 behouden omdat IMBOR 2025 ze ook direct heeft, 24 vervallen, 8 omgehangen
  naar `Geo-object`, 9 behouden volgens besluit 9.
- **Diagram:** in `Hoofdobjecten IMBOR en Geo-object` staan 4 vakken erbij (`Geo-object`, `Constructie`,
  `ReëelObject`, `Paalconstructie`; `Kunstwerk` stond er al). Elk vak heeft een generalisatie naar een ander vak.
  De andere vijf diagrammen zijn ongewijzigd.

Controles: eindcontrole zonder afwijkingen (m1, m3, m4, m5, m7, wezen, dubbele GUID's, `integrity_check`);
een tweede run wijzigt 0 rijen. Pijplijn op de proefkopie, in een aparte database: `crunch_uml import`,
`transform`, export naar Turtle en naar de definitiepagina's slagen alle vier.

Keuzes die ik in het script heb gemaakt en die jij kunt herzien:

- Datatypes: `integer` → Integer, `boolean` → Boolean, `Varchar` → CharacterString (zonder Lengte, IMBOR geeft er
  geen), `N4` → Integer met Lengte 4, `DATUM` → Date, `xsd:anyURI` → URI, `geo:wktLiteral` → GM_Object,
  `xsd:duration` → CharacterString (1 attribuut).
- Tags: `Samengesteld uit` en `owl:equivalentClass` gaan mee; `IMBOR-niveau` en `IMBOR-rol` niet.
- Herkomst en Herkomst definitie zijn `IMBOR 2025 (CROW)`, Datum opname `2 december 2026`.

Bevindingen:

- `Beheerobject.zettingsgevoeligheid` wordt door 95 klassen dubbel geërfd: IMBOR 2025 heeft het attribuut ook op
  `Kunstwerk`, `Bouwwerk`, `Holle leiding`, `Put`, `Verharding` en `Gebouw`. Hetzelfde bij `postcode`
  (`Nummeraanduiding`). Beide blijven staan (besluit 19); de proefkopie is al zo.
- De vier dragers `Object`, `FysiekObject`, `ReëelObject` en `RuimtelijkGebied` zijn geen `Beheerobject`: ze
  staan boven of naast `Geo-object`.
- Naamgenoten geven geen IRI met volgnummer: de IRI bevat het pakketpad (`…/basis-imbor/imbor/kast` naast
  `…/erfgoed/archief/kast`). Volgnummers komen alleen voor bij 80 enumeratiewaarden die binnen één
  enumeratie op dezelfde IRI uitkomen (bijvoorbeeld "< 500" en "> 500").
- 9 behouden GGM-attributen hebben een datatype zonder classifier en 4 hebben geen definitie; dat was al zo.

## Doorgevoerd (3 december 2026)

Na akkoord van Arjen ("Direct toepassen") is het script met `--apply` gedraaid op
`v3.0.0/Gemeentelijk Gegevensmodel.qea`: 100.956 gewijzigde rijen, 0 afwijkingen in de eindcontrole,
`integrity_check` in orde. Het bestand was vooraf gelijk aan de kopie waarop de match en de proef zijn gedraaid;
de uitkomst is in alle tellingen gelijk aan de proefkopie. Een tweede run wijzigt 0 rijen. De zeven associaties
van de IMBOR-tak met de rest van het GGM en de twee van `Zwembadgebouw` staan er nog.

- Back-up: `v3.0.0/Gemeentelijk Gegevensmodel.qea.backup-2026-12-03-voor-imbor-2025`.
- De Datum opname van de nieuwe elementen is 3 december 2026.
- Het bestand groeide van 61 naar 81 MB. Niet gecommit; nog niet in EA geopend.

## Nog te doen

1. Het model openen in EA en het diagram `Hoofdobjecten IMBOR en Geo-object` nalopen: de vier nieuwe vakken staan
   in een rij onder de bestaande en de lijnen tekent EA zelf.
2. XMI-export uit EA, `task import`, docs, Linked Data en vertalingen.
3. Migratiedocumentatie voor de 212 vervallende attributen en 33 vervallende enumeraties.
4. Committen en pushen (de push van de `.qea` vraagt een ruimere `http.postBuffer`).

## Scripts

In de IMBOR-map onder `scripts/`: `30_match_ggm_op_guid_naam_omschrijving.py` met `30_besluiten.json`,
`31_lijn_uit_en_baken_af_tot_beheerobjecten.py`, `32_bouw_matchrapport.py`; daarna de bestaande scripts 20 en
21. Uitvoer van de match: `IMBOR beheerobjecten - match met GGM.json`.
