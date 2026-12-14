# IMBOR 2025-relaties en de vervallen attributen: analyse en reparatievoorstel

Notitie, 14 december 2026. Naar aanleiding van twee berichten van Michiel Verhoef over het uitzoekbestand
`tools/output/imbor-vervallen-attributen-uitzoeken-2026-12-08.xlsx`. Het model is niet gewijzigd.

## Wat Michiel vond

1. Tabblad Migratie: een deel van de "ontbrekende" GGM-attributen is geen attribuut maar een relatie naar een
   ander objecttype. Voorbeeld: `Bergingsbassin.pompLedigingsVoorziening` is in IMBOR 2025 de relatie
   *Bergingsbassin heeft deel Ledigingsvoorziening*.
2. Hetzelfde geldt voor een groot deel van tabblad Herkomst. Voorbeeld: *Bouwwerk heeft deel Fundering*; die
   relatie staat nog niet in EA.
3. Vier attributen zonder definitie: `Speeltoestel.toestelcode`, `Speeltoestel.toestelnaam` (volgens Michiel het
   attribuut `naam`; hij heeft de definitie aangevuld), `Speeltoestel.speeltoestelToestelonderdeel` en
   `Sportterrein.verlicht`. Volgens Michiel komen toestelcode, toestelonderdeel en verlicht niet voor in IMBOR
   2022 of 2025.

Zijn commits op `Voorbereidingen-Release-v3.0.0`: `09c51057` (8 december, drie diagrammen rechtgetrokken) en
`45fd2e98` (14 december, alleen de definitie van `toestelnaam`: "Naam van het beheerobject"). Verder geen
modelwijzigingen; relaties zijn nog niet toegevoegd. Lokaal en op GitHub staat dezelfde stand.

## Wat er aan de hand is

### 1. Relaties tussen IMBOR-objecttypen ontbreken, toen en nu

Michiel heeft gelijk, en het probleem is groter dan een paar attributen.

* **Het oude IMBOR-deel had geen enkele relatie.** In de back-up van vóór de vervanging staan 0 associaties binnen
  `Model IMBOR`. Relaties waren als attribuut gemodelleerd: 42 attributen met datatype `GUID` (bijvoorbeeld
  `pompLedigingsVoorziening`, `bassin`, `elektrakast`). Daarnaast hadden 23 attributen een type dat nergens als
  klasse of enumeratie bestond. Een deel daarvan verwijst naar een objecttype (`Constructieonderdeel`,
  `Toestelonderdeel`, `Modaliteit`), de rest naar een ontbrekende waardenlijst (`Kleuren`, `Frequentie`,
  `BereikbaarheidPlus`). Dat zijn de fouten in het oude model.
* **IMBOR 2025 heeft 1.862 relatiesoorten.** Bron: `imbor2025-mim.ttl` uit de linked data-download (`mim:Relatiesoort`
  met `mim:bron`, `mim:doel`, `mim:kardinaliteit`). Verdeling: 740 *voert uit* (naar functies), 550 *heeft deel*,
  308 *is onderdeel van* (meestal de omkering van *heeft deel*), 140 *is verbonden met*, 66 *is beschreven door*
  (naar informatieobjecten) en 57 *bevat*.
* **Onze overname van 3 december nam er geen enkele mee.** De keten liep via `IMBOR Michiel v2.qea` → mixin-model →
  gesnoeid model → `fix_imbor_2025.py`. Het bronbestand `IMBOR Michiel v2.qea` bevat 0 connectoren, en het
  mixin-model en het gesnoeide model bevatten alleen generalisaties. Besluit 13 ging dus alleen over generalisaties;
  relaties zijn nooit op tafel geweest. Het gat zit daarom ook in onze keten, niet alleen in het oude model.

### 2. Gevolg voor het uitzoekbestand

Een deel van de attributen in de groep "geen opvolger gevonden" heeft wel een opvolger, maar dan als relatie.
Andere hebben een opvolger als attribuut van een **informatieobject** waar het objecttype via *is beschreven door*
naar verwijst. Informatieobjecten vallen buiten de afbakening (besluit 2).

**Opvolger is een relatie tussen beheerobjecten** (komt terug zodra de relaties zijn toegevoegd):

