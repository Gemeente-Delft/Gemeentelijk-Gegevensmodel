# Issue 59: verdachte datatypes (doorgevoerd, variant ggm)

*2026-12-02 16:21:48, script `tools/fixes/fix_issue_59.py` op `Gemeentelijk Gegevensmodel.qea`. Issue: https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/issues/59*

343 attributen (152 uit het issue en de analyse, 191 in groep 7): 336 gewijzigd, 7 ongewijzigd; 918 rijen in de .qea. Twijfelgevallen (⚑) zijn een keuze van de beheerder; het script volgt het voorstel in de kolom 'Wordt'.

## 1. Vrijwel zeker fout (uit het issue) (27)

Zoals in het issue voorgesteld. De datums die bij de MIM-omzetting Decimal 10,2 EUR werden (was Geldbedrag/bedrag) verliezen ook hun tags Lengte en Eenheid en de EA-velden Precision en Scale. Bedragen worden het GGM-datatype Bedrag (variant mim: Decimal 10,2 EUR). KvK-nummer krijgt lengte 8; het palet heeft geen KvK-type.

| Klasse | Attribuut | Pakket | Nu | Wordt | Status | Toelichting |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Betaalcomponent | Boekingsdatum | Model Terug- en invordering | Decimal (10,2) EUR | Date | gewijzigd |  |
| Correctie | Boekingsdatum | Model Terug- en invordering | Decimal (10,2) EUR | Date | gewijzigd |  |
| Gestopt betaald werk | Laatste salarisdatum | Reden aanvraag | CdRedenAanvraagWwafgewezen | Date | gewijzigd |  |
| Gestopt of verkocht eigen bedrijf | KvK-inschrijfnummer | Reden aanvraag | Date | CharacterString (8) | gewijzigd | zoals KVKnummer bij NietNatuurlijkPersoon en MaatschappelijkeActiviteit |
| Gestopt of verkocht eigen bedrijf | Verkoopbedrag | Reden aanvraag | Date | Bedrag (10,2) EUR | gewijzigd |  |
| Invorderingsbasis | Vaststeldatum aflossingscapaciteit | Model Terug- en invordering | Decimal (10,2) EUR | Date | gewijzigd |  |
| Invorderingsbasis | Vaststeldatum beslagvrije voet | Model Terug- en invordering | Decimal (10,2) EUR | Date | gewijzigd |  |
| Invorderingsbasis | Vaststeldatum invorderingsmogelijkheid | Model Terug- en invordering | Decimal (10,2) EUR | Date | gewijzigd |  |
| Krediethypotheek | Vestigingsdatum | Model Terug- en invordering | Decimal (10,2) EUR | Date | gewijzigd |  |
| Kwijtschelding | Boekingsdatum | Model Terug- en invordering | Decimal (10,2) EUR | Date | gewijzigd |  |
| Leveringscomponent | Einddatum | Model Diensten | Decimal (10,2) EUR | Date | gewijzigd |  |
| Leveringscomponent | Periode startdatum | Model Diensten | Decimal (10,2) EUR | Date | gewijzigd |  |
| Periodiek dienst Bijz. bijstand | Einddatum | Model Diensten | Decimal (10,2) EUR | Date | gewijzigd |  |
| Periodiek dienst Bijz. bijstand | Startdatum | Model Diensten | Decimal (10,2) EUR | Date | gewijzigd |  |
| Restitutie | Betaaldatum | Model Terug- en invordering | Decimal (10,2) EUR | Date | gewijzigd |  |
| Restitutie | Boekingsdatum | Model Terug- en invordering | Decimal (10,2) EUR | Date | gewijzigd |  |
| Subsidie | gerealiseerdeProjectkosten | Model Subsidies | Date | Bedrag (10,2) EUR | gewijzigd |  |
| Vermindering terugvordering | Boekingsdatum | Model Terug- en invordering | Decimal (10,2) EUR | Date | gewijzigd |  |
| Vermindering terugvordering | Vaststeldatum | Model Terug- en invordering | Decimal (10,2) EUR | Date | gewijzigd |  |
| Vertrek uit asielzoekerscentrum | Einddatum weekgeld COA | Reden aanvraag | Decimal (10,2) EUR | Date | gewijzigd |  |
| Vertrek uit asielzoekerscentrum | Ingangsdatum huurcontract | Reden aanvraag | Decimal (10,2) EUR | Date | gewijzigd |  |
| Voorwaarde | Vastleggingsdatum | Model Diensten | Brontype | Date | gewijzigd |  |
| Vordering | Periode einddatum | Model Terug- en invordering | CategorieAnderInkomen | Date | gewijzigd |  |
| Vordering | Periode startdatum | Model Terug- en invordering | CategorieAnderInkomen | Date | gewijzigd |  |
| Vordering | Vaststeldatum terugvordering | Model Terug- en invordering | CategorieAnderInkomen | Date | gewijzigd |  |
| Vordering | Verjaringsdatum | Model Terug- en invordering | CategorieAnderInkomen | Date | gewijzigd |  |
| Werkervaring | Aantal jaren werkzaam in beroep | Model Werk | Date | Integer | gewijzigd |  |

