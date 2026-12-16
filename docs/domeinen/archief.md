# Archief

Hierna de verschillende entiteiten die betrokken zijn in het archief uitgewerkt.

![Gegevensdefinities Archief][archiefGegevensdefinities]

De centrale entiteit binnen Atlantis en TMS is ‘Archiefstuk’. Archiefstukken verwijzen naar documenten en andere zaken die fysiek in het archief zijn opgeslagen. Archiefstukken zijn terug te vinden op een ‘Vindplaats’ die altijd bestaat uit een ‘Depot’, een ‘Stelling’ binnen dat depot, en daarbinnen direct op een ‘Plank’ of in een ‘Kast’ en daarbinnen op een ‘Plank’. Allen met een eigen nummer, waardoor het archiefstuk is te traceren.
Een ‘Archiefstuk’ is afgeleid van een ‘Document’ uit de RGBZ, zodat het alle kenmerken van ‘Document’ ook heeft. Zo is eenduidigheid tussen documenten binnen processen van de gemeente en te archiveren documenten gewaarborgd. Aanvullend heeft een ‘Archiefstuk’ een ‘Uitgever’, en heeft een ‘Archief’ een ‘Rechthebbende’; beide zijn afgeleid van persoonstypen uit de RSGB (zie hiervoor de volgende figuur).
Het entiteit ‘Document’ uit de RGBZ heeft attributen uit de Dublin Core , die nodig zijn voor het correct kunnen archiveren van documenten.
Archiefstukken zijn onderdeel van een ‘Archief’ en stammen uit een bepaalde ‘Periode’.

![Archief en bezoekers][archiefEnBezoekers]

In de voorgaande figuur is uitgewerkt dat bezoekers aanvragen kunnen doen en bezoeken kunnen afleggen.

![Archief, personen en documenten][archiefPersonenEnDocumenten]

In voorgaande figuur is uitgewerkt dat uitgevers en rechthebbenden zijn afgeleid van het Kern RSGB-type ‘Rechtspersoon’. Het kunnen immers natuurlijke en niet natuurlijke personen zijn. Bezoekers zijn altijd natuurlijke personen en om die reden afgeleid van het Kern RSGB-type ‘NatuurlijkPersoon’. Een ‘Auteur’ is afgeleid van ‘Historisch Persoon’ uit [Generieke objecttypen Erfgoed](erfgoedgeneriek.md).
Aan het RGBZ-type ‘Document’ is een ‘Identificatiekenmerk’ toegevoegd, zodat verschillende soorten identificaties (zoals: URI, URI, Dot, ISBN) zijn ondersteund.
Archivering zal in de toekomst worden gedaan op basis van de Kern RGBZ-entiteit ‘Zaak’ en  verloopt dan via zaak.archiefnominatie. 

In de volgende figuur is uitgewerkt hoe archiefstukken zijn ingedeeld.

![Archief Model Indeling][archiefIndeling]

Een ‘Archiefstuk’ is onderdeel van precies één ‘Archief’: de bewaarplaats van belangrijke gegevens die zijn vastgelegd in documentvorm, en ook de verzameling van documenten die voor een bepaald doel zijn vervaardigd. Van een ‘Archief’ worden onder meer de naam, het archiefnummer en de openbaarheidsbeperking vastgelegd. Een ‘Archief’ valt binnen nul of meer archiefcategorieën (‘Archiefcategorie’): de typologie van een archief conform de landelijke indeling. Een ‘Archief’ kan een ‘Rechthebbende’ hebben.

Binnen een ‘Archief’ worden archiefstukken gegroepeerd in een ‘Indeling’. Een indeling is een van drie soorten: archiefvormer, hoofdstuk of serie. Een ‘Indeling’ hoort bij precies één ‘Archief’ en kan zelf binnen een andere indeling vallen. Een ‘Archiefstuk’ valt binnen ten hoogste één ‘Indeling’.

Zowel een ‘Archief’ als een ‘Archiefstuk’ stamt uit een of meer perioden (‘Periode’). Een ‘Archiefstuk’ kan daarnaast ordeningsschema’s hebben (‘Ordeningsschema’), om archief en collecties beter vindbaar en bruikbaar te maken, en een ‘Nadere Toegang’, die wordt beschreven door een of meer indexen (‘Index’), elk met een indexnaam en een indexwaarde.

[archiefGegevensdefinities]: image/EAID_59241C4B_FD65_484b_88E5_83189334A510.jpg "Gegevensdefinities Archief"
[archiefEnBezoekers]: image/EAID_8D468696_4B9D_40b4_92F0_3BED39502098.jpg "Archief en bezoekers"
[archiefPersonenEnDocumenten]: image/EAID_EF872947_BE6B_4af5_8221_2A6AA2A0D4B7.jpg "Archief, personen en documenten"
[archiefIndeling]: image/EAID_691E6481_68AC_4754_88F0_60D2877D1549.jpg "Archief Model Indeling"
