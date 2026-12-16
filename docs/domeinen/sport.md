# Sport

Om het sportbeleid op een goede manier in beeld te houden worden sportlocaties in de stad geadministreerd. Een ‘Sportlocatie’ kan een ‘Sportpark’ met meerdere velden zijn, of een ‘Binnenlocatie’. Met ‘Belijning’ wordt de soort belijning aangeduid op de locatie, denk hierbij aan: voetbal, handbal, basketbal. Locaties met verschillende belijning worden immers voor verschillende sporten gebruikt, en zijn niet zomaar door iedere sportvereniging te gebruiken. Een ‘belijning’ hoort dan ook bij een ‘Sport’. Alleen voor ‘Binnenlocaties’ worden ‘Sportmaterialen’ geadministreerd.

![Sportbeleid][sportbeleid]

‘Sportlocaties’ worden gebruikt door een ‘Sportvereniging’ en/of een ‘School’. Vaak worden de locaties door de school aan de sportvereniging verhuurd. Scholen en Sportverenigingen  zijn ‘Niet-natuurlijke Personen’. Een ‘Sportvereniging’ voert 1 of meer ‘Sporten’ uit.  

In de volgende figuur is de relatie van de sportobjecttypen te zien met de ‘Wijk’, de BAG en inspectierapporten. ‘Binnenlocaties’ bedienen een bepaalde ‘Wijk’, dit geldt niet voor de ‘Buitenlocaties’ de gemeentebreed bedienen. ‘Binnenlocaties’ zijn gevestigd in een ‘Verblijfsobject’, waarmee de relatie met de BAG is gelegd voor de ‘Binnenlocaties’. ‘Sportparken’ en ‘Velden’ liggen op een ‘Overig Benoemd Terrein’.

Inspectierapporten worden vastgelegd in een ‘Document’.

![Sportlocaties][sportlocaties]

## Zwembaden

In versie 3.0.0 is Model Sport uitgebreid met zwembaden en met het gebruik en de roosters van sportlocaties. Deze uitbreiding komt uit het proposal Zwembaden van VNG Realisatie (2026).

![Zwembaden][zwembaden]

Een ‘Zwembad’ is een kunstmatig aangelegd bassin met water dat bestemd is om in te zwemmen of te baden. Van een ‘Zwembad’ worden onder meer de soort, de afmetingen, de minimale en maximale diepte en het aantal banen vastgelegd, en of het een buitenbad is en of het een beweegbare bodem heeft. Een ‘Zwembad’ ligt op een ‘Sportlocatie’ en is onderdeel van een ‘Zwembadgebouw’. Het ‘Zwembadgebouw’ is een beheerobject uit IMBOR 2025, zie [Openbare ruimte](ruimteAlgemeen.md#beheerobjecten).

Het ‘Gebruik’ legt vast dat een ‘Afnemer’ een ‘Sportlocatie’ in een bepaalde periode gebruikt, volgens een ‘Gebruikstype’, zoals huur, gratis toegang, losse entree, een tienrittenkaart of een abonnement. Een ‘Afnemer’ is een ‘Rechtspersoon’: een natuurlijk persoon of bijvoorbeeld een school of vereniging. Het gebruik kan leiden tot een ‘Factuur’ uit het domein [Financiën](financien.md).

Een ‘Rooster’ beschrijft wat er in een bepaalde periode op een ‘Sportlocatie’ gepland is, en bestaat uit ‘Roosteractiviteiten’, zoals banenzwemmen, zwemles of een verenigingstraining, op een vast tijdstip of volgens een herhalingspatroon. Een ‘Rooster’ wordt onderhouden door een ‘OrganisatorischeEenheid’ van de gemeente.

‘Gebruik’, ‘Gebruikstype’, ‘Rooster’, ‘Roosteractiviteit’ en ‘Afnemer’ staan in Model Sport zelf en hangen aan ‘Sportlocatie’. Ze zijn zo ook bruikbaar voor andere sportlocaties dan zwembaden.

[sportbeleid]: image/EAID_25BCAA7D_6255_4f3a_8408_DF91881FE29F.jpg "Sportbeleid"
[sportlocaties]: image/EAID_BA23F316_FE48_49a8_A26D_9B1D14713F76.jpg "Sportlocaties"
[zwembaden]: image/EAID_5B708D19_E69C_49dd_A9AD_C0E58A573CC5.jpg "Zwembaden"