## 2. Waarschijnlijk fout (uit het issue) (43)

Administratieve datums (boeking, start, einde, vaststelling) zijn altijd volledig: Date. Geboorte- en overlijdensdatum van NatuurlijkPersoon (RSGB) kunnen deels onbekend zijn: OnvolledigeDatum, het GGM-datatype dat Model Kern RSGB en RGBZ al 16 keer gebruiken. Bedragen worden Bedrag (variant mim: Decimal 10,2 EUR).

| Klasse | Attribuut | Pakket | Nu | Wordt | Status | Toelichting |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Aanvraagtype | Einddatum | Model Diensten | CharacterString | Date | gewijzigd |  |
| Aanvraagtype | Startdatum | Model Diensten | CharacterString | Date | gewijzigd |  |
| Aflossing | Bedrag | Model Terug- en invordering | CharacterString | Bedrag (10,2) EUR | gewijzigd |  |
| Aflossing | Boekingsdatum | Model Terug- en invordering | CharacterString | Date | gewijzigd |  |
| Aflossing | Ontvangstdatum | Model Terug- en invordering | CharacterString | Date | gewijzigd |  |
| Aflossingsafspraak | Bedrag | Model Terug- en invordering | CharacterString | Bedrag (10,2) EUR | gewijzigd |  |
| Aflossingsafspraak | Einddatum | Model Terug- en invordering | CharacterString | Date | gewijzigd |  |
| Aflossingsafspraak | Startdatum | Model Terug- en invordering | CharacterString | Date | gewijzigd |  |
| Aflossingsplan | Einddatum | Model Terug- en invordering | CharacterString | Date | gewijzigd |  |
| Aflossingsplan | Startdatum | Model Terug- en invordering | CharacterString | Date | gewijzigd |  |
| Betalingsblokkade | Initiële aanmaakdatum | Model Diensten | CharacterString | Date | gewijzigd |  |
| Debiteur | Opvoerdatum | Model Terug- en invordering | CharacterString | Date | gewijzigd |  |
| Declaratie | datumDeclaratie | Model Jeugd en Wmo Generiek | Integer | Date | gewijzigd |  |
| Declaratie | declaratieBedrag | Model Jeugd en Wmo Generiek | Integer | Bedrag (10,2) EUR | gewijzigd | het iWmo/iJw-bericht rekent in eurocenten; het GGM legt het bedrag vast |
| Dienst | Begindatum | Model Diensten | Integer | Date | gewijzigd |  |
| Dienst | Einddatum | Model Diensten | Integer | Date | gewijzigd |  |
| Dienst | Startdatum statusformulier | Model Diensten | Integer | Date | gewijzigd |  |
| Diensttype | Einddatum | Model Diensten | CharacterString | Date | gewijzigd |  |
| Diensttype | Startdatum | Model Diensten | CharacterString | Date | gewijzigd |  |
| Interventieverzoek | Verzoekdatum | Model Terug- en invordering | CharacterString | Date | gewijzigd |  |
| Leenbijstand | Bedrag | Model Terug- en invordering | CharacterString | Bedrag (10,2) EUR | gewijzigd |  |
| Leenbijstand | Boekingsdatum | Model Terug- en invordering | CharacterString | Date | gewijzigd |  |
| Leenbijstand | Ontvangstdatum | Model Terug- en invordering | CharacterString | Date | gewijzigd |  |
| Leveringscomponenttype | Einddatum | Model Diensten | CharacterString | Date | gewijzigd |  |
| Leveringscomponenttype | Normbedrag | Model Diensten | CharacterString | Bedrag (10,2) EUR | gewijzigd |  |
| Leveringscomponenttype | Startdatum | Model Diensten | CharacterString | Date | gewijzigd |  |
| Leveringsspecificatie | Periode einddatum | Model Diensten | CharacterString | Date | gewijzigd |  |
| Leveringsspecificatie | Periode startdatum | Model Diensten | CharacterString | Date | gewijzigd |  |
| MAP | DatumEindgesprekMAP | Model Inburgering | Integer | Date | gewijzigd |  |
| Nationaliteit | Datum opnamen | Model Kern RSGB | Integer | Date | gewijzigd |  |
| NatuurlijkPersoon | datumGeboorte | Model Kern RSGB | CharacterString (22) | ⚑ OnvolledigeDatum | gewijzigd | RSGB/BRP: geboortedatum kan deels onbekend zijn (was AN22); zoals datumVestigingNederland in Model Kern RSGB. GeboorteIngeschrevenPersoon.datumGeboorte is Date |
| NatuurlijkPersoon | datumOverlijden | Model Kern RSGB | CharacterString (22) | ⚑ OnvolledigeDatum | gewijzigd | idem (OverlijdenIngeschrevenPersoon.datumOverlijden is Date) |
| Onderdeel beschikking | Datum beschikking diensttype | Model Diensten | CharacterString | Date | gewijzigd |  |
| Reden aanvraag | Gewenste ingangsdatum | Reden aanvraag | CharacterString | Date | gewijzigd |  |
| Regeling | Einddatum | Model Diensten | CharacterString | Date | gewijzigd |  |
| Regeling | Startdatum | Model Diensten | CharacterString | Date | gewijzigd |  |
| SociaalTeamDossier | datumVaststelling | Model Sociale Teams | Integer | Date | gewijzigd |  |
| Vastgoedcontractregel | bedrag | Model Vastgoed | Integer | Bedrag (10,2) EUR | gewijzigd |  |
| Verhuurbaar Eenheid | huurprijs | Model Vastgoed | Integer | Bedrag (10,2) EUR | gewijzigd |  |
| Verplichting Wmo Jeugd | Einddatumgepland | Model Jeugd en Wmo Generiek | Integer | Date | gewijzigd |  |
| Verplichting Wmo Jeugd | Feitelijke Einddatum | Model Jeugd en Wmo Generiek | Integer | Date | gewijzigd |  |
| Werkzaamheden anders dan in arbeidsverhouding | Bedrag netto inkomsten uit Wadia | Model Werk | Integer | Bedrag (10,2) EUR | gewijzigd |  |
| Wijk | datumEinde | Model BAG | CharacterString | Date | gewijzigd |  |

