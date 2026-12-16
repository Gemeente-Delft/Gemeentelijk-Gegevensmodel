# Openbare ruimte

## Basisobjecttypes

### Standaarden

In de uitwerking van de openbare ruimte komt een aantal landelijke en internationale gegevensstandaarden samen, die niet naadloos op elkaar aansluiten:

1. [GML 3.2.1. (Geography Markup Language)](https://www.geonovum.nl/geo-standaarden/geography-markup-language-gml/gml-encoding-standard-321), GML beschrijft hoe geografische locaties, lijnen, vlakken en combinaties daartussen vastgelegd en uitgewisseld dienen te worden. GML 3.2.1 is gestandaardiseerd bij het OGC en, daar OGC en ISO met elkaar samenwerken, tevens gestandaardiseerd als ISO 19136:2007. De ISO variant is opgenomen als nationale standaard in de Pas-toe-of-leg-uit-lijst van het Forum Standaardisatie.
2. [NEN3610: 2011 (Basismodel geo-informatie)](https://www.geonovum.nl/geo-standaarden/nen-3610-basismodel-voor-informatiemodellen). Het Basismodel geo-informatie. Het bevat de termen, definities, relaties en algemene regels voor de uitwisseling van informatie over ruimtelijke objecteninformatiemodellen). De standaard NEN3610 staat op de Pas-toe-of-leg-uit-lijst van het Forum Standaardisatie.
3. [IMBGT/IMGeo versie 2.1.1: (Informatiemodel Basisregistratie grootschalige Topografie/ Informatiemodel Geo)](https://www.geonovum.nl/geo-standaarden/bgt-imgeo/gegevenscatalogus-imgeo-versie-211). De kern van dit model (BGT) definieert informatie zoals die via de BGT beschikbaar is, en als basis/ondergrond dient voor de overige modellen. 
4. [IMBAG versie 0.99: (Gegevenscatalogus Basisregistratie Adressen en Gebouwen)](https://www.geonovum.nl/geo-standaarden/informatiemodellen-nen3610-familie/gegevenscatalogus-basisregistratie-adressen-en). De Basisregistraties Adressen en Gebouwen (BAG) bevatten gegevens van alle adressen en gebouwen in Nederland. In de Gegevenscatalogus BAG zijn de afspraken vastgelegd om digitale uitwisseling mogelijk te maken. Het informatiemodel voor de BAG is geënt op de principes van NEN3610. 
5. [RSGB 3.0](https://www.gemmaonline.nl/index.php/RSGB_3.0_in_ontwikkeling): Het Referentiemodel Stelsel van Gemeentelijke Basisgegevens is de semantische standaard voor gemeentelijke basisgegevens. Het RSGB specificeert de basis- en kerngegevens waaraan gemeentebreed behoefte is.
6. [IMBOR 2025 (Informatiemodel Beheer Openbare Ruimte)](https://www.crow.nl/thema-s/management-openbare-ruimte/imbor): In het IMBOR van CROW zijn landelijke afspraken gemaakt over de objectgegevens voor het beheer van de openbare ruimte. Het GGM volgt sinds versie 3.0.0 IMBOR 2025. IMBOR 2025 is gebaseerd op NEN 2660 en NEN 3610:2022.

Het GGM maakt zoveel mogelijk gebruik van deze standaarden. Ook is er een aantal objecttypen die (nog) niet in deze modellen voorkomen, zoals het [IMKL (Informatiemodel kabels en leidingen)](https://www.geonovum.nl/geo-standaarden/informatiemodellen-nen3610-familie/informatiemodel-kabels-en-leidingen-imkl), [IMWV (Informatiemodel Wegen en verkeer)](https://www.crow.nl/thema-s/wegontwerp/imwv-informatiemodel-wegen-en-verkeer) en het [IMWA (Informatiemodel Water)](http://www.aquo.nl/over-aquo/aquo-onderdelen/aquo-modellen/imwa/). In de figuur hierna is te zien hoe de samenhang van deze standaarden in het Gemeentelijk Gegevensmodel is uitgewerkt.

![Samenhang Ruimtelijke Standaarden][samenhangRuimtelijkeStandaarden]

### Geo-objecten
Geo-objecten zijn objecttypes die informatie bevatten over objecten in de ruimte, en hoe deze afgebeeld kunnen worden. In IMGeo en het RSGB zijn Geo-objecttypes opgenomen. De RSGB 3.0 bevat weinig tot geen informatie over het beheer van de objecten in de openbare ruimte, dit is opgenomen in IMBOR. 
Het gemeentelijk gegevensmodel bouwt voort op de RSGB en vult aan met andere standaarden als deze niet in de RSGB zijn opgenomen. Als er geen standaard is wordt het gemeentelijk gegevensmodel aangevuld met nieuwe objecttypen. Om aansluiting met de overige ruimtelijke standaarden te houden worden GML en NEN3610 toegepast.

Er is gekozen voor RSGB versie 3.0 (nog in concept), omdat daar IMGeo en IMBAG in is verwerkt. Daaraan is een generiek nieuw objecttype toegevoegd, dat niet in RSGB 3.0 is opgenomen: ‘IMGeo-object’. Tot versie 3.0.0 heette dit objecttype ‘Geo-Object’; de nieuwe naam voorkomt verwarring met ‘Geo-object’ uit IMBOR 2025. De benodigde onderdelen uit RSGB 3.0 zijn toegevoegd aan het model _Kern_.

![Geo-objecten uit RSGB][geoObjectenUitRSGB]

In voorgaand figuur is te zien hoe alle Geo-objecten uit de RSGB zijn afgeleid van het objecttype ‘IMGeo-object’, en hoe dit verwijst naar het objecttype ‘Beheerobject’ in Model IMBOR. De getoonde objecttypen zijn allemaal overgenomen uit IMGeo, waardoor de aansluiting is gemaakt met de BGT. Niet ieder Geo-object wordt door de gemeente beheerd, maar een beheerobject is altijd verbonden met één ‘IMGeo-object’.

In RSGB 3.0 zijn de volgende objecttypen niet overgenomen uit IMGeo: Bak, Bord, Bouwwerk, Installatie, Kast, Mast, OverigeConstructie, Paal, Put, RegistratiefGebied, Sensor, Straatmeubilair, Waterinrichtingselement, Weginrichtingselement. Hier hebben de ontwerpers en goedkeurders van RSGB 3.0 voor gekozen omdat men vond dat deze geen volwaardige representatie ‘verdienden’. Hiervoor in de plaatse is het generieke objecttype ‘Inrichtingselement’ aan het RSGB toegevoegd. Al deze objecttypes dienen te worden gezien als ‘Inrichtingselement’.

### Beheerobjecten

Beheerobjecten zijn objecttypes uit de openbare ruimte met hun beheeraspecten, dit in tegenstelling tot de Geo-objecten die iets zeggen over het afbeelden van objecten op een kaart. Denk aan een boom, een bank, een speeltoestel of een kademuur. Sinds versie 3.0.0 komen de beheerobjecten uit IMBOR 2025 van CROW. Ze staan in _Model IMBOR_, onder Beheer Openbare Ruimte › Model Basis IMBOR.

![Beheerobjecten][beheerobjecten]

In voorgaande figuur zijn de hoofdobjecten te zien. Alle beheerobjecten zijn afgeleid van ‘Geo-object’ uit IMBOR 2025, met de objecttypen erboven: ‘Object’, ‘FysiekObject’, ‘ReëelObject’ en ‘RuimtelijkGebied’. Onder de hoofdobjecten, zoals ‘Constructie’, ‘Kunstwerk’, ‘Groenobject’ en ‘Vegetatieobject’, hangen de concrete beheerobjecten, zoals ‘Boom’, ‘Bank’, ‘Afvalbak’, ‘Speeltoestel’, ‘Kademuur’ en ‘Bergingsbassin’. Model IMBOR telt ongeveer 560 objecttypen; het voert te ver om deze hier allemaal op te nemen.

Het GGM neemt IMBOR 2025 op een paar punten niet één-op-één over:

* **Soorten in plaats van objecttypen.** Een objecttype uit IMBOR zonder eigen attributen is in het GGM geen eigen objecttype, maar een waarde van het attribuut ‘soort’ van het objecttype erboven. Zo is ‘Spoelvoorziening’ een soort ‘Constructieonderdeel’.
* **Beheerobject.** Ieder beheerobject is ook een ‘Beheerobject’ (generalisatie ‘Geo-object’ → ‘Beheerobject’). Zo erft ieder beheerobject de beheergegevens, zoals beheergebied, onderhoudsplichtige, type beheerder, type eigenaar en garantieperiode. IMBOR 2025 kent ‘Beheerobject’ niet; het GGM houdt het, omdat het de beheerobjecten verbindt met de objecten uit IMGeo.
* **Eigen objecttypen.** Negen objecttypen zonder tegenhanger in IMBOR 2025 blijven, zoals ‘Brug’, ‘Verlichtingsobject’ en ‘Waterobject’. Ze hangen onder ‘Geo-object’; ‘Brug’ is een subtype van ‘Overbrugging’.
* **Relaties.** De samenhang tussen beheerobjecten legt IMBOR 2025 vast in relaties als _heeft deel_, _bevat_, _is verbonden met_ en _is onderdeel van_. Het GGM neemt er 426 over. Zo heeft een ‘Bergingsbassin’ als deel een ‘Constructieonderdeel’ van de soort ‘Spoelvoorziening’.

Hoe het GGM IMBOR 2025 overneemt, en hoe je een relatie uit IMBOR 2025 in het GGM terugvindt, staat in de cookbook op de pagina [IMBOR 2025 in het GGM](../cookbook/imbor.md). De definities van alle beheerobjecten staan in [Model IMBOR](../definities/definitie_Model IMBOR.md).

### Beheerobjecten vs Geo-objecten

In de volgende figuur is de verhouding tussen de Geo-objecten en de beheerobjecten te zien.

![IMGeo vs IMBOR][imgeovsimbor]

Er zijn twee perspectieven van een boom afgebeeld. In het BGT/IMGeo (RSGB 3.0) domein is een boom een ‘Vegetatieobject’, met attributen die te maken hebben met het op de juiste plek kunnen afbeelden van de boom. In het beheerdeel is het een ‘Boom’ uit IMBOR 2025, met de gegevens die nodig zijn om de boom te kunnen beheren, zoals hoogte, soort en plantjaar. In de volgende figuur staan het objecttype uit IMGeo en het beheerobject naast elkaar.

![Objecttypen IMGeo vs IMBOR][imborvsimgeoobjecttypen]

## Objecttypes en Gemeentelijke Informatie

### Schouwen en meldingen

Onderhoud aan de beheerobjecten wordt uitgevoerd door middel van schouwen. Hiervoor kent het Gemeentelijk Gegevensmodel een aantal objecttypen naast de beheerobjecten. Deze zijn uitgewerkt in de volgende figuur.

Een ‘Schouwronde’ kan meerdere meldingen hebben. Ieder van die meldingen heeft betrekking op een ‘beheerobject’, en beheerobjecten hebben een ‘logboek’ waar de meldingen in worden vastgelegd. Een ‘melding’ heeft een melder en een leverancier die de melding gaat verhelpen. 
Er zijn verschillende soorten meldingen:

1. CROW-melding, volgens de CROW-systematiek.
2. Melding Ongeval, alleen bij speeltoestellen waar ongevallen per speeltoestel bijgehouden moeten worden.
3. Storing, meldingen bij verkeerslichten en straatverlichting, waar storingen in het systeem zelf zichtbaar worden en verholpen worden door een leverancier.
4. Inspecties, worden door een inspecteur gedaan en als zodanig gemeld.
5. Acties, dit zijn geplande onderhoudsacties.

Meldingen die inwoners doen over de openbare ruimte, bijvoorbeeld via een meldapp, staan niet hier maar bij [Dienstverlening](dienstverlening.md), als ‘MOR-AanvraagOfMelding’.

![Schouwrondes beheerobjecten][schouwrondesbeheerobjecten]

Schouwrondes worden uitgevoerd binnen arealen, die vallen binnen 1 of meer wijken of buurten.

![Schouwrondes in arealen][schouwrondesInArealen]

### Opbrekingen

Voor geplande opbrekingen wordt een ‘MOOR-melding’ gedaan (Melding Opbreking Openbare Ruimte). Deze ‘MOOR-melding’ wordt gedaan door de ‘Uitvoerder’ van de graafwerkzaamheden. Een ‘Uitvoerder’ kan een ‘Leverancier’ zijn of een ‘Grondbeheerder’, beiden een ‘Rechtspersoon’.
Een aangevraagde ‘Omgevingsvergunning’ kan meerdere MOOR-meldingen verplichten. Nadat de graafwerkzaamheden zijn uitgevoerd wordt een inspectie gedaan voor een ‘Medewerker’ van de gemeente, waarvan een ‘proces verbaal’ wordt opgemaakt. Dit ‘proces verbaal’ is vastgelegd in een ‘Document’.

![Melding Graafwerkzaamheden][meldingGraafwerkzaamheden]

### Woningbouwprojecten

Het woningbouwproject die in het kader van gebiedsbeheer worden uitgevoerd worden los geadministreerd. Woningbouwprojecten kunnen binnen een ‘Programma’ vallen. Ieder ‘woningbouwproject’ levert een aantal woningen op. Deze woningen zijn 1 van 3 soorten: koopwoningen, huurwoningen of studentenwoningen. Een ‘Woningbouwproject’ heeft een of meer projectontwikkelaars en kan een ‘projectleider’ hebben.

![Woningbouwprojecten][woningbouwprojecten]

Energielabels en oppervlakten van woningen zijn volgens vooraf gedefinieerde lijsten/enumeraties.

## Basisregistraties

### BAG (Basisregistratie, Adressen en Gebouwen)

Het IMBAG (Informatiemodel basisregistratie, adressen en gebouwen) is overgenomen in RSGB 3.0. Om deze reden zijn de objecttypes hiervoor ontleend aan het RSGB 3.0.

Het betreft allemaal objecttypen die vanuit de BAG adresseerbaar zijn, en dus een BAG-identificatie hebben. Ook hebben alle objecten een reëel adres met postcode en huisnummer. Met het meest generieke objecttype ‘Adresseerbaar Object Aanduiding ’ dat alle onderliggende objecttypen een reëel adres geeft, daaronder twee generieke objecttypes: ‘Nummeraanduiding’ en ‘Overig Adresseerbaar object aanduiding’, waarmee alle objecttypes een BAG-id meekrijgen. Zie hiervoor de volgende Figuur.

![Adresseerbare objecten][adresseerbareObjecten]

In de volgende figuur zijn alle BAG-objecttypes in samenhang afgebeeld: de drie generieke objecttypes en de vijf concrete objecttypes. 

![Adressen, gebouwen en terreinen][ruimteAdressenEnGebouwenEnTerreinen]

Alle vijf concrete objecttypes zijn werkelijke adresseerbare objecten die in de BAG terug te vinden zijn. Allemaal “door het bevoegde gemeentelijke orgaan als zodanig formeel aangewezen”.

**Ligplaats**: plaats in het water al dan niet aangevuld met een op de oever aanwezig terrein of een gedeelte daarvan, die bestemd is voor het permanent afmeren van een voor woon-, bedrijfsmatige of recreatieve doeleinden geschikt vaartuig.

**Standplaats**: terrein of gedeelte daarvan dat bestemd is voor het permanent plaatsen van een niet direct en niet duurzaam met de aarde verbonden en voor woon -, bedrijfsmatige, of recreatieve doeleinden geschikte ruimte.

**Verblijfsobject**: de kleinste binnen één of meer panden gelegen en voor woon-, bedrijfsmatige, of recreatieve doeleinden geschikte eenheid van gebruik die ontsloten wordt via een eigen afsluitbare toegang vanaf de openbare weg, een erf of een gedeelde verkeersruimte, onderwerp kan zijn van goederenrechtelijke rechtshandelingen en in functioneel opzicht zelfstandig is.

**Overig Gebouwd object**: de kleinste eenheid van gebruik, geen verblijfsobject zijnde, binnen een bij de totstandkoming functioneel en bouwkundig constructief zelfstandige eenheid die direct en duurzaam met de aarde is verbonden.

**Overig benoemd terrein**: onbebouwd terrein of een gedeelte daarvan, geen standplaats of gedeelte van een ligplaats zijnde, dat bestemd is voor het gedurende langere tijd verrichten van een maatschappelijke activiteit.

### Kadastrale objecten en beperkingen 

Kadastrale objecten worden gebruikt voor het toepassen van een zakelijk recht op een object. In de RSGB 3.0 kan een perceel of een appartementsrecht zijn. Een zakelijk recht kan zijn: eigendomsrecht, mede-eigendom, appartementsrecht, recht van vruchtgebruik, recht van gebruik en recht van bewoning, erfdienstbaarheden, erfpacht en recht van opstal. Dit zakelijk recht kan een natuurlijk persoon als rechthebbende/subject hebben of een niet-natuurlijk persoon. 
In de volgende figuur is uitgewerkt hoe een ‘Zakelijk recht’ rust op een ‘Kadastrale Onroerende Zaak’. Zo’n ‘Kadastrale Onroerende Zaak’ kan van het soort ‘Kadastraal Perceel’ zijn of een ‘Appartementsrecht’, of het kan generiek blijven. Een publiek rechtelijke beperking uit de WKPB  wordt gevestigd via een ‘Kadastrale onroerende zaak aantekening’.
De verbinding met adresseerbare objecten uit de BAG wordt gelegd via de relatie met het meest generieke type ‘Benoemd Object’. Een ‘Rechtspersoon’ (natuurlijk persoon of bedrijf) heeft een ‘zakelijk recht’ en kan zo bijvoorbeeld het eigendom van een perceel hebben.

![Kadastrale objecten en beperkingen][kadastraleObjectenEnBeperkingen]

Een ‘Kadastrale Mutatie’ kan het vestigen of wijzigen van een zakelijk recht tot gevolg hebben (bijv. eigendomsoverdracht). Een mutatie heeft altijd betrekking op één of meer ‘Kadastrale onroerende zaken’, bij verkoop is het bijv. 1 ‘Kadastrale onroerende zaak’, maar bij splitsing twee of meer.

[imgeovsimbor]: image/IMGeoVSIMBOR.png "IMGeo vs IMBOR"
[samenhangRuimtelijkeStandaarden]: image/SamenhangRuimtelijkeStandaarden.png "Samenhang Ruimtelijke Standaarden"
[geoObjectenUitRSGB]: image/EAID_4896574A_C4DD_4b27_A3B9_4481F4B29CCB.jpg "Geo-objecten uit RSGB"
[beheerobjecten]: image/EAID_E3EBD7A0_35C4_4bf4_BD01_6D97AD0B8BF3.jpg "Beheerobjecten"
[imborvsimgeoobjecttypen]: image/EAID_B832F543_BBE3_421e_B76D_561E53237684.jpg "Objecttypen IMGeo vs IMBOR"
[schouwrondesbeheerobjecten]: image/EAID_F9907E9B_BD04_439e_A0A9_C6E7BA7F6623.jpg "Schouwrondes beheerobjecten"
[schouwrondesInArealen]: image/EAID_8BE01DD9_B915_4291_B190_AB69D0252391.jpg "Schouwrondes in arealen"
[meldingGraafwerkzaamheden]: image/EAID_1D1CC6D9_472B_4f91_8096_0260E27F641C.jpg "Melding Graafwerkzaamheden"
[woningbouwprojecten]: image/EAID_5B2022A2_1DAB_476d_BBCD_CD27F56F169F.jpg "Woningbouwprojecten"
[adresseerbareObjecten]: image/EAID_1279615F_663B_4c7f_BDF3_CD1DA37A87BC.jpg "Adreseerbare objecten"
[ruimteAdressenEnGebouwenEnTerreinen]: image/EAID_7561B00D_273B_425a_B2FE_1C3AE499ED2E.jpg "Adressen, gebouwen en terreinen"
[kadastraleObjectenEnBeperkingen]: image/EAID_F9683FD0_4AA1_40c0_A132_4EA8F639B371.jpg "Kadastrale objecten en beperkingen"

