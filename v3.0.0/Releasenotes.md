# Release GGM v3.0.0

GGM v3.0.0 is een grote release. Het model volgt nu het Metamodel Informatiemodellering (MIM). Het deel Beheer
openbare ruimte is vervangen door IMBOR 2025. De Linked Data is vernieuwd en heeft een eigen website. Er zijn zeven
proposals uit de expertgroep verwerkt, en we hebben het model op veel plaatsen opgeschoond. Deze releasenotes
beschrijven wat er veranderd is ten opzichte van v2.5.1.

## Belangrijkste punten

- **MIM is de basis.** Het GGM heeft nog één EA-bestand, `Gemeentelijk Gegevensmodel.qea`, met MIM-stereotypen,
  MIM-tags en MIM-datatypen. De aparte MIM-variant uit v2.5 vervalt.
- **IMBOR 2025.** Model IMBOR bevat de beheerobjecten uit IMBOR 2025 van CROW, met 426 relaties tussen die
  beheerobjecten.
- **Linked Data.** Het hele model als ontologie, de SHACL-shapes en per diagram een deelmodel. Je kunt het model
  online bekijken en bevragen op [lod.gemeentelijkgegevensmodel.nl](https://lod.gemeentelijkgegevensmodel.nl).
- **Nieuwe onderdelen.** Samenwerkomgeving, Meldingen Openbare Ruimte, kostenverdeling en inkooporderregels in
  Financiën, leges via heffingen, aanstelling en inzet in HR, en zwembaden in Sport.
- **Kwaliteit.** Datatypen gecorrigeerd, enumeraties gekoppeld en ontdubbeld, verkeerde tekens hersteld, en elk
  attribuut heeft nu een GUID.

## In cijfers

Telling over het hele EA-bestand.

| | v2.5.1 | v3.0.0 |
|---|---:|---:|
| Objecttypen (klassen) | 1.000 | 1.506 |
| Attributen | 4.618 | 5.833 |
| Enumeraties | 389 | 838 |
| Enumeratiewaarden | 4.235 | 9.714 |
| Relaties (associaties) | 1.027 | 1.466 |
| Generalisaties | 305 | 882 |
| Diagrammen | 254 | 249 |
| Attributen zonder GUID | 787 | 0 |

De groei komt vooral uit IMBOR 2025.

## MIM als basis

- **Eén model.** De MIM-variant (`Gemeentelijk Gegevensmodel-MIM-draft.qea` in v2.5) is het centrale model
  geworden. Er is geen aparte MIM-draft meer.
- **MIM-datatypen.** Ruim 3.000 attributen hebben een MIM-datatype gekregen: *CharacterString* met het metagegeven
  *Lengte*, *Integer*, *Decimal*, *Boolean*, *Date*, *DateTime* en *URI*. Waar een GGM-datatype meer zegt, blijft dat
  staan: *Bedrag*, *Telefoonnummer*, *Email*, *IBAN*, *GUID* en *OnvolledigeDatum* (zie [#59](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/issues/59)).
  Geboorte- en overlijdensdatum van *NatuurlijkPersoon* zijn nu een *OnvolledigeDatum*. 22 attributen met een
  ja/nee-enumeratie zijn *Boolean* geworden.
- **Datatypen gecorrigeerd ([#59](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/issues/59)).**
  152 attributen hadden een verkeerd datatype, waaronder 43 kopieerfouten in de Inkomen-modellen. De zes
  attributen *id* in Model ICT zijn verwijderd: technische sleutels horen niet in het informatiemodel.
- **Typen gekoppeld.** 222 attributen hadden alleen de naam van hun type als tekst. Ze zijn nu gekoppeld aan de
  enumeratie of klasse met die naam.
- **Volledig MIM-profiel.** Elk objecttype, attribuut en elke relatie heeft het profiel VNGR SIM+Grouping NL.
  Drie relaties van een klasse naar een enumeratie zijn attributen geworden, omdat een relatie in MIM twee
  objecttypen verbindt: *GebouwdObject.gebruiksdoel*, *Klantcontact.soort* en *Heffing.soort*.
- **Overzichtsdiagrammen** van een model heten nu *View \<model\>*, bijvoorbeeld *View BAG* en *View Subsidies*.

## IMBOR 2025

Het deel Beheer openbare ruimte van het GGM volgt nu [IMBOR 2025](https://www.crow.nl/thema-s/management-openbare-ruimte/imbor)
van CROW. Het vervangt het eerdere IMBOR in het GGM. We hebben de uitkomst vergeleken met de
[IMBOR Viewer](https://imbor-viewer.apps.crow.nl/) van CROW.

- **Objecttypen.** Model IMBOR bevat de beheerobjecten uit IMBOR 2025: alles onder *Geo-object*, met de klassen
  erboven (*Object*, *FysiekObject*, *ReëelObject* en *RuimtelijkGebied*). Het model is gesnoeid: een objecttype
  zonder eigen attributen is geen eigen klasse, maar een waarde van het attribuut *soort* van de klasse erboven.
  *Spoelvoorziening* is bijvoorbeeld een soort *Constructieonderdeel*. Bestaande objecttypen houden hun GUID, zodat
  diagrammen en koppelingen blijven werken.
- **Attributen en enumeraties** komen uit IMBOR 2025, met MIM-datatypen en de MIM-tags. Attributen zonder
  tegenhanger in IMBOR 2025 zijn vervallen. Attributen die het GGM zelf heeft toegevoegd, blijven.
- **Relaties.** IMBOR 2025 legt de samenhang tussen beheerobjecten vast in relaties. Het GGM neemt er 426 over als
  associatie, plus 3 eigen relaties. Het gaat om *heeft deel*, *bevat*, *is verbonden met* en *is onderdeel van*.
  Veel attributen uit het eerdere IMBOR waren eigenlijk zo'n relatie; die attributen zijn vervallen.

Zo vind je een relatie uit IMBOR 2025 terug in het GGM:

- **Via de soort.** Een relatie naar een soort staat bij de klasse waar die soort bij hoort. *Bergingsbassin heeft
  deel Spoelvoorziening* staat in het GGM als *Bergingsbassin heeft deel Constructieonderdeel*. Welke soorten
  bedoeld zijn, staat in de tag *Toelichting* van de relatie.
- **Geërfd.** Een relatie die een klasse erboven al heeft, staat niet nog eens bij het subtype. *Bergingsbassin
  heeft deel Fundering* volgt uit *Bouwwerk heeft deel Fundering*. Enterprise Architect toont zo'n geërfde relatie
  niet onder *Links* van het subtype.
- **Omgekeerd.** Van een paar *heeft deel* en *is onderdeel van* staat alleen *heeft deel* in het GGM.
  *Bergingsbassin is onderdeel van Gemengd rioolstelsel* vind je als *Gemengd rioolstelsel heeft deel Bergingsbassin*.

In [IMBOR 2025-relaties in het GGM.csv](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/blob/master/v3.0.0/IMBOR%202025-relaties%20in%20het%20GGM.csv)
staan alle 1.862 relaties uit IMBOR 2025, elk met de plek waar je hem in het GGM terugvindt.

**Bewuste afwijking: Beheerobject.** In het GGM is elk beheerobject ook een *Beheerobject* (generalisatie
*Geo-object* → *Beheerobject*). Daardoor erft elk beheerobject de 34 beheergegevens van *Beheerobject*, zoals
beheergebied, onderhoudsplichtige, type beheerder, type eigenaar en de garantieperiode. IMBOR 2025 kent die klasse
niet. Het GGM houdt haar, omdat ze de beheerobjecten verbindt met de objecten uit IMGeo: zie het diagram
*Hoofdobjecten IMGeo en Beheerobjecten*.

**Bewuste afwijking: Reëel object.** IMBOR 2025 kent twee klassen met bijna dezelfde naam: *ReëelObject*
(NEN 2660) en *Reëel object* (NEN 3610:2022). Het GGM houdt alleen *ReëelObject*. De relatie *Virtuele ruimte
bevat Reëel object* staat in het GGM als *Virtuele ruimte bevat ReëelObject*.

**IMGeo-object.** Het bestaande *Geo-Object* in Model Beheer Openbare Ruimte, de basis van onder meer *Pand*,
*Wegdeel* en *Waterdeel*, heet nu *IMGeo-object*. Zo is het niet te verwarren met *Geo-object* uit IMBOR 2025.

De beperkingen staan hieronder bij *Bekende beperkingen*.

## Verwerkte proposals

### Meldingen Openbare Ruimte

Het proposal van de gemeenten Katwijk en Land van Cuijk; de expertgroep besloot op 12 augustus 2026 om het voor
deze release toe te passen. Een melding openbare ruimte (MOR) is een bericht van een inwoner over een gebrek in de
openbare ruimte, zoals een losse stoeptegel of een kapotte lantaarnpaal. Inwoners doen zo'n melding meestal via een
meldapp als Fixi of Buitenbeter.

- **Sturen op de afhandeling.** *AanvraagOfMelding* heeft er vier attributen bij: de datum van de eerste reactie
  (*datumEersteReactie*), een indicatie voor hoge prioriteit (*indicatieHogePrioriteit*), de normtijd voor
  afhandeling (*datumNormAfhandeling*) en het resultaat (*resultaat*). Ook zijn er twee relaties bij: de behandelaar
  (een *Medewerker*) en het behandelend team (een *OrganisatorischeEenheid*). Deze gegevens gelden voor alle
  aanvragen en meldingen, niet alleen voor de MOR.
- **De melding zelf.** *MOR-AanvraagOfMelding* krijgt het adres van de locatie (*adres*, een *Adresaanduiding*), de
  datum waarop de behandeling is ingepland (*datumIngepland*) en of de melding anoniem is gedaan
  (*indicatieAnoniem*).
- **Vindbaar.** De domeinpagina Dienstverlening beschrijft de MOR nu, met het diagram *MOR 2.0*.

De technische sleutels uit het voorstel zijn relaties geworden, ja/nee-velden een *indicatie…* van het type Boolean
en tijdstippen een *datum…* van het type DateTime.

### Samenwerkomgeving

Het proposal van de gemeente 's-Hertogenbosch, na de openbare consultatie van mei en juni 2026. Nieuw is Model
Samenwerkomgeving onder Interne Organisatie, met 16 objecttypen, de enumeratie *Teamrol*, 21 relaties en een eigen
diagram. Een lid van een team is een *Teamlid* met een relatie naar *Medewerker*; zijn rol staat in
*Teamlidmaatschap*. Er is een nieuwe domeinpagina Samenwerkomgeving.

### Financiën: kostenverdeling, RGS en inkooporderregels

- **Kostenverdeling (POHV).** Uit de memo *Domein Financiën in POHV en GGM* (Invest-NL), na de RFC-consultatie van
  februari 2026. Nieuw in Model Financien: *Verbijzonderingsoort*, *Verbijzondering*, *Verdeelsleutel*,
  *Verdeelkenmerk* en *Verdeelregel*, met zes relaties. *Kostenplaats* krijgt *indicatieHulpkostenplaats*, en
  *Mutatie* een nieuwe definitie. Nieuw diagram *Financien Kostenverdeling*.
- **RGS.** Nieuw objecttype *Referentiegrootboekrekening* met zes attributen. Een *Hoofdrekening* is van een soort
  uit het Referentiegrootboekschema (relatie *is van soort*), volgens het advies van de expertgroep van 4 februari
  2026.
- **Inkooporderregels.** Het proposal van Rotterdam, na de openbare consultatie tot 13 juni 2026. Nieuw objecttype
  *Inkooporderregel* met elf attributen. Een *Inkooporder* heeft een of meer regels; een regel wordt geschreven op
  een *Hoofdrekening* en een *Kostenplaats*, en een *Factuurregel* verwijst naar de inkooporderregel.

De domeinpagina Financiën is aangevuld.

### Vergunningen: zaak en leges

De leges bij een vergunning lopen nu via de algemene heffingen. De losse klassen *Grondslag*, *Kosten*,
*Leges_Grondslag*, *Vordering* en *Vorderingregel* in Model VTH zijn vervallen.

- *Heffinggrondslag* krijgt onder meer het tarief, de eenheid en het artikel uit de verordening.
- *Heffing* krijgt het opgegeven en het vastgestelde aantal, en wordt in rekening gebracht op een *Factuurregel*.
- *Heffingsverordening* krijgt de begin- en einddatum van geldigheid; de enumeratie *Heffingsoort* twee waarden.
- *Factuur* krijgt de factuurstatus en de datums waarop de factuur is geaccordeerd en geëxporteerd.
- Het attribuut *cocumentBeschrijving* van *Document* heet nu *documentBeschrijving*.

### HR: aanstelling, inzet en verzuim

Het wijzigingsvoorstel voor Model HR (versie 0.5). Het voegt de uitbreiding voor het Verzuimportaal (VNG
Risicobeheer) samen met de aanpassingen uit de verkenning voor Venster voor Bedrijfsvoering.

- *Dienstverband* heet nu *Arbeidsovereenkomst* en is een subtype van het nieuwe *Aanstellingscontract*. Daarnaast
  zijn er *Inhuurovereenkomst*, *OverigeAanstelling*, *Looncomponent* en *Opleidingsbudget*.
- *Verzuimsoort* en *Verlofsoort* zijn geen objecttypen meer, maar enumeraties. Model HR heeft veertien
  enumeraties, met een definitie per waarde.
- Kenmerken met gecorrigeerde datatypen en kardinaliteiten, en een definitie en toelichting bij elk kenmerk.
- Nieuwe relaties, ook naar *Leverancier* en *Contract* in Model Inkoop. Nieuw diagram *Aanstelling en inzet*.

### Zwembaden

Het proposal van VNG Realisatie. *Zwembad* staat in Model Sport, met *Gebruik*, *Gebruikstype*, *Rooster*,
*Roosteractiviteit* en *Afnemer*. *Afnemer* is een *Rechtspersoon*; een *Rooster* hoort bij een
*OrganisatorischeEenheid*. Het gebouw is een *Zwembadgebouw* uit IMBOR 2025. De oudere objecttypen van Model Sport
volgen nu ook MIM.

## Opgeloste issues

- [#36](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/issues/36) Definitie van Huisvestingsoort
  gecorrigeerd.
- [#37](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/issues/37) Domeinbeschrijving Inkomen
  gecorrigeerd.
- [#13](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/issues/13) De definitie van *Kunstwerk*
  verwijst naar de begrippen van Geonovum; *Kwaliteitscatalogus Openbare Ruimte* verwijst naar de editie 2023 van
  CROW.
- [#49](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/issues/49) De enumeratie *Eenheid* in Model
  Jeugd en Wmo Generiek volgt de codes van iWmo, met de nieuwe waarde 84 *Stuks (inspanning)*.
- [#50](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/issues/50) In Model BAG is *Nummeraanduiding*
  niet meer abstract; *AdresseerbaarObject* is dat nu wel.
- [#53](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/issues/53) Kleine correcties: typefouten
  (Netwerkcomponent, Flexibiliteit, Institutioneel Huishouden), *Oplossingssoort* verwijst naar de juiste
  enumeratie, één spelling per tagged value, geen stereotype meer op boundaries, en enumeraties die zo heetten als
  een klasse heten nu *Enum…*.
- [#57](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/issues/57) Model Werk: *Bemiddelingstraject*
  heet nu *Bemiddelingsactiviteit*; de dubbele klasse zonder relaties is verwijderd. De domeinpagina Werk beschrijft
  het model zoals het is.
- [#59](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/issues/59) Verkeerde datatypen gecorrigeerd
  (zie *MIM als basis*).

## Opgeschoond

- **GUID's.** 2.108 GUID's hadden een teken te weinig, en 787 attributen hadden geen GUID. Dat gaf problemen bij
  het inlezen van de XMI, bijvoorbeeld in BiZZdesign. De GUID's zijn hersteld en elk attribuut heeft er nu een.
- **Definities.** 20 definities zijn verbeterd. Een deel was gekopieerd van een ander begrip: Provincie had de tekst
  van Land, Valuta die van Nationaliteit, Activiteit en Programma bij Musea kwamen uit de Omgevingswet en uit
  projectmanagement, en Inspectie ging over een boezemkade. Andere zeiden te weinig, zoals Pensioen, Vakantiegeld,
  Loonbeslag, Dakloosheid en MJOP. Daarbij is *BinnenlandsAdres.huisletter* een CharacterString geworden, en heet
  *Gebied.datumBeginGeldigheidBuurt* (Kern RSGB) nu *datumBeginGeldigheidGebied*.
- **Lege klassen.** *Kwaliteitskenmerken*, *Onderhoud*, *Taak* en *Verkeerslicht* in Model Beheer Openbare Ruimte
  hadden geen attributen, relaties of diagrammen. Ze zijn vervallen.
- **GEMMA.** De GEMMA-gegevens bij objecttypen en relaties (naam, type, definitie, URL) komen uit de
  GEMMA-GGM-uitwisseling van VNG, stand 16 december 2026: 491 objecttypen en 743 relaties. Daarbij zijn 1.365
  lege waarden ('nan') uit een eerdere uitwisseling opgeruimd.
- **Enumeraties.** 40 dubbele waarden in zes enumeraties zijn samengevoegd.
- **Tekens.** 154 teksten met verkeerd gecodeerde tekens (zoals Ã© in plaats van é) zijn hersteld.
- **Tagged values.** In 1.960 tagged values stonden resten van eerdere exports (*#NOTES#*) en tot dertien keer
  dezelfde tekst. Die zijn opgeschoond.

## Linked Data

In v2.5 was er één conceptbestand. Nu staan alle bestanden in de map
[`linked data`](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/tree/master/v3.0.0/linked%20data):

- `Gemeentelijk Gegevensmodel Linked Data.ttl`: het hele model als ontologie (RDFS/OWL), met de metagegevens volgens
  MIM 1.2. Enumeratiewaarden zijn ook SKOS-begrippen.
- `Gemeentelijk Gegevensmodel Linked Data-shapes.ttl`: de SHACL-shapes waarmee je data aan het model toetst.
- Per diagram een deelmodel (139), bijvoorbeeld `kern/bag/onderzoek.ttl`.

Elk objecttype, attribuut en elke waarde heeft een eigen IRI die je kunt opvragen, bijvoorbeeld
<https://lod.gemeentelijkgegevensmodel.nl/kern/bag/pand>. De IRI's volgen de indeling in domeinen en modellen. Op
[lod.gemeentelijkgegevensmodel.nl](https://lod.gemeentelijkgegevensmodel.nl) bekijk je het model in de browser en
bevraag je het met SPARQL.

**Koppelingen met andere linked data.** 116 objecttypen verwijzen naar hetzelfde begrip elders, met 126
koppelingen: met `owl:equivalentClass` naar klassen in de BAG, de BRK, NEN 3610 en de Stelselcatalogus, en met
`skos:exactMatch` naar begrippen in Wikidata, de Omgevingswet en de thesauri van de Rijksdienst voor het
Cultureel Erfgoed. De objecttypen en enumeraties uit IMBOR verwijzen bovendien naar hun tegenhanger in IMBOR 2025
van CROW. De koppelingen staan als tag in het EA-model en komen zo in de ontologie en in de deelmodellen. De
LOD-browser toont ze bij elk objecttype onder *Zelfde begrip in*.

## Documentatie

- De definitiepagina's zijn opnieuw gegenereerd uit het model. Elke enumeratie staat er precies één keer in, ook
  enumeraties in een pakket zonder objecttypen.
- De kenmerkentabel van elk objecttype en elke enumeratie toont de koppelingen met andere linked data
  (*owl:equivalentClass* en *skos:exactMatch*), als link naar het begrip bij de bron.
- Nieuwe of herschreven domeinpagina's: Samenwerkomgeving, Financiën, Werk, Inkomen, de MOR bij Dienstverlening,
  HR, Sport (zwembaden), VTH, Openbare ruimte (IMBOR 2025), Mobiliteit en Vroegsignalering. Nieuw is de pagina
  Jeugdbescherming en reclassering. Alle diagramafbeeldingen zijn opnieuw uit EA geëxporteerd, en ook de diagrammen
  die nog op geen pagina stonden, zijn nu beschreven.
- De Engelse pagina's volgen de Nederlandse; Samenwerkomgeving en Jeugdbescherming en reclassering zijn nieuw.
- De XMI 2.1 is opnieuw uit EA geëxporteerd en bevat alle wijzigingen van deze release.
- De installatiepagina heeft een sectie Linked Data.
- De Excel-specificatie is opnieuw gegenereerd.
- De pagina over generatie verwijst weer naar de juiste map met DDL's en noemt de JSON-schema's.
- De DDL's zijn opnieuw gegenereerd: 584 bestanden, per diagram (146) voor MySQL, MSSQL, Oracle en PostgreSQL. Per diagram
  is er nu ook een JSON Schema, in een eigen map `jsonschema`.

## Vertalingen

Het model is vertaald naar het Engels, Frans, Duits, Noors (Bokmål), Pools en, nieuw, Zweeds. De vertalingen staan
in [`translations/ggm.i18n.json`](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/tree/master/v3.0.0/translations),
en per taal is er een vertaald EA-bestand. Het zijn machinale vertalingen (Microsoft Translator, via crunch_uml), dus
controleer ze voordat je ze gebruikt. Codes en getallen, zoals de codes van enumeratiewaarden, blijven onvertaald.

## Pijplijn

De documentatie, de Excel-specificatie, de Linked Data en de vertalingen komen nu rechtstreeks uit het EA-bestand
(.qea), met [crunch_uml](https://github.com/brienen/crunch_uml) 0.8.12. De XMI is alleen nog een download. Twee runs
na elkaar geven dezelfde uitvoer, dus de verschillen tussen versies zijn echte wijzigingen. Alle wijzigingen ten
opzichte van v2.5.1, tot op het niveau van attributen en enumeratiewaarden, staan in
[`GGM_Changes.md`](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/blob/master/v3.0.0/GGM_Changes.md).

## Bekende beperkingen

- **IMBOR 2025: geen functies en informatieobjecten.** Relaties naar functies (*voert uit*, 741) en naar
  informatieobjecten (*is beschreven door*, 66) zijn niet overgenomen. Dat geldt ook voor 78 relaties waarvan één
  kant geen beheerobject is, zoals *Lozingspunt* en *Perceelaansluitpunt*.
- **IMBOR 2025: put en afdekking.** Het attribuut *typeAfdekking* van *Put* heeft geen opvolger. IMBOR 2025 kent geen
  relatie tussen een put en zijn afdekking. De samenhang zit alleen in een functie: *Putdeksel voert uit Afdekken
  put*.
- **IMBOR 2025: type fundering.** In IMBOR 2025 is het type fundering een attribuut van *Fundering* (*type
  funderingsconstructie*). *Bouwwerk*, *Kunstwerk* en hun subtypen, zoals *Kademuur* en *Overbrugging*, komen daar
  via *heeft deel Fundering*. Voor *Kast* kent IMBOR 2025 geen fundering: het GGM heeft daar geen plek meer voor het
  type fundering van een kast.
- **IMBOR 2025: geen definities bij de relaties.** IMBOR 2025 geeft zijn relaties geen definitie, dus de
  associaties hebben die ook niet.
- **LOD-browser: alleen wat op een diagram staat.** De LOD-browser toont de deelmodellen, één per diagram. Een
  objecttype of enumeratie die op geen enkel diagram staat, heeft daar (nog) geen pagina: dat geldt voor 582 van de
  1.412 objecttypen en 475 van de 838 enumeraties, vooral in IMBOR 2025. Ze staan wel in de documentatie en in het
  Turtle-bestand met de hele ontologie, net als hun koppelingen met IMBOR en GWSW.
- **Open issues.** Nog niet opgelost:
  [#19](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/issues/19) (plaats van Omgevingswet),
  [#38](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/issues/38) (dubbele objecttypen in Archief en
  BAG), [#39](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/issues/39) (GEMMA-export automatisch
  inlezen), [#51](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/issues/51) (codegeneratietemplate)
  en [#54](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/issues/54) (datum geldigheid verblijfsadres
  in RSGB).