## 3. Mogelijk bewust (uit het issue) (12)

Vijf attributen zijn naar hun naam een datum en hebben geen zinnige ja/nee-lezing: Date. Zeven zijn te lezen als ja/nee-vraag uit het aanvraagformulier; die blijven ongewijzigd.

| Klasse | Attribuut | Pakket | Nu | Wordt | Status | Toelichting |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Alimentatie | Bedrag in convenant | Model Inkomsten | Boolean | ⚑ ongewijzigd | ongewijzigd | ja/nee-vraag: is het bedrag in een convenant vastgelegd? (het bedrag staat in Bedrag aan andere rekeningen) |
| Alimentatie | Juiste bedrag betaald door ex partner | Model Inkomsten | Boolean | ⚑ ongewijzigd | ongewijzigd | ja/nee-vraag: betaalt de ex-partner het juiste bedrag? |
| Gestopte detentie | Einddatum detentie | Reden aanvraag | StdIndJN | Date | gewijzigd | hele klasse heeft StdIndJN gekregen (ook Duur en Soort uitkering, groep 6) |
| Gestopte uitkering | Ingangsdatum WGA binnen periode | Reden aanvraag | StdIndJN | ⚑ ongewijzigd | ongewijzigd | ja/nee-vraag: valt de ingangsdatum binnen de periode? (de datum zelf staat in Startdatum WW- of WGA-uitkering) |
| Ingang bijstandsuitkering | Afwijkende ingangsdatum | Reden aanvraag | StdIndJN | ⚑ Date | gewijzigd | of het ja/nee-feit staat al in Reden afwijkende startdatum.Reden afwijking aanwezig |
| Ingang bijstandsuitkering | Datum melding bij gemeente | Reden aanvraag | StdIndJN | Date | gewijzigd |  |
| Ingang bijstandsuitkering | Gewenste startdatum uitkering | Reden aanvraag | StdIndJN | Date | gewijzigd |  |
| Stage | Maaltijdvergoeding | Model Inkomsten | Boolean | ⚑ ongewijzigd | ongewijzigd | ja/nee-vraag: ontvangt u een maaltijdvergoeding? |
| Stage | Onkostenvergoeding | Model Inkomsten | Boolean | ⚑ ongewijzigd | ongewijzigd | idem |
| Stage | Reiskostenvergoeding | Model Inkomsten | Boolean | ⚑ ongewijzigd | ongewijzigd | idem |
| Stage | Vergoeding in natura | Model Inkomsten | Boolean | ⚑ ongewijzigd | ongewijzigd | idem |
| Verbroken relatie | Datum relatie verbroken | Reden aanvraag | StdIndJN | Date | gewijzigd |  |

## 4. Decimal zonder Lengte (uit het issue) (21)

Zeven hiervan waren vóór 4 nov 'double' en werden toen Decimal; het MIM heeft daarvoor Real (drijvende komma, zonder precisie). Meetwaarden (uren, temperaturen, meters, MB, normteams) worden Real met hun Eenheid. Exacte waarden houden Decimal met Lengte 'cijfers,decimalen' (percentages, aantallen en maatstaven); het bedrag wordt Bedrag. Twee attributen zijn volgens IMBOR (CROW) geen getal maar een enumeratie: de typetekst 'ntatie' was een afgekapte enum_Oriëntatie of enum_Plaatsoriëntatie. Beide enumeraties staan al, onverwezen, in Model Basis IMBOR › Enumeratiesoort.

