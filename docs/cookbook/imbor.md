# IMBOR 2025 in het GGM

Het [Informatiemodel Beheer Openbare Ruimte (IMBOR)](https://www.crow.nl/thema-s/management-openbare-ruimte/imbor) van
CROW legt vast welke beheergegevens je bijhoudt over objecten in de openbare ruimte. Het GGM neemt de beheerobjecten
uit IMBOR over in *Model IMBOR*: domein Volkshuisvesting, leefomgeving en stedelijke vernieuwing, onder Beheer Openbare
Ruimte › Model Basis IMBOR. Sinds GGM v3.0.0 is dat IMBOR 2025.

Deze pagina beschrijft de afspraken voor die overname. Ze gelden ook voor een volgende versie van IMBOR.

## Wat het GGM overneemt

- **Alleen beheerobjecten.** Dat is alles onder *Geo-object*, met de klassen erboven: *Object*, *FysiekObject*,
  *ReëelObject* en *RuimtelijkGebied*. Functies, materialen, rollen, actoren, informatieobjecten en geometrische
  representaties neemt het GGM niet over.
- **Alleen directe generalisaties.** Een klasse verwijst alleen naar haar directe supertype. De hele keten van
  supertypen staat in de tag *Samengesteld uit*.
- **Attributen en enumeraties** met de namen en definities uit IMBOR en met MIM-datatypen (zie
  [Keuze van het datatype](modelelementen.md#keuze-van-het-datatype)). Een enumeratie waarvoor IMBOR geen waarden
  geeft, krijgt één waarde: *Organisatiespecifieke domeinwaarden*.
- **MIM.** Alle elementen hebben het profiel VNGR SIM+Grouping NL en de MIM-tagset. De tag *Herkomst* is
  *IMBOR 2025 (CROW)*.

## Gesnoeid: soorten in plaats van klassen

IMBOR kent veel objecttypen die alleen een naam hebben, zonder eigen attributen. Die worden in het GGM geen klasse,
maar een waarde van het attribuut *soort* van de dichtstbijzijnde klasse erboven die wel eigen attributen heeft.
*Spoelvoorziening* is bijvoorbeeld een soort *Constructieonderdeel*. Een subtype erft de *soort*-attributen van zijn
supertypen.

Zo blijft het model overzichtelijk: Model IMBOR heeft ongeveer 560 klassen.

## Koppeling met IMBOR

Elk overgenomen element verwijst naar zijn tegenhanger in IMBOR 2025:

| **Element**        | **Tag**               | **Waarde**                                                                  |
|--------------------|-----------------------|-----------------------------------------------------------------------------|
| Klasse             | *owl:equivalentClass* | IRI van het objecttype in IMBOR 2025; voor riolering de IRI uit GWSW         |
| Soort (enumeratiewaarde) | *IMBOR-objecttype* | IRI van het objecttype dat de soort vertegenwoordigt                    |
| Attribuut, enumeratiewaarde | *owl:sameAs* | IRI van het attribuut of de waarde in IMBOR 2025                            |

Bij een nieuwe IMBOR-versie houden bestaande klassen en attributen hun GUID. Zo blijven diagrammen, relaties en
verwijzingen van gebruikers werken. Een element koppel je eerst via deze tags en de GUID, en pas daarna op naam en
omschrijving.

## Wat het GGM zelf toevoegt

- **Beheerobject.** In het GGM is elk beheerobject ook een *Beheerobject*: er is één generalisatie *Geo-object* →
  *Beheerobject*. Zo erft elk beheerobject de beheergegevens van *Beheerobject*, zoals beheergebied,
  onderhoudsplichtige, type beheerder, type eigenaar en de garantieperiode. IMBOR kent die klasse niet; het GGM houdt
  haar omdat ze de beheerobjecten verbindt met de objecten uit IMGeo (diagram *Hoofdobjecten IMGeo en
  Beheerobjecten*). Staat een attribuut van *Beheerobject* in IMBOR ook op de klassen zelf, dan vervalt het op
  *Beheerobject*, zodat het niet dubbel wordt geërfd. Uitzondering is *zettingsgevoeligheid*: dat blijft op
  *Beheerobject*, omdat klassen als *Boom* het anders zouden missen.
- **Eigen klassen.** Negen klassen zonder tegenhanger in IMBOR blijven: *Brug*, *FunctioneelGebied*,
  *Leidingelement*, *Meubilair*, *Terreindeel*, *Tunnelobject*, *Verhardingsobject*, *Verlichtingsobject* en
  *Waterobject*. Ze hangen onder *Geo-object*; *Brug* blijft een subtype van *Overbrugging*.
- **Eigen attributen.** Een attribuut uit een eerdere IMBOR-versie zonder tegenhanger in IMBOR 2025 vervalt,
  behalve op *Beheerobject* en de negen eigen klassen. Een attribuut dat het GGM zelf heeft toegevoegd, blijft.
- **Naamgenoten.** Klassen met dezelfde naam als een klasse elders in het GGM, zoals *Gebouw*, *Kast* en *Put*,
  houden hun naam. Het pakket maakt het verschil.

## Relaties

IMBOR legt de samenhang tussen beheerobjecten vast in relaties (*Bergingsbassin heeft deel Ledigingsvoorziening*).
Het GGM neemt die zo over:

1. **Vier werkwoorden.** Alleen *heeft deel*, *bevat*, *is verbonden met* en *is onderdeel van*. Relaties naar
   functies (*voert uit*) en informatieobjecten (*is beschreven door*) vallen buiten de afbakening.
2. **Beide kanten in het GGM.** De bron en het doel zijn een klasse in het GGM, of een soort; een soort wordt
   vervangen door de klasse waar ze bij hoort.
3. **Eén relatie per paar klassen.** Relaties die op dezelfde twee klassen uitkomen, worden één associatie. Welke
   IMBOR-relaties erin zitten, staat in de tag *Toelichting*. *Bergingsbassin heeft deel Spoelvoorziening*,
   *Ledigingsvoorziening* en *Stuwconstructie* wordt zo *Bergingsbassin heeft deel Constructieonderdeel*.
4. **Geen dubbele richting.** *Is onderdeel van* vervalt als de omgekeerde *heeft deel* er is; de kardinaliteit van
   die omkering wordt de kardinaliteit aan de bronkant. Twee keer *is verbonden met*, heen en terug, wordt één
   associatie.
5. **Geen herhaling bij subtypen.** Een relatie die een klasse erboven al heeft, staat niet nog eens bij het subtype.
   *Bergingsbassin heeft deel Fundering* volgt uit *Bouwwerk heeft deel Fundering*. Enterprise Architect toont zo'n
   geërfde relatie niet onder *Links* van het subtype.
6. **Kardinaliteit.** De ruimste van de samengevoegde relaties. Komt een kant uit een soort, dan is de ondergrens 0.
7. **Vorm.** Een associatie met stereotype «Relatiesoort», richting van bron naar doel. De naam is alleen het
   werkwoord, zoals elders in het GGM. De tag *Herkomst* is *IMBOR 2025 (CROW)*.

Voor v3.0.0 staan alle relaties uit IMBOR 2025, met de plek waar je ze in het GGM terugvindt, in
[IMBOR 2025-relaties in het GGM.csv](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/blob/master/v3.0.0/IMBOR%202025-relaties%20in%20het%20GGM.csv).

## Informatieobjecten

IMBOR beschrijft een deel van de gegevens in aparte informatieobjecten, zoals *Monument-informatie*. Het GGM neemt
die niet over. Een attribuut dat in een eerdere versie op een beheerobject stond en in IMBOR naar een
informatieobject is verhuisd, blijft op het beheerobject staan, met de naam en definitie uit IMBOR.

## Bekende beperkingen in v3.0.0

- **Put en afdekking.** IMBOR 2025 kent geen relatie tussen een put en zijn afdekking. De samenhang zit alleen in een
  functie: *Putdeksel voert uit Afdekken put*. Het attribuut *typeAfdekking* van *Put* heeft daarom geen opvolger.
- **Type fundering.** In IMBOR 2025 is het type fundering een attribuut van *Fundering*. *Bouwwerk*, *Kunstwerk* en
  hun subtypen komen daar via *heeft deel Fundering*. Voor *Kast* kent IMBOR 2025 geen fundering.
- **Geen definities bij de relaties.** IMBOR geeft zijn relaties geen definitie, dus de associaties hebben die ook
  niet.
- **Objecten buiten de beheerobjecten.** Relaties waarvan één kant geen beheerobject is, zoals *Lozingspunt* en
  *Perceelaansluitpunt*, zijn niet overgenomen.

## Bij een nieuwe versie van IMBOR

1. Haal IMBOR op als Linked Data in MIM-vorm bij CROW.
2. Koppel de klassen, soorten en attributen via de tags en GUID's uit [Koppeling met IMBOR](#koppeling-met-imbor),
   en pas daarna op naam en omschrijving.
3. Pas de afspraken van deze pagina toe, eerst op een kopie van het EA-bestand.
4. Maak voor gebruikers een overzicht van de vervallen attributen, met hun opvolger: een ander attribuut of een
   relatie.
5. Werk het diagram *Hoofdobjecten IMBOR en Geo-object* bij.
6. Vergelijk een aantal objecttypen met de [IMBOR Viewer](https://imbor-viewer.apps.crow.nl/) van CROW. Maak in
   Enterprise Architect een leeg diagram, zet er een objecttype op, selecteer het en druk op Ctrl+Shift+Y. EA toont
   dan alle attributen van de klassen waarmee het objecttype direct of indirect verbonden is. Verwacht daarbij de
   attributen van *Beheerobject* als vaste afwijking.