| Vervallen attribuut | Tabblad, nr. | Opvolger in IMBOR 2025 |
|---|---|---|
| `Bergingsbassin.pompLedigingsVoorziening` | H13, M1 | Bergingsbassin *heeft deel* Ledigingsvoorziening [0..1] (soort constructieonderdeel) |
| `Bergingsbassin.pompSpoelVoorziening` | H33, M2 | Bergingsbassin *heeft deel* Spoelvoorziening [0..1] |
| `Overstortconstructie.bassin` | M44 | Overstortconstructie *is onderdeel van* Bergingsbassin of Bergbezinkbassin [0..1] |
| `Overstortconstructie.vormDrempel` | H5, M45 | Overstortconstructie *heeft deel* Overstortdrempel [1..*]; daar `vorm` (DrempelVorm) |
| `typeFundering` op Bouwwerk, Kunstwerk, Kademuur, Overbruggingsobject | H6, H7, H9, H10; M24, M35, M39, M43 | *heeft deel* Fundering [0..1] (Kademuur en Overbrugging via Kunstwerk); waarden naar `Fundering.soort fundering` of `type funderingsconstructie` |
| `Groenobject.groenobjectConstructielaag` | H3, M28 | Gras- en kruidachtigen *heeft deel* Constructielaag [0..*] |
| `Rioolput.rioolputConstructieonderdeel` | H4, M48 | Rioolput *heeft deel* Constructieonderdeel (Coating, Klimijzer, Rioolafsluiter e.a.), Putdeksel, Fundering |
| `Rioolput.rioolputRioolleiding` | H31, M49 | Rioolput *is verbonden met* Vrijverval rioolleiding [1..*] |
| `Boom.boomvoorziening` | M95 | waarschijnlijk Boom *is verbonden met* Boombeschermer, Boomrooster, Boomspiegel of Groeiplaats; toetsen aan de oude waardenlijst |
| `Sportterrein.drainage` | M56 | Sportveld *bevat* Drain; let op: op Sportveld, niet op Sportterrein |

Geen opvolger, ook niet als relatie: `Kast.typeFundering` (H8, M36): IMBOR 2025 kent geen *Kast heeft deel
Fundering*. Onzeker: `Put.typeAfdekking` (H1, M47). Afdekking is een soort constructieonderdeel, maar alleen
Lijngoot *heeft deel* Afdekking; voor putten is er *Rioolput heeft deel Putdeksel*. Dit punt is voor Michiel.

**Opvolger is een attribuut van een informatieobject** (buiten de afbakening):

| Vervallen attribuut | Informatieobject in IMBOR 2025 |
|---|---|
| `Speeltoestel.valruimteHoogte`, `valruimteOmvang`, `vrijeValhoogte` | Valruimte-informatie (hoogte valruimte, omvang valruimte, vrije valhoogte) |
| `Kunstwerk.monument`, `monumentnummer`, `typeMonument` | Monument-informatie |
| `Installatie` en `Kast`: `EANCode`, `inbelgegevens` | Communicatie-informatie (ean-code, inbelgegevens) |
| `Groenobject.groenobjectSoortnaam` | Soortnaam-informatie (soortnaam) |
| `Overbruggingsobject.overbruggingsobjectModaliteit` | Modaliteit-informatie (modaliteit) |

### 3. Fouten uit het oude model die nog in het GGM staan

Van deze 65 attributen (42 `GUID`, 23 met een niet-bestaand type) staan er nog 26 in het GGM. Ze staan op een
blijvende klasse of hebben geen aantoonbare IMBOR-herkomst (besluiten 8 en 12):

* **12 met datatype `GUID`**: `Beheerobject.beheerobjectBeheervak`, `Bord.drager`, `Kast.BAGCode`, `Kast.adresTelecom`,
  `Meubilair.ondergrond`, `Pomp.onderdeelMetPomp`, `Rioleringsgebied.zuiveringsgebied`, `Sportterrein.sportcomplex`,
  `Verhardingsobject.rijstrook`, `.wegas`, `.wegvak`, `Waterobject.lozingspunt`. Twee hebben in IMBOR 2025 een
  relatie als tegenhanger: `Pomp.onderdeelMetPomp` (Pomp *is onderdeel van* Ledigingsvoorziening, Spoelvoorziening,
  Overstortbemaling, Gemaal of Pompput) en `Rioleringsgebied.zuiveringsgebied` (*is onderdeel van* Zuiveringseenheid [1..1]).
* **14 met een type dat als klasse niet bestaat** (classifier 0): `Gebruiksfunctie`, `TypeBeschermingsstatusPlus`,
  `BereikbaarheidPlus` (3×), `Frequentie` (3×), `Kleuren` (2×), `Toestelonderdeel`, `Modaliteit`, `Wegfunctie` (2×).