| Klasse | Attribuut | Pakket | Nu | Wordt | Status | Toelichting |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Bestand | grootte | Model Samenwerkomgeving | Decimal | Real MB | gewijzigd | meetwaarde in MB: Real vraagt geen precisie |
| Binnenlocatie | klokurenOnderwijs | Model Sport | Decimal | Real uur | gewijzigd | was double vóór 4 nov; MIM-tegenhanger is Real |
| Binnenlocatie | klokurenVerenigingen | Model Sport | Decimal | Real uur | gewijzigd | idem |
| Heffing | aantalOpgegeven | Model Kern RGBZ | Decimal | ⚑ Decimal (12,2) | gewijzigd | maatstaf, bijv. bouwkosten: eenheid wisselt, dus zonder Eenheid; alleen in de .qea met de Leges-proposal |
| Heffing | aantalVastgesteld | Model Kern RGBZ | Decimal | ⚑ Decimal (12,2) | gewijzigd | idem |
| Inburgeringstermijn | BoeteBedrag | Model Inburgering | Decimal | Bedrag (10,2) EUR | gewijzigd | was double; een geldbedrag |
| Inkooporderregel | BTWPercentage | Model Financien | Decimal | Decimal (5,2) % | gewijzigd |  |
| Inkooporderregel | aantal | Model Financien | Decimal | ⚑ Decimal (10,2) | gewijzigd | bestelde hoeveelheid |
| Kunstwerk | orientatie | Model IMBOR | Decimal | enum_Oriëntatie | gewijzigd | IMBOR/CROW: enumeratie (Boven, In, Links, Onder, Op, Rechts); typetekst was de afgekapte 'ntatie' |
| Loonkostensubsidie | PercentageLoonwaardeWML | Model Werk | Decimal | Decimal (5,2) % | gewijzigd | was double; percentages exact, zoals BTWPercentage |
| Normwaarde | kwantitatieveWaardeOmvang | Model Omgevingswet | Decimal | ⚑ Real | gewijzigd | generieke normwaarde (Omgevingswet), eenheid en precisie per norm; of Decimal met Lengte |
| Samenwerkomgeving | grootte | Model Samenwerkomgeving | Decimal | Real MB | gewijzigd | meetwaarde in MB |
| Sportvereniging | aantalNormTeams | Model Sport | Decimal | Real | gewijzigd | was double (rekengetal, niet geteld) |
| Strooidag | maximumtemperatuur | Model Mobiliteit | Decimal | Real °C | gewijzigd | was double; meetwaarde |
| Strooidag | minimumtemperatuur | Model Mobiliteit | Decimal | Real °C | gewijzigd | idem |
| Verdeelkenmerk | waarde | Model Financien | Decimal | ⚑ Decimal (12,4) | gewijzigd | verdeelsleutel |
| Verhardingsobject | plaatsorientatie | Model IMBOR | Decimal | enum_Plaatsoriëntatie | gewijzigd | IMBOR/CROW: enumeratie (L, LL, LM, LR, M, O, R, RL, RM, RR); typetekst was de afgekapte 'ntatie' |
| Zwembad | breedte | Model Sport | Decimal m | Real m | gewijzigd | meetwaarde |
| Zwembad | diepteMaximaal | Model Sport | Decimal m | Real m | gewijzigd | meetwaarde |
| Zwembad | diepteMinimaal | Model Sport | Decimal m | Real m | gewijzigd | meetwaarde |
| Zwembad | lengte | Model Sport | Decimal m | Real m | gewijzigd | meetwaarde |

## 5. Attribuut id (uit het issue) (6)

Verwijderen. Cookbook, Uitbreiden, 'Veel gemaakte fouten' 1: technische sleutels passen niet in een conceptueel model. Het element wordt al geïdentificeerd door ea_guid; de generatoren maken de technische sleutel zelf. Met het attribuut gaan ook zijn tags en stereotype-rij weg.

| Klasse | Attribuut | Pakket | Nu | Wordt | Status | Toelichting |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Attribuutsoort | id | Model ICT | Integer | verwijderen | gewijzigd |  |
| Datatype | id | Model ICT | Integer | verwijderen | gewijzigd |  |
| Gegeven | id | Model ICT | Integer | verwijderen | gewijzigd |  |
| Generalisatie | id | Model ICT | Integer | verwijderen | gewijzigd |  |
| Objecttype | id | Model ICT | Integer | verwijderen | gewijzigd |  |
| Relatiesoort | id | Model ICT | Integer | verwijderen | gewijzigd |  |

## 6. Aanvullend gevonden: kopieerfouten (niet in het issue) (43)

Zelfde oorzaak, maar de naam noemt geen datum of bedrag, dus de naamcontrole uit het issue ziet ze niet: een attribuut kreeg het type van zijn buurman (Date, Decimal 10,2 EUR, StdIndJN of een enumeratie zonder classifier). Tekstattributen worden CharacterString, percentages Decimal 5,2 %, het telefoonnummer Telefoonnummer (variant mim: CharacterString 10 met patroon). Identificaties blijven CharacterString: het palet heeft GUID en NEN3610ID, maar niets wijst erop dat de bron die uitgeeft. OrganisatorischeEenheidHR.naam (Integer) staat hier niet in: de HR-proposal corrigeert die al.

| Klasse | Attribuut | Pakket | Nu | Wordt | Status | Toelichting |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Aanvraag | AanvraagId | Model Diensten | Date | ⚑ CharacterString | gewijzigd | was Date; GUID alleen als de bron GUID's uitgeeft; cookbook: technische sleutel? |
| Aanvraag | Code ontvangende gemeente | Model Diensten | Date | CharacterString (4) | gewijzigd | was Date; gemeentecode is vier cijfers |
| Leveringscomponent | Omschrijving afwijking | Model Diensten | Decimal (10,2) EUR | CharacterString | gewijzigd | was Decimal 10,2 EUR |
| Leveringscomponent | Percentage | Model Diensten | Decimal (10,2) EUR | Decimal (5,2) % | gewijzigd | was Decimal 10,2 EUR |
| Leveringscomponent | Soort | Model Diensten | Decimal (10,2) EUR | CharacterString | gewijzigd | was Decimal 10,2 EUR |
| Recht | Beschrijving | Model Diensten | Date | CharacterString | gewijzigd | was Date |
| Recht | RechtId | Model Diensten | Date | ⚑ CharacterString | gewijzigd | idem |
| Voorliggende voorziening | Voorliggende voorziening Id | Model Diensten | CdTypeVerstrekkingsvorm | ⚑ CharacterString | gewijzigd | had de typetekst CdTypeVerstrekkingsvorm van het buurattribuut Type; idem |
| Voorwaarde | Conclusie | Model Diensten | Brontype | ⚑ CharacterString | gewijzigd | had de typetekst Brontype; of Boolean als het 'voorwaarde voldaan' betekent |
| Afwijkende maatregel | Code reden afwijking maatregel | Model Normafwijking | Decimal (10,2) EUR | ⚑ CharacterString | gewijzigd | was Decimal 10,2 EUR; er is geen enumeratie voor redenen van afwijking |
| Afwijkende maatregel | Motivatie afwijking maatregel | Model Normafwijking | Decimal (10,2) EUR | CharacterString | gewijzigd | was Decimal 10,2 EUR |
| Afwijkende maatregel | Percentage | Model Normafwijking | Decimal (10,2) EUR | Decimal (5,2) % | gewijzigd | was Decimal 10,2 EUR |
| Boete | Boetevorm | Model Normafwijking | Decimal (10,2) EUR | CharacterString | gewijzigd | was Decimal 10,2 EUR |
| Boete | Reden boete | Model Normafwijking | Decimal (10,2) EUR | CharacterString | gewijzigd | was Decimal 10,2 EUR |
| Boete | Voorwaarde boete | Model Normafwijking | Decimal (10,2) EUR | CharacterString | gewijzigd | was Decimal 10,2 EUR |
| Maatregel | identificatie | Model Normafwijking | Date | CharacterString | gewijzigd | was Date; CharacterString zoals 30 van de 36 identificaties (5× NEN3610ID) |
| Maatregel op uitkering | Motivatie vermindering maatregel | Model Normafwijking | CodeRedenMaatregel | CharacterString | gewijzigd | had de typetekst CodeRedenMaatregel |
| Maatregel op uitkering | Percentage maatregel | Model Normafwijking | CodeRedenMaatregel | Decimal (5,2) % | gewijzigd | had de typetekst CodeRedenMaatregel |
| Normafwijking | identificatie | Model Normafwijking | Date | CharacterString | gewijzigd | was Date |
| Normafwijking | Motivatie verwijtbaarheid | Model Normafwijking | Date | CharacterString | gewijzigd | was Date |
| Afschrijving | Reden afschrijving | Model Terug- en invordering | Date | CharacterString | gewijzigd | was Date |
| Kwijtschelding | Reden | Model Terug- en invordering | Decimal (10,2) EUR | ⚑ RedenKwijtscheldingVordering | gewijzigd | was Decimal 10,2 EUR; de enumeratie RedenKwijtscheldingVordering (Reden aanvraag › Datatypes) past precies |
| Terugvorderingsverzoek | Priotype | Model Terug- en invordering | Date | ⚑ CharacterString | gewijzigd | was Date; geen enumeratie voor prioriteit |
| Vorderingscomponent | Priotype | Model Terug- en invordering | Date | ⚑ CharacterString | gewijzigd | was Date |
| Vordering | Priotype | Model Terug- en invordering | CategorieAnderInkomen | ⚑ CharacterString | gewijzigd | had de typetekst CategorieAnderInkomen |
| Vordering | Stuitingsvoortgangsindicator | Model Terug- en invordering | CategorieAnderInkomen | ⚑ CharacterString | gewijzigd | had de typetekst CategorieAnderInkomen; betekenis onbekend (code of ja/nee) |
| Vermindering terugvordering | Motivatie vermindering | Model Terug- en invordering | Decimal (10,2) EUR | CharacterString | gewijzigd | was Decimal 10,2 EUR |
| Vermindering terugvordering | Verminderingtype | Model Terug- en invordering | Decimal (10,2) EUR | CharacterString | gewijzigd | was Decimal 10,2 EUR |
| Gestopt betaald werk | Bedrijfsadres | Reden aanvraag | CdRedenAanvraagWwafgewezen | ⚑ CharacterString | gewijzigd | had de typetekst CdRedenAanvraagWwafgewezen; vrije tekst zoals 15 andere adressen, of Adresaanduiding |
| Gestopt betaald werk | Bedrijfstelefoonnummer | Reden aanvraag | CdRedenAanvraagWwafgewezen | Telefoonnummer (10) | gewijzigd | idem |
| Gestopt betaald werk | Naam bedrijf | Reden aanvraag | CdRedenAanvraagWwafgewezen | CharacterString | gewijzigd | idem |
| Gestopt betaald werk | Specificatie reden einde werk | Reden aanvraag | CdRedenAanvraagWwafgewezen | CharacterString | gewijzigd | idem; de reden zelf staat in Reden einde werk |
| Gestopte bijstanduitkering | Specificatie reden einde bijstand | Reden aanvraag | CdRedenAanvraagEindeBijstand | CharacterString | gewijzigd | had de typetekst CdRedenAanvraagEindeBijstand van Reden einde bijstandsuitkering |
| Gestopte bijstanduitkering | Specificatie wijziging situatie | Reden aanvraag | CdRedenAanvraagEindeBijstand | CharacterString | gewijzigd | idem |
| Gestopte detentie | Duur detentie | Reden aanvraag | StdIndJN | ⚑ CharacterString | gewijzigd | was StdIndJN; eenheid van de duur onbekend, anders Integer (maanden) |
| Gestopte detentie | Soort uitkering voor detentie | Reden aanvraag | StdIndJN | ⚑ CharacterString | gewijzigd | was StdIndJN; mogelijk de enumeratie CdRedenAanvraagEindeUitkering (WW, Wga, Wao/Wia, Ziektewet, Andere uitkering) |
| Gestopte detentie | Specificatie uitkering voor detentie | Reden aanvraag | StdIndJN | CharacterString | gewijzigd | was StdIndJN |
| Gestopte of verlaagde alimentatie | Opgave financiële ondersteuning | Reden aanvraag | Date | ⚑ StdIndJN | gewijzigd | was Date; hetzelfde attribuut bij Verbroken relatie is StdIndJN |
| Gestopte of verlaagde alimentatie | Reden einde of verlaagde alimentatie | Reden aanvraag | Date | CharacterString | gewijzigd | was Date |
| Gestopte studiefinanciering | Specificatie studiefinanciering | Reden aanvraag | Date | CharacterString | gewijzigd | was Date |
| Gestopte uitkering | Specificatie andere uitkering | Reden aanvraag | Date | CharacterString | gewijzigd | was Date |
| Gestopte uitkering | Specificatie reden einde uitkering | Reden aanvraag | Date | CharacterString | gewijzigd | was Date |
| Reden afwijkende startdatum | Reden Niet Eerder Aanvragen | Reden aanvraag | StdIndJN | ⚑ CharacterString | gewijzigd | was StdIndJN; het ja/nee-feit staat al in Reden afwijking aanwezig |