### 4. Michiels vier definities

| Attribuut | Bevinding | Voorstel |
|---|---|---|
| `Speeltoestel.toestelnaam` | Speeltoestel erft `ReëelObject.naam` met precies de definitie die Michiel invulde ("Naam van het beheerobject"). Het attribuut is dus dubbel. | Laten vervallen, migratie naar `naam` (zoals bij besluit 7). Michiels definitie wordt dan overbodig. |
| `Speeltoestel.toestelcode` | Niet in IMBOR 2022 of 2025; eigen GGM-toevoeging, blijft volgens besluit 12. | Definitie laten aanleveren door Michiel of Delft, of laten vervallen. |
| `Speeltoestel.speeltoestelToestelonderdeel` | Type `Toestelonderdeel` bestaat nergens, ook niet in het oude model; IMBOR 2022 en 2025 kennen geen objecttype Toestelonderdeel. Het is een relatie naar een niet-bestaand objecttype. | Laten vervallen. |
| `Sportterrein.verlicht` | Niet als attribuut in IMBOR; IMBOR 2025 legt verlichting vast als *Sportveld bevat Veldverlichtingmast* [0..*]. | Laten vervallen met die relatie als opvolger, of als GGM-attribuut houden met een definitie. |

## Voorstel voor reparatie

### Stap 1: de relaties uit IMBOR 2025 toevoegen

Een fix-script `tools/fixes/fix_imbor_2025_relaties.py` volgens het patroon van `fix_imbor_2025.py` (`--proef`,
`--apply`, back-up, idempotent). Het leest `imbor2025-mim.ttl` en voegt associaties toe met de regels hieronder.
De kandidaten staan in [imbor-relaties-voorstel-2026-12-14.csv](output/imbor-relaties-voorstel-2026-12-14.csv).

1. Alleen *heeft deel*, *bevat*, *is verbonden met* en *is onderdeel van*. Niet *voert uit* (functies) en niet
   *is beschreven door* (informatieobjecten): die liggen buiten de afbakening.
2. Beide kanten moeten in het GGM staan: als klasse (tag `owl:equivalentClass`) of als soortwaarde (tag
   `IMBOR-objecttype`); een soortwaarde wordt vervangen door zijn drager. 977 relaties voldoen hieraan.
3. Relaties die op dezelfde GGM-klassen uitkomen, worden één associatie (725). De oorspronkelijke IMBOR-relaties
   komen in een tag, zodat zichtbaar blijft welke soorten bedoeld zijn ("Bergingsbassin heeft deel
   Ledigingsvoorziening, Spoelvoorziening, Stuwconstructie").
4. *Is onderdeel van* vervalt als de omkering *heeft deel* er al is (197); de kardinaliteit van die omkering wordt de
   bronkardinaliteit van de associatie. Wederzijdse *is verbonden met* wordt één associatie (15).
5. Een relatie die een voorouder al met dezelfde soorten heeft, vervalt (86); de subtypen erven hem.
6. Kardinaliteit: de ruimste van de samengevoegde relaties; via een soortwaarde wordt de ondergrens 0.

Uitkomst: **426 associaties** (287 *heeft deel*, 77 *is verbonden met*, 43 *bevat*, 19 *is onderdeel van*), waarvan
207 via een soortwaarde. (Het voorstel van 14 december noemde 427 en 192. Het voorstel hield ten onrechte
*Elektriciteitskast is verbonden met Kabel*; die erft Elektriciteitskast al van *Kast is verbonden met Kabel*. De 192
was een telfout; ook het voorstel-CSV heeft er 207.) Vorm zoals elders in het GGM: `Association`, stereotype `Relatiesoort`, richting
Source → Destination, EA-GUID afgeleid van de UUID van de IMBOR-relatie, tag `Herkomst` = IMBOR 2025 (CROW).
Diagrammen past het script niet aan; die zijn van Michiel.

Aandachtspunten:

* **Naamgeving (besluit R2: alleen het werkwoord).** IMBOR 2025 zet bron en doel in de naam (*Bouwwerk heeft deel
  Fundering*, 1.812 van de 1.862 relaties); het GGM gebruikt korte werkwoorden (176× *heeft*). Met alleen het
  werkwoord komt een naam vanaf één klasse vaak meer dan eens voor (Waterbeheergebied *bevat* 31 keer, Gemengd
  rioolstelsel *heeft deel* 14 keer). Daardoor is de naam niet uniek per objecttype; dat is aanvaard. In de
  Linked Data zet crunch_uml dan de doelklasse achter de IRI (`bergingsbassin/heeft-deel-constructieonderdeel`),
  geen -2-volgnummer.
* **13 reflexieve relaties** na het samenvallen, zoals Constructieonderdeel *heeft deel* Constructieonderdeel
  (Ledigingsvoorziening heeft deel Pomp). Inhoudelijk juist, maar ze zien er vreemd uit; de tag maakt ze leesbaar.
* **Pijplijn.** Op de proefkopie getest, zie *Uitvoering* onderaan.

### Stap 2: het uitzoekbestand bijwerken

Na stap 1 de kolommen J en K invullen voor de attributen uit paragraaf 2: opvolger is de relatie of het
informatieobject, met een migratieadvies. Bij `typeFundering` zijn er twee stappen: een Fundering aanmaken met de
relatie, en de waarde omzetten naar `soort fundering`.

### Stap 3: de 26 achtergebleven relatie-attributen

Dit staat los van stap 1 en vraagt per attribuut een besluit. Voorstel voor de verdeling:

* de twee met een IMBOR 2025-tegenhanger (`Pomp.onderdeelMetPomp` en `Rioleringsgebied.zuiveringsgebied`) laten
  vervallen, met de relatie als opvolger;
* de tien andere GUID-attributen omzetten naar een associatie als het doel in het GGM bestaat, en anders laten staan;
* de veertien met een niet-bestaand type koppelen aan een bestaande enumeratie als die er is, en anders
  `CharacterString` maken.

## Besluiten (Arjen, 14 december 2026)

Genummerd R1 tot en met R5, zodat ze niet te verwarren zijn met de besluiten 1 tot en met 19 in
[imbor-vervanging-match.md](imbor-vervanging-match.md).

| Nr. | Besluit |
|---|---|
| R1 | Alle associaties uit stap 1 komen in het GGM (in het voorstel 427; na de proef 426, zie stap 1). |
| R2 | De naam is **alleen het werkwoord** (*heeft deel*, *bevat*, *is verbonden met*, *is onderdeel van*), zoals elders in het GGM. Dubbele namen per klasse en -2-, -3-IRI's in de Linked Data zijn aanvaard. De IMBOR-namen (*Bouwwerk heeft deel Fundering*) komen in een tag. |
| R3 | Informatieobjecten worden niet overgenomen. **Alleen de vervallen attributen** uit paragraaf 2 komen terug, platgeslagen op de klasse waar ze stonden, met de IMBOR 2025-definitie. Andere objecttypen die in IMBOR 2025 naar een informatieobject verwijzen, krijgen er geen attributen bij. |
| R4 | `Speeltoestel.toestelnaam` vervalt, opvolger `ReëelObject.naam` (Michiels definitie is daarmee overbodig). `Speeltoestel.toestelcode` vervalt zonder opvolger. `Speeltoestel.speeltoestelToestelonderdeel` wordt `CharacterString`. `Sportterrein.verlicht` vervalt, opvolger *Sportveld bevat Mast* (Veldverlichtingmast). |
| R5 | Stap 3 gaat mee **vóór de release**, met een besluit per attribuut. |

### Nog uit te werken

**R3, de twaalf attributen die terugkomen** (types uit het oude model):

| Klasse | Attribuut (oud) | Type (oud) | Informatieobject in IMBOR 2025 |
|---|---|---|---|
| Speeltoestel | `valruimteHoogte`, `valruimteOmvang`, `vrijeValhoogte` | Integer | Valruimte-informatie |
| Kunstwerk | `monument` | Boolean | Monument-informatie (geen directe tegenhanger) |
| Kunstwerk | `monumentnummer`, `typeMonument` | CharacterString, enum_TypeMonument | Monument-informatie |
| Installatie, Kast | `EANCode`, `inbelgegevens` | CharacterString | Communicatie-informatie |
| Groenobject | `groenobjectSoortnaam` | enum_Soortnaam | Soortnaam-informatie |
| Overbruggingsobject | `overbruggingsobjectModaliteit` | Modaliteit (bestond niet) | Modaliteit-informatie |

Besloten op 14 december 2026 (zie ook R5-besluiten hieronder):

* **Naam:** de IMBOR 2025-naam (*hoogte valruimte*, *vrije valhoogte*, *ean-code*), gelijk aan de andere attributen
  in Model IMBOR. De oude naam gaat naar de migratiedocumentatie.
* **`Kunstwerk.monument`:** komt terug als `Boolean`, met een eigen definitie (aan te leveren).
* **`overbruggingsobjectModaliteit`:** komt terug op de klasse **Overbrugging** (Overbruggingsobject is alleen nog een
  waarde in `enum_Type`), met de nieuwe enumeratie uit B7.
* **Kardinaliteit:** 0..1.

Nog na te gaan bij de uitwerking:

* Kast bestaat twee keer: in Model IMBOR en in Model Archief. Het gaat om de Kast in Model IMBOR.
* Datatypes volgens MIM (`CharacterString` met lengte, `Integer`, `Boolean`); de enumeraties `enum_TypeMonument` en
  `enum_Soortnaam` eerst opzoeken in het huidige model.
* In IMBOR 2025 verwijst geen enkel objecttype naar Modaliteit-informatie; de enumeratie komt uit
  `ModaliteitInformatieModaliteit`.

**R4:** voor `speeltoestelToestelonderdeel` zijn een definitie en een lengte nodig. Bij `Sportterrein.verlicht` in de
migratie vermelden dat de relatie vanuit Sportveld vertrekt, niet vanuit Sportterrein.

**R5:** de 26 attributen staan in de tabel hieronder.

## De 26 achtergebleven relatie-attributen (R5)

Alle 26 staan in Model IMBOR met kardinaliteit 1..1. GUID-attributen hebben het datatype `GUID` uit GGM Datatypes;
de andere hebben een type dat als klasse niet bestaat (classifier 0). Ze zijn ingedeeld in zes groepen. De kolom
*Mogelijke afhandeling* noemt de opties; waar een eerder besluit de keuze al bepaalt, staat dat erbij.

### A. Al gedekt door de relaties uit R1

| Nr. | Attribuut | Type | Opvolger in de relaties uit R1 | Mogelijke afhandeling |
|---|---|---|---|---|
| A1 | `Bord.drager` | GUID | Paalconstructie, Uithouder en Wandarm *is verbonden met* Bord | vervallen, opvolger de relaties |
| A2 | `Pomp.onderdeelMetPomp` | GUID | Constructieonderdeel, Gemaal, Rioolput en Compartiment *heeft deel* Pomp | vervallen, opvolger de relaties |
| A3 | `Rioleringsgebied.zuiveringsgebied` | GUID | Waterbeheergebied *heeft deel* Rioleringsgebied (Zuiveringseenheid is een soort Waterbeheergebied) | vervallen, opvolger de relatie |

### B. Waarde staat in IMBOR 2025 bij een informatieobject (zelfde geval als R3)

| Nr. | Attribuut | Type | IMBOR 2025 | Waardenlijst in het GGM | Mogelijke afhandeling |
|---|---|---|---|---|---|
| B1 | `Kast.adresTelecom` | GUID | Communicatie-informatie: *telecomadres*, CharacterString, zelfde definitie | n.v.t. | `CharacterString` (volgt R3) |
| B2–B4 | `Groenobject.groenobjectBereikbaarheidPlus`, `Kunstwerk.kunstwerkBereikbaarheidPlus`, `Vegetatieobject.vegetatieobjectBereikbaarheidPlus` | BereikbaarheidPlus | Bereikbaarheid-informatie: *bereikbaarheid gedetailleerd*, enumeratie met 41 waarden | geen (alleen `enum_BereikbaarheidKolk`, 4 waarden, andere lijst) | nieuwe enumeratie uit IMBOR 2025, of `CharacterString` |
| B5–B6 | `Meubilair.kleur`, `Verhardingsobject.kleur` | Kleuren | Kleur-informatie: *kleur*, referentielijst ConstructieKleur | `enum_ConstructieKleur` (22 waarden, gebruikt door `Constructie.primaire kleur`) | koppelen aan `enum_ConstructieKleur` |
| B7 | `Verhardingsobject.verhardingsobjectModaliteit` | Modaliteit | Modaliteit-informatie: *modaliteit*, enumeratie met 23 waarden (Autobus, Fiets, Metro …) | geen | nieuwe enumeratie uit IMBOR 2025, of `CharacterString` |

B7 beslist ook het type van `overbruggingsobjectModaliteit` bij R3: dezelfde enumeratie.

### C. Het doel staat in het GGM, maar IMBOR 2025 kent deze relatie niet

Een associatie zou hier een eigen GGM-relatie zijn, zonder IMBOR-herkomst.

| Nr. | Attribuut | Definitie (kort) | Doel in het GGM | Mogelijke afhandeling |
|---|---|---|---|---|
| C1 | `Beheerobject.beheerobjectBeheervak` | beheervak(ken) waartoe het object behoort | Functionele zonering (soort Beheervak); IMBOR 2025 heeft Beheervak zonder relaties | associatie Beheerobject → Functionele zonering, of vervallen |
| C2 | `Sportterrein.sportcomplex` | sportcomplex waartoe het object behoort | Functionele zonering (soort Deelsportcomplex) of Sportpark/Sportlocatie in Model Sport | associatie naar een van die klassen, of vervallen |
| C3 | `Verhardingsobject.rijstrook` | rijstrook "bovenop" de verharding | Strook (IMBOR 2025: Wegvak *heeft deel* Strook) | associatie Verhardingsobject → Strook, of vervallen |
| C4 | `Verhardingsobject.wegvak` | wegvak waar de verharding binnen valt | Wegvak (IMBOR 2025: Rijbaan *heeft deel* Wegvak) | associatie Verhardingsobject → Wegvak, of vervallen |
| C5 | `Meubilair.ondergrond` | ondergrond (Verharding, Groenobject, Terreindeel, Waterobject) | gemeenschappelijke voorouder Geo-object | associatie Meubilair → Geo-object, of vervallen |
| C6 | `Kast.BAGCode` | bijbehorend object in de BAG | Model BAG (Pand, Verblijfsobject); IMBOR 2025 heeft *identificatie BAG* (CharacterString) alleen bij Openbare ruimtelabel | associatie naar een BAG-klasse, `CharacterString`, of vervallen |

### D. Het doel staat niet in het GGM

| Nr. | Attribuut | IMBOR 2025 | Mogelijke afhandeling |
|---|---|---|---|
| D1 | `Verhardingsobject.wegas` | objecttype Wegas (alleen *Wegknoop is verbonden met Wegas*); niet in het GGM | vervallen, of `CharacterString` (identificatie) |
| D2 | `Waterobject.lozingspunt` | objecttype Lozingspunt (GWSW, 23 relaties); niet in het GGM | vervallen, of `CharacterString` (identificatie) |

### E. Geen tegenhanger in IMBOR 2025

| Nr. | Attribuut | Type | Herkomst | Mogelijke afhandeling |
|---|---|---|---|---|
| E1 | `Beheerobject.beheerobjectGebruiksfunctie` | Gebruiksfunctie | IMBOR 2022: *gebruiksfunctie* per groenobjecttype (BosGebruiksfunctie e.d.); niet in IMBOR 2025 | vervallen, of `CharacterString` |
| E2 | `Boom.boomTypeBeschermingsstatusPlus` | TypeBeschermingsstatusPlus | IMBOR 2022: BoomBeschermingsstatusGedetailleerd; niet in IMBOR 2025 (Boom heeft wel `boombeleidsstatus`, een ander begrip) | vervallen, of `CharacterString` |
| E3–E5 | `Groenobject.knipfrequentie`, `Klimplant.knipfrequentie`, `Groenobject.maaifrequentie` | Frequentie | niet in IMBOR 2022 of 2025; `Frequentie` in het GGM is een Wmo-lijst (Model Jeugd en Wmo Generiek) | `Integer` (definitie: aantal keren per jaar), of vervallen |
| E6–E7 | `Verhardingsobject.verhardingsobjectWegfunctie`, `Weginrichtingsobject.weginrichtingsobjectWegfunctie` | Wegfunctie | niet in IMBOR 2022 of 2025 | vervallen, of `CharacterString` |

### F. Al besloten

| Nr. | Attribuut | Besluit |
|---|---|---|
| F1 | `Speeltoestel.speeltoestelToestelonderdeel` | `CharacterString` (R4) |

### Besluiten R5 (Arjen, 14 december 2026)

| Nr. | Attribuut | Besluit | Naam na besluit |
|---|---|---|---|
| A1–A3 | `Bord.drager`, `Pomp.onderdeelMetPomp`, `Rioleringsgebied.zuiveringsgebied` | vervallen, opvolger de relaties uit R1 | n.v.t. |
| B1 | `Kast.adresTelecom` | `CharacterString` | *telecomadres* |
| B2–B4 | `…BereikbaarheidPlus` op Groenobject, Kunstwerk, Vegetatieobject | nieuwe enumeratie uit IMBOR 2025 (`Bereikbaarheid-InformatieBereikbaarheidGedetailleerd`, 41 waarden) | *bereikbaarheid gedetailleerd* |
| B5–B6 | `Meubilair.kleur`, `Verhardingsobject.kleur` | `enum_ConstructieKleur` | *kleur* |
| B7 | `Verhardingsobject.verhardingsobjectModaliteit` | nieuwe enumeratie uit IMBOR 2025 (`ModaliteitInformatieModaliteit`, 23 waarden); ook voor `overbruggingsobjectModaliteit` (R3) | *modaliteit* |
| C1 | `Beheerobject.beheerobjectBeheervak` | vervallen | n.v.t. |
| C2 | `Sportterrein.sportcomplex` | vervallen; nieuwe GGM-relatie Sportterrein → Functionele zonering | relatie *is onderdeel van* |
| C3 | `Verhardingsobject.rijstrook` | vervallen | n.v.t. |
| C4 | `Verhardingsobject.wegvak` | vervallen; nieuwe GGM-relatie Verhardingsobject → Wegvak | relatie *is onderdeel van* |
| C5 | `Meubilair.ondergrond` | vervallen; nieuwe GGM-relatie Meubilair → Geo-object | relatie *staat op* |
| C6 | `Kast.BAGCode` | `CharacterString` (identificatie) | `BAGCode` (geen IMBOR 2025-tegenhanger) |
| D1–D2 | `Verhardingsobject.wegas`, `Waterobject.lozingspunt` | vervallen | n.v.t. |
| E1–E2 | `Beheerobject.beheerobjectGebruiksfunctie`, `Boom.boomTypeBeschermingsstatusPlus` | vervallen | n.v.t. |
| E3–E5 | `knipfrequentie` (Groenobject, Klimplant), `Groenobject.maaifrequentie` | `Integer` (aantal keer per jaar) | ongewijzigd |
| E6–E7 | `verhardingsobjectWegfunctie`, `weginrichtingsobjectWegfunctie` | vervallen | n.v.t. |
| F1 | `Speeltoestel.speeltoestelToestelonderdeel` | `CharacterString` (R4) | ongewijzigd |

Samengevat: 14 attributen vervallen, waarvan 3 met een relatie uit R1 en 3 met een nieuwe GGM-relatie als opvolger; 12
blijven met een ander type. Voor alles wat blijft of terugkomt geldt kardinaliteit 0..1. Attributen met een IMBOR
2025-tegenhanger krijgen de IMBOR 2025-naam; de oude naam gaat naar de migratiedocumentatie.

Bij de uitwerking:

* De drie nieuwe GGM-relaties (C2, C4, C5) hebben geen IMBOR-herkomst, dus niet de tag `Herkomst` = IMBOR 2025.
  Voorlopig doelkardinaliteit 0..1, in lijn met het besluit voor de attributen; bevestigen bij de proefkopie.
* C2: Sportterrein is zelf een subtype van Functionele zonering. De relatie wijst dus naar een eigen voorouder; bedoeld
  is de Functionele zonering met soort Deelsportcomplex.
* Twee nieuwe enumeraties (B2–B4, B7) met de waarden uit `imbor2025-mim.ttl`, in het pakket waar de andere
  IMBOR 2025-enumeraties staan (`Enumeratiesoort`).
* Definities nodig voor `Kunstwerk.monument` en `speeltoestelToestelonderdeel`; lengte voor de `CharacterString`-attributen
  zonder IMBOR 2025-tegenhanger (`BAGCode`, `speeltoestelToestelonderdeel`).

## Uitvoering (proef en toepassing 14 december 2026)

**Toegepast** op `v3.0.0/Gemeentelijk Gegevensmodel.qea` op 14 december 2026 om 14:22, met `--apply`. Back-up:
`v3.0.0/Gemeentelijk Gegevensmodel.qea.backup-2026-12-14-voor-imbor-relaties`. Het resultaat is gelijk aan de
proefkopie: dezelfde aantallen in alle tabellen en dezelfde lijst relaties. Eindcontrole zonder afwijkingen,
`integrity_check` ok. Het bestand is nu 82,6 MB (was 80,9 MB). Gecommit en gepusht op 14 december 2026,
met daarna in een eigen commit de opnieuw gegenereerde documentatie, Linked Data en Excel.

Script: [tools/fixes/fix_imbor_2025_relaties.py](fixes/fix_imbor_2025_relaties.py). Het leest `imbor2025-mim.ttl`
zelf (rdflib, dus met de Homebrew-python) en voert R1 tot en met R5 uit in één transactie:

```bash
/opt/homebrew/bin/python3.11 -I tools/fixes/fix_imbor_2025_relaties.py "v3.0.0/Gemeentelijk Gegevensmodel.qea" --ttl "<IMBOR-map>/IMBOR-2025 (LinkedData zipfile)/imbor2025-mim.ttl" --proef <kopie.qea> --csv <relaties.csv>
```

Met `--apply` in plaats van `--proef` wijzigt het de echte .qea; eerst maakt het een back-up
(`…qea.backup-<datum>-voor-imbor-relaties`). Enterprise Architect moet dan dicht zijn.

Uitkomst op de proefkopie (en daarna op het echte model):

* 426 IMBOR-relaties en 3 eigen GGM-relaties (lijst: [imbor-relaties-proef-2026-12-14.csv](output/imbor-relaties-proef-2026-12-14.csv)).
  Elke relatie krijgt de MIM-tagset, `Herkomst` = IMBOR 2025 (CROW) (niet bij de drie GGM-relaties), `Datum opname`
  en in `Toelichting` de IMBOR-relaties waaruit ze is afgeleid, met de omgekeerde relaties. Bronkardinaliteit uit de
  omgekeerde relatie, anders 0..* (het meest gebruikt in het GGM).
* Drie nieuwe enumeraties uit IMBOR 2025: `enum_Bereikbaarheid-InformatieBereikbaarheidGedetailleerd` (41),
  `enum_ModaliteitInformatieModaliteit` (23) en `enum_Monument-InformatieTypeMonument` (5). De derde volgt uit R3:
  *type monument* heeft in IMBOR 2025 die lijst; de oude `enum_TypeMonument` bestaat niet meer.
* R3: twaalf attributen terug met de oude GUID. De valruimte-attributen worden `Decimal` met eenheid (IMBOR 2025;
  was `Integer`). *soortnaam* gebruikt de bestaande `enum_ObjectSoortnaam` (zoals `Vegetatieobject.soortnaam`).
  `Kunstwerk.monument` krijgt de definitie uit het oude model: "Is het beheerobject een monument of monumentaal?".
* R4/R5: 17 attributen vervallen, 12 omgezet; kardinaliteit 0..1. In Model IMBOR staat geen attribuut meer met `GUID`
  of een niet-bestaand type.
* Diagrammen ongewijzigd. Eindcontrole zonder afwijkingen, `integrity_check` ok. Een tweede run op de proefkopie
  wijzigt 0 rijen.
* Pijplijn met crunch_uml 0.8.6 op de proefkopie, los van de repo: import (1.553 associaties, was 1.124), Linked Data
  (139 deelmodellen geldig volgens `stage_lod_views.py`) en docs. De waarschuwing over onbekende datatypes noemt
  `BereikbaarheidPlus`, `Gebruiksfunctie`, `Kleuren`, `Modaliteit`, `Toestelonderdeel`, `TypeBeschermingsstatusPlus` en
  `Wegfunctie` niet meer. De docs-template toont geen relaties; daar veranderen alleen attributen en enumeraties.
  Niet getest: Excel, vertalingen, GEMMA, XMI-export.

Pijplijn op het echte model (14 december 2026, 15:38): `task --force import:model`, daarna `generate:docs`,
`generate:lod` en `generate:excel`, zonder fouten. Ontologie 311.971 triples, shapes 100.817, 139 deelmodellen
geldig (nieuw: `interne-organisatie/hr/aanstelling-en-inzet`, uit Proposal HR). De docs waren sinds 2 november niet
opnieuw gegenereerd; de wijzigingen in `docs/definities` omvatten dus ook IMBOR 2025, issue 59 en Proposal HR.
`generate:docs` maakt `docs/index.md` en `docs/installatie.md` uit hun `.template`; de Linked Data-tekst van
4 november stond alleen in de `.md` en verdween. Die tekst staat nu ook in de templates (versie als `###VERSION###`).
Niet gedraaid: vertalingen, GEMMA, `generate:mim`, `generate:diff`, `publish:lod` en `publish:local`.

Nog open na de proef:

* Definitie en lengte voor `speeltoestelToestelonderdeel`; lengte voor `Kast.BAGCode`. De definitie van `BAGCode`
  begint nog met "GUID van …", wat bij `CharacterString` niet meer klopt.
* De 429 nieuwe relaties hebben geen definitie (IMBOR levert die niet); crunch_uml meldt dat als ontbrekend
  MIM-metagegeven.
* Stap 2: het uitzoekbestand bijwerken.