## 7. Terug op het GGM-datatype (alleen variant ggm) (191)

Zonder deze stap zou het model twee conventies naast elkaar hebben. Dit zijn de attributen die de MIM-omzetting van 4 nov 2026 van Bedrag/Geldbedrag, GUID, Email, IBAN en Telefoonnummer naar Decimal of CharacterString met tags bracht. Alleen typetekst en classifier veranderen; Lengte, Eenheid en Formeel patroon blijven op het attribuut, zodat SHACL (sh:pattern, mim:lengte) en DDL hetzelfde blijven. Dag, Jaar en Maand blijven MIM Day, Year en Month.

| Klasse | Attribuut | Pakket | Nu | Wordt | Status | Toelichting |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| TypeBedrag | som | Complex datatype | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Prijsregel | bedrag | Model Afval | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Leveringscomponent | Bedrag | Model Diensten | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Periodiek dienst Bijz. bijstand | Bedrag | Model Diensten | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Bankafschriftregel | bedrag | Model Financien | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Batchregel | bedrag | Model Financien | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Begrotingregel | bedrag | Model Financien | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Factuur | factuurbedragBTW | Model Financien | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Factuur | factuurbedragExclusiefBTW | Model Financien | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Factuurregel | bedragBTW | Model Financien | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Factuurregel | bedragExBTW | Model Financien | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Inkooporder | saldo | Model Financien | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Inkooporder | totaalNettoBedrag | Model Financien | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Inkooporderregel | bedragBTW | Model Financien | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Inkooporderregel | bedragExBTW | Model Financien | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Inkooporderregel | prijsPerEenheid | Model Financien | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Mutatie | bedrag | Model Financien | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Gemeentebegrafenis | begrafeniskosten | Model Gemeentebegrafenissen | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Gemeentebegrafenis | gemeentelijkeKosten | Model Gemeentebegrafenissen | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Gemeentebegrafenis | verhaaldBedrag | Model Gemeentebegrafenissen | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Arbeidsovereenkomst | salaris | Model HR | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Declaratie | bedrag | Model HR | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| GenotenOpleiding | prijs | Model HR | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Individueel Keuzebudget | bedrag | Model HR | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Inhuurovereenkomst | kosten | Model HR | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| KeuzebudgetBesteding | bedrag | Model HR | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Looncomponent | bedrag | Model HR | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Opleiding | prijs | Model HR | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Opleidingsbudget | bedrag | Model HR | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Versie | kosten | Model ICT | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Boom | monetaireBoomwaarde | Model IMBOR | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Kunstwerk | vervangingswaarde | Model IMBOR | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Meubilair | prijsAanschaf | Model IMBOR | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Overbruggingsobject | vervangingswaarde | Model IMBOR | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Speeltoestel | catalogusprijs | Model IMBOR | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Speeltoestel | installatiekosten | Model IMBOR | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Verhardingsobject | prijsAanschaf | Model IMBOR | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Component | bedrag | Model Inkomen | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Inkomensvoorziening | bedrag | Model Inkomen | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Alimentatie | Bedrag aan andere rekeningen | Model Inkomsten | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Draagkrachtregime | Initiele draagkracht | Model Inkomsten | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Draagkrachtregime | Resterende draagkracht | Model Inkomsten | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Inkomstencomponent | Inkomsten | Model Inkomsten | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Kostencomponent | Bedrag | Model Inkomsten | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Onderhoudsplicht | Bijdrage | Model Inkomsten | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Vrijlating inkomsten | Vrijgelaten bedrag | Model Inkomsten | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Aanbesteding Inhuur | hoogsteTarief | Model Inkoop | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Aanbesteding Inhuur | laagsteTarief | Model Inkoop | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Aanvraag Inkooporder | nettoTotaalBedrag | Model Inkoop | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Gunning | gegundePrijs | Model Inkoop | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Inschrijving | prijs | Model Inkoop | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Offerte | prijs | Model Inkoop | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| SelectietabelAanbesteding | drempelbedragTot | Model Inkoop | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| SelectietabelAanbesteding | drempelbedragVanaf | Model Inkoop | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| StartformulierAanbesteden | beoogdeTotaleOpdrachtwaarde | Model Inkoop | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Budgetuitputting | uitgenutBedrag | Model Jeugd en Wmo Generiek | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Declaratieregel | bedrag | Model Jeugd en Wmo Generiek | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| PGB-Toekenning | budget | Model Jeugd en Wmo Generiek | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Tarief | bedrag | Model Jeugd en Wmo Generiek | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Betaling | bedrag | Model Kern RGBZ | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Heffing | bedrag | Model Kern RGBZ | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Heffing | inrekening | Model Kern RGBZ | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| KadastraleOnroerendeZaak | koopsom | Model Kern RSGB | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| KadastraleOnroerendeZaak | landInrichtingRenteBedrag | Model Kern RSGB | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Procesverbaal Onderwijs | geldboete | Model Leerplicht en Leerlingenvervoer | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Prijs | bedrag | Model Musea | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Product | prijs | Model Musea | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Programma | prijsExclusiefBTW | Model Musea | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Reservering | totaalprijs | Model Musea | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Afwijkende maatregel | Bedrag | Model Normafwijking | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Boete | Bedrag boete | Model Normafwijking | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| MulderFeit | bedrag | Model Parkeren | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| MulderFeit | parkeertarief | Model Parkeren | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Naheffing | bedrag | Model Parkeren | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Naheffing | parkeertarief | Model Parkeren | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Parkeerrecht | bedragAankoop | Model Parkeren | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Parkeerrecht | bedragBTW | Model Parkeren | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Parkeerzone | dagtarief | Model Parkeren | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Parkeerzone | starttarief | Model Parkeren | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Parkeerzone | uurtarief | Model Parkeren | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Productsoort | tarief | Model Parkeren | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Inkomen | brutoBedrag | Model Schuldhulpverlening | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Inkomen | nettoBedrag | Model Schuldhulpverlening | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Oplossing | vtlb | Model Schuldhulpverlening | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Schuld | bedrag | Model Schuldhulpverlening | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Schuldhulptraject | totaalSchuldbedragBijAanvangSchuld | Model Schuldhulpverlening | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Binnenlocatie | geschatteKostenPerJaar | Model Sport | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Onderhoudskosten | bedrag | Model Sport | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Betaalmoment | bedrag | Model Subsidies | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Subsidie | coFinanciering | Model Subsidies | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Subsidie | hoogteSubsidie | Model Subsidies | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Subsidie | ontvangenBedrag | Model Subsidies | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Subsidie | socialReturnBedrag | Model Subsidies | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Subsidie | subsidiebedrag | Model Subsidies | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Subsidie | subsidievaststellingBedrag | Model Subsidies | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Subsidieaanvraag | aangevraagdBedrag | Model Subsidies | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Subsidiebeschikking | beschiktBedrag | Model Subsidies | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Subsidiecomponent | gereserveerdBedrag | Model Subsidies | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Subsidiecomponent | toegekendBedrag | Model Subsidies | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Subsidieprogramma | programmabegroting | Model Subsidies | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Betaalcomponent | Bedrag | Model Terug- en invordering | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Correctie | Bedrag | Model Terug- en invordering | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Invorderingsbasis | Aflossingscapaciteit | Model Terug- en invordering | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Invorderingsbasis | Beslagvrije voet | Model Terug- en invordering | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Krediethypotheek | Bedrag | Model Terug- en invordering | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Kwijtschelding | Bedrag | Model Terug- en invordering | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Restitutie | Bedrag | Model Terug- en invordering | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Vermindering terugvordering | Bedrag | Model Terug- en invordering | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| MJOP-Item | kosten | Model Vastgoed | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Prijzenboekitem | prijs | Model Vastgoed | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Vastgoed Contract | maandbedrag | Model Vastgoed | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Vastgoedobject | afkoopwaarde | Model Vastgoed | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Vastgoedobject | bedragAankoop | Model Vastgoed | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Vastgoedobject | boekwaarde | Model Vastgoed | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Vastgoedobject | energiekosten | Model Vastgoed | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Vastgoedobject | fiscaleWaarde | Model Vastgoed | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Vastgoedobject | herbouwwaarde | Model Vastgoed | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Vastgoedobject | marktwaarde | Model Vastgoed | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Vastgoedobject | verkoopbedrag | Model Vastgoed | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Vastgoedobject | verzekerdeWaarde | Model Vastgoed | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Vastgoedobject | waardeGrond | Model Vastgoed | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Vastgoedobject | waardeOpstal | Model Vastgoed | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Vastgoedobject | WOZWaarde | Model Vastgoed | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Zakelijk Recht | kosten | Model Vastgoed | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Hypotheek | Overwaarde | Model Vermogen | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Onroerend goed | Overwaarde | Model Vermogen | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Vermogenscomponent | Nog aan te spreken vermogen | Model Vermogen | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Vermogenscomponent | Vrij te laten vermogen | Model Vermogen | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Waardepeiling | Waarde vermogenscomponent | Model Vermogen | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Vroegsignaal | bedrag | Model Vroegsignalering | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Heffinggrondslag | bedrag | Model VTH | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| WABOAanvraagOfMelding | bouwkosten | Model VTH | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| WABOAanvraagOfMelding | projectkosten | Model VTH | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Huurwoningen | huurprijs | Model Wonen | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Koopwoningen | koopprijs | Model Wonen | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Studentenwoningen | huurprijs | Model Wonen | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Vertrek uit asielzoekerscentrum | Bedrag weekgeld COA | Reden aanvraag | Decimal | Bedrag | gewijzigd | Eenheid EUR blijft |
| Applicatie | guid | Model ICT | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Attribuutsoort | ea_guid | Model ICT | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Datatype | ea_guid | Model ICT | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Externe Bron | guid | Model ICT | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Gegeven | ea_guid | Model ICT | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Generalisatie | ea_guid | Model ICT | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Objecttype | ea_guid | Model ICT | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Relatiesoort | ea_guid | Model ICT | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Aansluitput | aansluitpunt | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Aansluitput | risicogebied | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Beheerobject | beheerobjectBeheervak | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Beheerobject | identificatieIMBOR | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Beheerobject | identificatieIMGeo | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Bemalingsgebied | rioleringsgebied | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Bergingsbassin | pompLedigingsVoorziening | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Bergingsbassin | pompSpoelVoorziening | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Bergingsbassin | spoelleiding | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Boom | boombeschermer | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Boom | boomspiegel | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Boom | feestverlichting | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Boom | groeiplaatsinrichting | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Bord | drager | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Drainageput | risicogebied | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Filterput | drain | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Filterput | risicogebied | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Infiltratieput | risicogebied | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Kast | adresTelecom | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Kast | BAGCode | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Kolk | risicogebied | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Meubilair | ondergrond | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Overstortconstructie | bassin | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Pomp | besturingskast | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Pomp | onderdeelMetPomp | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Putdeksel | put | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Rioleringsgebied | rioleringsgebied | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Rioleringsgebied | zuiveringsgebied | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Rioolput | risicogebied | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Sensor | elektrakast | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Sensor | frequentieOmvormer | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Sensor | meetpunt | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Sensor | PLC | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Speeltoestel | speelterrein | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Sportterrein | sportcomplex | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Stuwgebied | bemalingsgebied | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Uitlaatconstructie | waterobject | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Verhardingsobject | rijstrook | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Verhardingsobject | wegas | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Verhardingsobject | wegvak | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Viaduct | waterobject | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Waterobject | lozingspunt | Model IMBOR | CharacterString | GUID | gewijzigd | Formeel patroon van GUID blijft |
| Contactpersoon | email | Model Schuldhulpverlening | CharacterString | Email | gewijzigd | Formeel patroon van Email blijft |
| Contactpersoon | email | Model Vroegsignalering | CharacterString | Email | gewijzigd | Formeel patroon van Email blijft |
| Rechtspersoon | rekeningnummer | Model Kern RSGB | CharacterString | IBAN | gewijzigd | Formeel patroon van IBAN blijft |
| Arbeidsperiode | Contact telefoon | Model Werk | CharacterString | Telefoonnummer | gewijzigd | Formeel patroon van Telefoonnummer blijft |
