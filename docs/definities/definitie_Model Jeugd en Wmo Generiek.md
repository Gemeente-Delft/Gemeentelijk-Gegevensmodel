# Model Jeugd en Wmo Generiek
## Inleiding
> **Definitie Model Jeugd en Wmo Generiek:** 
>
> Alle generieke objecttypen die zowel voor de Wmo als voor uitvoering van de jeugdwet worden gebruikt

??? info "Kenmerken Model Model Jeugd en Wmo Generiek"

    | Kenmerk | Waarde |
    | :--- | :------ |
    | name | Model Jeugd en Wmo Generiek |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.5 |
    | created | 2018-05-15 16:29:14 |
    | modified | 2025-12-22 15:26:48 |
    | id | EAPK\_B3B8C80B\_FA8A\_4058\_8731\_00B21A9EFE76 |
    

Het model 'Model Jeugd en Wmo Generiek' kent de volgende objecttypen:

* **AOM_AanvraagWmoJeugd**: *AOM_AanvraagWmoJeugd* is een objecttype in het gegevensmodel voor Wmo en Jeugd dat een **aanvraagtraject voor ondersteuning onder de Wet maatschappelijke ondersteuning (Wmo) en/of Jeugdwet** representeert.
* **AOMMeldingWmoJeugd**: *AOMMeldingWMOJeugd* is een objecttype in het gemeentelijk gegevensmodel dat een **melding van een situatie of hulpvraag binnen het kader van de Wet maatschappelijke ondersteuning (Wmo) en/of Jeugdwet** representeert.
* **Beperking**: Een stoornis of conditie ‚ lichamelijk, zintuiglijk en-of geestelijk ‚ die een normaal maatschappelijk functioneren belemmert en nadelige sociale gevolgen met zich meebrengt.
* **Beperkingscategorie**: Een categorisering van beperkingen
* **Beperkingscore**: Getalsmatige duiding van een beperking
* **Beperkingscoresoort**: Typering van beperkingscores
* **Beschikking**: In het bestuursrecht: Een beslissing van een overheidsorgaan in een concreet geval, bijvoorbeeld het verlenen van een bouwvergunning. In het civiele recht: een rechterlijke uitspraak in een procedure die begint met een verzoekschrift.
* **Beschikkingsoort**: Typering van een beschikking
* **Beschikte Voorziening**: Een voorziening waarover een beschikking is gedaan.
* **Budgetuitputting**: Overzicht van de te verwachte inkomsten en uitgaven over een bepaalde periode
* **Declaratie**: Een opgave van te vergoeden kosten.
* **Declaratieregel**: Een *declaratieregel* is de **administratieve regel** waarin het **volume van één product of geleverde prestatie** binnen een bepaalde declaratieperiode voor één cliënt wordt vastgelegd.
* **Leefgebied**: Gebied waarin alle activiteiten van een inwoner zich kunnen afspelen
* **Levering**: 
> Levering van zorg door leverancier. Is in het geval van resultaatverplichting steeds: 1 stuk
> In PxQ uren maal tarief
* **Leveringsvorm**: Zorg die onder de Wlz, de Zvw-Wijkverpleging of de Wmo 2015 valt, kan aan personen als zorg in natura (zin) worden geleverd of bekostigd worden uit een persoonsgebonden budget (pgb).
* **Melding Eigen bijdrage**: Aangifte van de evetuele eigen bijdrage
* **PGB-Toekenning**: 
> Betreft alleen toegekende voorzieningen met als leveringsvorm PGB
> Opgebouwd op basis van het TKB (Toekenninsgbericht) aan het SVB, en het BAB-bericht (budgetafsluiting). zie: https://istandaarden.nl/istandaarden/ipgb
* **Score**: Het aantal behaalde punten
* **Scoresoort**: Typologie van score
* **Tarief**: Hoogte van een bedrag voor een bepaald product of dient
* **Team**: Een groep personen die door middel van samenwerking een gezamenlijk doel nastreeft, waarbij de teamleden afhankelijk van elkaar zijn om het doel te bereiken.
* **Toewijzing**: Toewijzing die door gemeente aan zorgaanbieder wordt gestuurd. zie https://informatiemodel.istandaarden.nl/2019/views/view_274300.html
* **Verplichting Wmo Jeugd**: *Verplichting Wmo Jeugd* is de wettelijke plicht van gemeenten om inwoners ondersteuning, hulp of zorg te bieden wanneer zij dat nodig hebben op grond van de Wet maatschappelijke ondersteuning (Wmo) en de Jeugdwet.
* **Verzoek om Toewijzing**: Verzoek tot toewijzing dat vanuit leverancier (via H10-portal) aan de gemeente wordt gestuurd. Zie https://informatiemodel.istandaarden.nl/2019/views/view_274300.html
* **Voorziening**: Middel om services/maatregelen in te vullen.
* **Voorzieningsoort**: Typering van een voorziening
* **Zelfredzaamheidmatrix**: Een geordend systeem waarbij aan elf domeinen van het dagelijks leven (zoals inkomen en dagbesteding; zie figuur) een waarde voor zelfredzaamheid wordt toegekend.


## Objecttypen Model Jeugd en Wmo Generiek


### AOM_AanvraagWmoJeugd
> **Definitie AOM_AanvraagWmoJeugd:** 
>
> *AOM_AanvraagWmoJeugd* is een objecttype in het gegevensmodel voor Wmo en Jeugd dat een **aanvraagtraject voor ondersteuning onder de Wet maatschappelijke ondersteuning (Wmo) en/of Jeugdwet** representeert.

??? info "Kenmerken Model AOM_AanvraagWmoJeugd"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | AOM\_AanvraagWmoJeugd |
    | toelichting | In het \*Model Jeugd en Wmo Generiek\* binnen het gemeentelijke gegevenslandschap beschrijft \*\*AOM\_AanvraagWmoJeugd\*\* het proces rond een individuele \*\*aanvraag van een cliënt\*\* voor Wmo- en/of jeugdhulpvoorzieningen. Dit omvat gegevens zoals de startdatum van de aanvraag, de eerste afspraak, de doorlooptijd, de datum van beschikking, de reden van afsluiting en gerelateerde proces- en besluitkenmerken. Het model gebruikt dit type om aanvragen gestructureerd vast te leggen en te koppelen aan de cliënt en relevante besluiten. Het objecttype zelf heeft in de documentatie geen eigen tekstuele definitie, maar wordt vermeld als een kernentiteit binnen het domein \*Wmo en Jeugd\*. |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Ashkan Ashkpour |
    | version | 1.12.0 |
    | created | 2021-12-15 14:49:37 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_BE7C28C6\_0922\_4c6a\_A953\_3D598D991AB5 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | AOM\_AanvraagWmoJeugd |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-3545eb93-e19a-4b1f-b3f2-03b79b30b200](https://gemmaonline.nl/index.php/GEMMA/id-3545eb93-e19a-4b1f-b3f2-03b79b30b200) |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype AOM_AanvraagWmoJeugd

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| clientReactie | CharacterString |  |
| datumBeschikking | Date |  |
| datumEersteAfspraak | Date | De datum van de eerste afspraak in het<br>proces. |
| datumPlanVastgesteld | Date | De datum waarop het plan is vastgesteld in de melding. |
| datumStartAanvraag | Date | Start van het proces=start vd aanvraag |
| datumEinde | Date | De daadwerkelijke einddatum van de<br>gekozen doorlooptijd. Dit is datum plan, datum beschikking, datum afsluiten proces of niet van toepassing. Deze einddatum is afhankelijk van de gekozen doorloopmethodiek |
| deskundigheid | CharacterString |  |
| doorloopmethodiek | CharacterString |  |
| maximaleDoorlooptijd | CharacterString | Het aantal dagen tussen de startdatum en de einddatum van de doorloopmethodiek ten tijde van het aanmaken van het proces. Dit veld geeft daarmee aan hoe lang men over een proces zou mogen doen. |
| redenAfsluiting | CharacterString |  |



### AOMMeldingWmoJeugd
> **Definitie AOMMeldingWmoJeugd:** 
>
> *AOMMeldingWMOJeugd* is een objecttype in het gemeentelijk gegevensmodel dat een **melding van een situatie of hulpvraag binnen het kader van de Wet maatschappelijke ondersteuning (Wmo) en/of Jeugdwet** representeert.

??? info "Kenmerken Model AOMMeldingWmoJeugd"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | AOMMeldingWmoJeugd |
    | toelichting | \*\*Toelichting:\*\*<br>In het \*Model Jeugd en Wmo Generiek\* komt \*AOMMeldingWMOJeugd\* voor als één van de kernentiteiten naast \*AOM\_AanvraagWmoJeugd\*. Het type representeert \*\*meldingen die cliënten (of hun vertegenwoordigers/aanmelder) doen omtrent jeugdhulp of Wmo-ondersteuning\*\*, bijvoorbeeld signalen van behoefte aan zorg, ondersteuning of een problematische situatie. De entiteit bevat attributen zoals:<br>- \*aanmelder\* — wie de melding doet;<br>- \*aanmeldingDoor\* en \*aanmeldingDoorLandelijk\* — via welk kanaal/organisatie de melding binnenkomt;<br>- \*aanmeldwijze\* — de manier waarop de melding is gedaan;<br>- \*isClientOpDeHoogte\* — of de cliënt geïnformeerd is;<br>- \*onderzoekswijze\* — hoe de melding is onderzocht;<br>- \*redenAfsluiting\* — waarom de melding is afgesloten;<br>- \*vervolg\* en \*verwezen\* — vervolgacties of doorverwijzingen.<br>Deze entiteit ondersteunt de registratie van \*\*het proces van signaleren, ontvangen en vervolgen van meldingen\*\* binnen de jeugdhulp- en Wmo-context. |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Ashkan Ashkpour |
    | version | 1.12.0 |
    | created | 2021-12-15 14:38:21 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_0FA25A4F\_DF7F\_4feb\_9460\_19D054E874F8 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype AOMMeldingWmoJeugd

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| aanmelder | CharacterString |  |
| aanmeldingDoor | CharacterString |  |
| aanmeldingDoorLandelijk | CharacterString |  |
| aanmeldwijze | CharacterString |  |
| redenAfsluiting | CharacterString |  |
| isClientOpDeHoogte | CharacterString |  |
| deskundigheid | CharacterString |  |
| vervolg | CharacterString |  |
| onderzoekswijze | CharacterString |  |
| verwezen | CharacterString |  |



### Beperking
> **Definitie Beperking:** 
>
> Een stoornis of conditie ‚ lichamelijk, zintuiglijk en-of geestelijk ‚ die een normaal maatschappelijk functioneren belemmert en nadelige sociale gevolgen met zich meebrengt.

??? info "Kenmerken Model Beperking"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Beperking |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-03-21 15:32:51 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_F110608E\_9C6A\_4d66\_BDCB\_F4B2465E3CFD |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Beperking |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-b883410b-ba90-45a0-a9f0-f16b8e1fa9ac](https://gemmaonline.nl/index.php/GEMMA/id-b883410b-ba90-45a0-a9f0-f16b8e1fa9ac) |
    | gemma_definitie | Een stoornis of conditie ‚ lichamelijk, zintuiglijk en-of geestelijk ‚ die een normaal maatschappelijk functioneren belemmert en nadelige sociale gevolgen met zich meebrengt. |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Beperking

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| duur | Integer |  |
| categorie | Integer |  |
| commentaar | Integer |  |
| wet | Wet |  |



### Beperkingscategorie
> **Definitie Beperkingscategorie:** 
>
> Een categorisering van beperkingen

??? info "Kenmerken Model Beperkingscategorie"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Beperkingscategorie |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-04-23 14:41:29 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_4E835898\_6623\_457f\_99B4\_C688D465F720 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Beperkingscategorie

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| code | CharacterString |  |
| wet | Wet |  |



### Beperkingscore
> **Definitie Beperkingscore:** 
>
> Getalsmatige duiding van een beperking

??? info "Kenmerken Model Beperkingscore"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Beperkingscore |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-03-21 15:33:15 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_5EDE0349\_8865\_4b90\_9A18\_235C5AA660C4 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Beperkingscore |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-8d15d21d-4e39-4dcb-b9f7-be128f6b324a](https://gemmaonline.nl/index.php/GEMMA/id-8d15d21d-4e39-4dcb-b9f7-be128f6b324a) |
    | gemma_definitie | Getalsmatige duiding van een beperking |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Beperkingscore

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| score | Integer |  |
| commentaar | CharacterString |  |
| wet | Wet |  |



### Beperkingscoresoort
> **Definitie Beperkingscoresoort:** 
>
> Typering van beperkingscores

??? info "Kenmerken Model Beperkingscoresoort"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Beperkingscoresoort |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-04-23 14:41:43 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_6B63630A\_8A30\_454d\_B8C4\_252D4C30A3BF |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Beperkingscoresoort

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| vraag | CharacterString |  |
| wet | Wet |  |



### Beschikking
> **Definitie Beschikking:** 
>
> In het bestuursrecht: Een beslissing van een overheidsorgaan in een concreet geval, bijvoorbeeld het verlenen van een bouwvergunning. In het civiele recht: een rechterlijke uitspraak in een procedure die begint met een verzoekschrift.

??? info "Kenmerken Model Beschikking"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Beschikking |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-04-23 16:56:03 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_71D7E96D\_641A\_4b6a\_A325\_DED07C3B5836 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Beschikking |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-c481e8b8-f7d7-4979-b767-ebf2a9b04712](https://gemmaonline.nl/index.php/GEMMA/id-c481e8b8-f7d7-4979-b767-ebf2a9b04712) |
    | gemma_definitie | In het bestuursrecht: Een beslissing van een overheidsorgaan in een concreet geval, bijvoorbeeld het verlenen van een bouwvergunning. In het civiele recht: een rechterlijke uitspraak in een procedure die begint met een verzoekschrift. |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Beschikking

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| datumAfgifte | Date |  |
| code | CharacterString |  |
| grondslagen | Integer |  |
| commentaar | CharacterString |  |
| wet | Wet |  |



### Beschikkingsoort
> **Definitie Beschikkingsoort:** 
>
> Typering van een beschikking

??? info "Kenmerken Model Beschikkingsoort"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Beschikkingsoort |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-06-13 14:01:26 |
    | modified | 2025-12-22 15:26:48 |
    | id | EAID\_FD14E04F\_26A1\_42ba\_8E47\_5F43AF539877 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Beschikkingsoort

| Attribute | Datatype | Description |
| :--- | :--- | :--- |



### Beschikte Voorziening
> **Definitie Beschikte Voorziening:** 
>
> Een voorziening waarover een beschikking is gedaan.

??? info "Kenmerken Model Beschikte Voorziening"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Beschikte Voorziening |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-06-13 13:58:33 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_975C3DA3\_930A\_49d8\_B54F\_2A560DC2AD5A |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Beschikte Voorziening |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-38610e76-2c3e-429a-b30b-1fd21f05c8fc](https://gemmaonline.nl/index.php/GEMMA/id-38610e76-2c3e-429a-b30b-1fd21f05c8fc) |
    | gemma_definitie | Een voorziening waarover een beschikking is gedaan. |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Beschikte Voorziening

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| omvang | Integer |  |
| eenheid | Eenheid |  |
| frequentie | Frequentie |  |
| wet | Wet |  |
| code | CharacterString |  |
| datumStart | Date |  |
| datumEinde | Date |  |
| leveringsvorm | EnumLeveringsvorm |  |
| status | CharacterString |  |
| redenEinde | CharacterString |  |
| datumEindeOorspronkelijk | Date |  |



### Budgetuitputting
> **Definitie Budgetuitputting:** 
>
> Overzicht van de te verwachte inkomsten en uitgaven over een bepaalde periode

??? info "Kenmerken Model Budgetuitputting"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Budgetuitputting |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2019-09-09 13:49:43 |
    | modified | 2026-12-02 16:21:48 |
    | id | EAID\_679162ED\_0B45\_4fb2\_B16E\_421C25A107F5 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Budgetuitputting

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| datum | Date |  |
| uitgenutBedrag | Bedrag |  |



### Declaratie
> **Definitie Declaratie:** 
>
> Een opgave van te vergoeden kosten.

??? info "Kenmerken Model Declaratie"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Declaratie |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Ashkan Ashkpour |
    | version | 1.12.0 |
    | created | 2021-11-15 14:24:21 |
    | modified | 2026-12-02 16:21:48 |
    | id | EAID\_5E542F35\_E413\_49c4\_8FB7\_335B6BE9667A |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Declaratie |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-645ed017-feb5-40b0-82ae-990745bdb549](https://gemmaonline.nl/index.php/GEMMA/id-645ed017-feb5-40b0-82ae-990745bdb549) |
    | gemma_definitie | Een opgave van te vergoeden kosten. |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Declaratie

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| declaratieBedrag | Bedrag |  |
| datumDeclaratie | Date |  |
| declaratieStatus | Integer |  |



### Declaratieregel
> **Definitie Declaratieregel:** 
>
> Een *declaratieregel* is de **administratieve regel** waarin het **volume van één product of geleverde prestatie** binnen een bepaalde declaratieperiode voor één cliënt wordt vastgelegd.

??? info "Kenmerken Model Declaratieregel"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Declaratieregel |
    | toelichting | Een declaratieregel vormt een afzonderlijke \*\*regelpost binnen een declaratie\*\* en omvat de specificatie van wat er is geleverd (bijvoorbeeld een zorgprestatie of een dienst), \*\*hoeveelheid/volume\*\* daarvan en de periode waarvoor deze levering wordt gedeclareerd aan de betaler (zoals een zorgverzekeraar, gemeente of zorgkantoor). Meerdere regels samen vormen een \*\*declaratie\*\*, maar elke regel correspondeert met één product of prestatie-volume in één declaratieperiode voor één cliënt. Declaratieregels worden gebruikt om de geleverde zorg of diensten \*\*gestructureerd en factureerbaar\*\* te registreren. |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-06-12 15:34:16 |
    | modified | 2026-12-02 16:21:48 |
    | id | EAID\_F73F6BFE\_9CFE\_4497\_80E3\_CADAA344CF69 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Declaratieregel

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| code | CharacterString |  |
| bedrag | Bedrag |  |
| datumStart | Date |  |
| datumEinde | Date |  |



### Leefgebied
> **Definitie Leefgebied:** 
>
> Gebied waarin alle activiteiten van een inwoner zich kunnen afspelen

??? info "Kenmerken Model Leefgebied"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Leefgebied |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-05-23 15:34:35 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_C55180D9\_A5C3\_4859\_BD88\_7686F5384157 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Leefgebied |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-c80348b6-b173-41ab-9bf6-3a1a780d0fb3](https://gemmaonline.nl/index.php/GEMMA/id-c80348b6-b173-41ab-9bf6-3a1a780d0fb3) |
    | gemma_definitie | Gebied waarin alle activiteiten van een inwoner zich kunnen afspelen |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Leefgebied

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| naam | CharacterString |  |



### Levering
> **Definitie Levering:** 
>
> 
> Levering van zorg door leverancier. Is in het geval van resultaatverplichting steeds: 1 stuk
> In PxQ uren maal tarief

??? info "Kenmerken Model Levering"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Levering |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.14.0 |
    | created | 2018-04-23 14:46:17 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_F0CE97B6\_3004\_4424\_A0AA\_5034BC0144D1 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Levering |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-cc667191-bb35-45a0-a231-504b663b70f1](https://gemmaonline.nl/index.php/GEMMA/id-cc667191-bb35-45a0-a231-504b663b70f1) |
    | gemma_definitie | Levering van zorg door leverancier. Is in het geval van resultaatverplichting steeds: 1 stuk<br>In PxQ uren maal tarief |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Levering

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| eenheid | Eenheid |  |
| frequentie | Frequentie |  |
| omvang | Integer |  |
| code | CharacterString |  |
| datumStart | Date |  |
| datumStop | Date |  |
| stopreden | CharacterString |  |



### Leveringsvorm
> **Definitie Leveringsvorm:** 
>
> Zorg die onder de Wlz, de Zvw-Wijkverpleging of de Wmo 2015 valt, kan aan personen als zorg in natura (zin) worden geleverd of bekostigd worden uit een persoonsgebonden budget (pgb).

??? info "Kenmerken Model Leveringsvorm"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Leveringsvorm |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-04-23 16:43:06 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_F35DA519\_FA0C\_48ae\_9EFC\_C4EBEC4BF144 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Leveringsvorm

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| naam | CharacterString |  |
| wet | Wet |  |
| leveringsvormCode | CharacterString |  |



### Melding Eigen bijdrage
> **Definitie Melding Eigen bijdrage:** 
>
> Aangifte van de evetuele eigen bijdrage

??? info "Kenmerken Model Melding Eigen bijdrage"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Melding Eigen bijdrage |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2019-09-09 13:33:02 |
    | modified | 2025-12-22 15:26:48 |
    | id | EAID\_A9D093FB\_B3D1\_46e5\_B263\_6C4D61F0C5D1 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Melding Eigen bijdrage |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-57035c38-5be2-432e-88aa-ba59029c984c](https://gemmaonline.nl/index.php/GEMMA/id-57035c38-5be2-432e-88aa-ba59029c984c) |
    | gemma_definitie | Aangifte van de evetuele eigen bijdrage |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Melding Eigen bijdrage

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| datumStart | Date |  |
| datumStop | Date |  |



### PGB-Toekenning
> **Definitie PGB-Toekenning:** 
>
> 
> Betreft alleen toegekende voorzieningen met als leveringsvorm PGB
> Opgebouwd op basis van het TKB (Toekenninsgbericht) aan het SVB, en het BAB-bericht (budgetafsluiting). zie: https://istandaarden.nl/istandaarden/ipgb

??? info "Kenmerken Model PGB-Toekenning"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | PGB-Toekenning |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.14.0 |
    | created | 2019-09-09 13:42:53 |
    | modified | 2026-12-02 16:21:48 |
    | id | EAID\_84FE9B56\_158D\_4b65\_BCC1\_5FE29D071FCC |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | PGB-Toekenning |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-2cc8ad38-97f9-4462-83af-cb5556bffd88](https://gemmaonline.nl/index.php/GEMMA/id-2cc8ad38-97f9-4462-83af-cb5556bffd88) |
    | gemma_definitie | Betreft alleen toegekende voorzieningen met als leveringsvorm PGB<br>Opgebouwd op basis van het TKB (Toekenninsgbericht) aan het SVB, en het BAB-bericht (budgetafsluiting). zie: https://istandaarden.nl/istandaarden/ipgb |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype PGB-Toekenning

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| datumToekenning | Date |  |
| budget | Bedrag |  |
| datumEinde | Date |  |



### Score
> **Definitie Score:** 
>
> Het aantal behaalde punten

??? info "Kenmerken Model Score"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Score |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-05-23 15:40:08 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_5A367DA9\_DE05\_4b3b\_954D\_24271FD4FB76 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Score |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-75a56fd7-b2b2-4a08-9b09-8235d4592cae](https://gemmaonline.nl/index.php/GEMMA/id-75a56fd7-b2b2-4a08-9b09-8235d4592cae) |
    | gemma_definitie | Het aantal behaalde punten |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Score

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| datum | Date |  |



### Scoresoort
> **Definitie Scoresoort:** 
>
> Typologie van score

??? info "Kenmerken Model Scoresoort"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Scoresoort |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-05-23 15:34:03 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_653EA248\_1547\_4f8b\_B026\_B44FEEC711B2 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Scoresoort

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| niveau | Integer |  |



### Tarief
> **Definitie Tarief:** 
>
> Hoogte van een bedrag voor een bepaald product of dient

??? info "Kenmerken Model Tarief"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Tarief |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-06-13 14:26:29 |
    | modified | 2026-12-02 16:21:48 |
    | id | EAID\_57F01465\_EE56\_4c33\_9BD9\_8DB351A2C530 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Tarief |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-a842e972-764b-4dd8-ad79-f537d4e68565](https://gemmaonline.nl/index.php/GEMMA/id-a842e972-764b-4dd8-ad79-f537d4e68565) |
    | gemma_definitie | Hoogte van een bedrag voor een bepaald product of dient |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch | [http://www.wikidata.org/entity/Q736288](http://www.wikidata.org/entity/Q736288) |

Attributen van objecttype Tarief

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| datumStart | Date |  |
| datumEinde | Date |  |
| bedrag | Bedrag |  |
| wet | Wet |  |
| eenheid | Eenheid |  |



### Team
> **Definitie Team:** 
>
> Een groep personen die door middel van samenwerking een gezamenlijk doel nastreeft, waarbij de teamleden afhankelijk van elkaar zijn om het doel te bereiken.

??? info "Kenmerken Model Team"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Team |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-06-13 11:54:40 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_909A4134\_4697\_481e\_9110\_6386D0F6CAAD |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Team |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-016ea33a-4ba2-45d7-ae45-616eeedcc567](https://gemmaonline.nl/index.php/GEMMA/id-016ea33a-4ba2-45d7-ae45-616eeedcc567) |
    | gemma_definitie | Een groep personen die door middel van samenwerking een gezamenlijk doel nastreeft, waarbij de teamleden afhankelijk van elkaar zijn om het doel te bereiken. |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch | [http://www.wikidata.org/entity/Q327245](http://www.wikidata.org/entity/Q327245) |

Attributen van objecttype Team

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| naam | CharacterString |  |
| omschrijving | CharacterString |  |



### Toewijzing
> **Definitie Toewijzing:** 
>
> Toewijzing die door gemeente aan zorgaanbieder wordt gestuurd. zie https://informatiemodel.istandaarden.nl/2019/views/view_274300.html

??? info "Kenmerken Model Toewijzing"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Toewijzing |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-04-23 16:56:03 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_01ECE551\_A7B0\_4b99\_B6E7\_F654D6AC15D5 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Toewijzing |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-53cc8281-81c1-40c8-901d-2751e34ea367](https://gemmaonline.nl/index.php/GEMMA/id-53cc8281-81c1-40c8-901d-2751e34ea367) |
    | gemma_definitie | Toewijzing die door gemeente aan zorgaanbieder wordt gestuurd. zie https://informatiemodel.istandaarden.nl/2019/views/view\_274300.html |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Toewijzing

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| toewijzingnummer | Integer |  |
| datumToewijzing | Date |  |
| datumStartToewijzing | Date |  |
| datumEindeToewijzing | Date |  |
| redenWijziging | Integer |  |
| omvang | Integer |  |
| commentaar | CharacterString |  |
| eenheid | Eenheid |  |
| frequentie | Frequentie |  |
| datumAanschaf | Date |  |
| code | CharacterString |  |
| wet | Wet |  |



### Verplichting Wmo Jeugd
> **Definitie Verplichting Wmo Jeugd:** 
>
> *Verplichting Wmo Jeugd* is de wettelijke plicht van gemeenten om inwoners ondersteuning, hulp of zorg te bieden wanneer zij dat nodig hebben op grond van de Wet maatschappelijke ondersteuning (Wmo) en de Jeugdwet.

??? info "Kenmerken Model Verplichting Wmo Jeugd"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Verplichting Wmo Jeugd |
    | toelichting | Onder de \*\*Wmo 2015\*\* zijn gemeenten verplicht om \*\*maatschappelijke ondersteuning en jeugdhulp\*\* te bieden aan inwoners die niet op eigen kracht zelfredzaam zijn of ondersteuning nodig hebben om mee te doen in de samenleving. Voor de \*\*Jeugdwet\*\* geldt dat gemeenten verantwoordelijk zijn voor alle vormen van jeugdhulp voor jeugdigen en hun ouders binnen de wettelijke kaders, inclusief begeleiding, opvoedingsondersteuning en behandeling bij psychische of opgroeiproblemen. Deze \*\*verplichting is wettelijk vastgelegd\*\* en geeft gemeenten de taak om passende ondersteuning te realiseren zodra daar behoefte aan blijkt. |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Ashkan Ashkpour |
    | version | 1.12.0 |
    | created | 2023-07-27 15:34:06 |
    | modified | 2026-12-02 16:21:48 |
    | id | EAID\_EC0FB9CB\_B407\_49b4\_8FCF\_8837E7A72DA9 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Verplichting WMO Jeugd |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-7c5fd54e-88dd-4738-95ec-5164d6c6af35](https://gemmaonline.nl/index.php/GEMMA/id-7c5fd54e-88dd-4738-95ec-5164d6c6af35) |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Verplichting Wmo Jeugd

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| budgetsoortgroep | Integer |  |
| Budgetsoort | Integer |  |
| Feitelijke Einddatum | Date |  |
| verplichtingsoort | Integer |  |
| Periodiciteit | Integer |  |
| Einddatumgepland | Date |  |
| Jaar | Integer |  |



### Verzoek om Toewijzing
> **Definitie Verzoek om Toewijzing:** 
>
> Verzoek tot toewijzing dat vanuit leverancier (via H10-portal) aan de gemeente wordt gestuurd. Zie https://informatiemodel.istandaarden.nl/2019/views/view_274300.html

??? info "Kenmerken Model Verzoek om Toewijzing"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Verzoek om Toewijzing |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.14.0 |
    | created | 2019-09-09 11:59:36 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_9F392B0B\_1654\_4b4e\_9261\_F0A90DA1F7BD |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Verzoek om Toewijzing |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-e643dc04-a205-421d-ab23-c6da046b1642](https://gemmaonline.nl/index.php/GEMMA/id-e643dc04-a205-421d-ab23-c6da046b1642) |
    | gemma_definitie | Verzoek tot toewijzing dat vanuit leverancier (via H10-portal) aan de gemeente wordt gestuurd. Zie https://informatiemodel.istandaarden.nl/2019/views/view\_274300.html |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Verzoek om Toewijzing

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| referentieAanbieder | CharacterString |  |
| beschikkingsnummer | CharacterString |  |
| datumIngangBeschikking | Date |  |
| datumIngangToewijzing | Date |  |
| datumEindeToewijzing | Date |  |
| volume | Integer |  |
| eenheid | Eenheid |  |
| frequentie | Frequentie |  |
| verwijzer | CharacterString |  |
| raamcontract | Boolean |  |
| commentaar | CharacterString |  |
| datumOntvangst | Date |  |
| soortVerwijzer | Soort Verwijzer |  |



### Voorziening
> **Definitie Voorziening:** 
>
> Middel om services/maatregelen in te vullen.

??? info "Kenmerken Model Voorziening"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Voorziening |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-04-23 16:56:03 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_EAAF2F59\_6BC0\_4243\_B126\_A8E604B32C5E |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Voorziening |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-8ffe8caf-2af7-47e5-acc5-c4e6fd5f38b1](https://gemmaonline.nl/index.php/GEMMA/id-8ffe8caf-2af7-47e5-acc5-c4e6fd5f38b1) |
    | gemma_definitie | Middel om services/maatregelen in te vullen. |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Voorziening

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| productcode | CharacterString |  |
| naam | CharacterString |  |
| omschrijving | CharacterString |  |
| wet | Wet |  |
| code | CharacterString |  |
| afhandelwijze | CharacterString |  |



### Voorzieningsoort
> **Definitie Voorzieningsoort:** 
>
> Typering van een voorziening

??? info "Kenmerken Model Voorzieningsoort"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Voorzieningsoort |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-06-13 14:31:08 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_462E3982\_56C3\_4442\_BE2F\_2C23A7ED6015 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Voorzieningsoort

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| naam | CharacterString |  |
| omschrijving | CharacterString |  |
| wet | Wet |  |
| code | CharacterString |  |
| productcode | CharacterString |  |
| productcategoriecode | CharacterString |  |
| productcategorie | CharacterString |  |



### Zelfredzaamheidmatrix
> **Definitie Zelfredzaamheidmatrix:** 
>
> Een geordend systeem waarbij aan elf domeinen van het dagelijks leven (zoals inkomen en dagbesteding; zie figuur) een waarde voor zelfredzaamheid wordt toegekend.

??? info "Kenmerken Model Zelfredzaamheidmatrix"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Zelfredzaamheidmatrix |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-05-23 15:20:43 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_6C27D3D1\_FBCE\_4504\_AF1E\_48B4A4CB02EA |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Zelfredzaamheidmatrix |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-4f3a28d3-464a-42c3-97e1-39231e5f7bf1](https://gemmaonline.nl/index.php/GEMMA/id-4f3a28d3-464a-42c3-97e1-39231e5f7bf1) |
    | gemma_definitie | Een geordend systeem waarbij aan elf domeinen van het dagelijks leven (zoals inkomen en dagbesteding; zie figuur) een waarde voor zelfredzaamheid wordt toegekend. |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Zelfredzaamheidmatrix

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| naam | CharacterString |  |
| omschrijving | CharacterString |  |
| datumStartGeldigheid | Date |  |
| datumEindeGeldigheid | Date |  |






## Enumeraties Model Jeugd en Wmo Generiek


### Doelgroep
Geen Definitie

Het enumeratie Doelgroep kent de volgende waarden:

* **Asielstatushouder**: 
* **Gezinsvormer**: 
* **Gezinshereniger**: 
* **Geestelijk bedienaar**: 
* **Gezinsvormer met Asielstatushouder**: 
* **Gezinshereniger met Asielstatushouder**: 
* **Overig**: 


De enumeratie Doelgroep heeft de volgende kenmerken:

??? info "Kenmerken Model Doelgroep"

    | Kenmerk | Waarde |
    | :--- | :------ |
    | name | Doelgroep |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author |  |
    | version | 1.10.0 |
    | created | 2025-03-26 11:12:49 |
    | modified | 2025-12-22 15:26:48 |
    | id | EAID\_A9985186\_A6B8\_4414\_8334\_A2CA12D5AC94 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |


### Eenheid
Geen Definitie

Het enumeratie Eenheid kent de volgende waarden:

* **Minuut**: 
* **Uur**: 
* **Etmaal**: 
* **Dagdeel (4 uur)**: 
* **Stuks (output)**: 
* **Euro's**: 
* **Stuks (inspanning)**: 
* **Onbekend**: 
* **Leeg**: 


De enumeratie Eenheid heeft de volgende kenmerken:

??? info "Kenmerken Model Eenheid"

    | Kenmerk | Waarde |
    | :--- | :------ |
    | name | Eenheid |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author |  |
    | version | 1.10.0 |
    | created | 2025-03-26 11:12:49 |
    | modified | 2026-10-28 19:50:16 |
    | id | EAID\_838B4669\_4F50\_4835\_ABA8\_03E3FCE48184 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |


### Frequentie
Geen Definitie

Het enumeratie Frequentie kent de volgende waarden:

* **Per dag**: 
* **Per week**: 
* **Per 4 weken**: 
* **Per maand**: 
* **Per jaar**: 
* **Binnen geldigheid Beschikking**: Frequentie bij beschikking conform iWmo 2.0 zie https://www.istandaarden.nl/ibieb/functionele-uitwerking-release-iwmo-20
* **Leeg**: 
* **Onbekend**: 


De enumeratie Frequentie heeft de volgende kenmerken:

??? info "Kenmerken Model Frequentie"

    | Kenmerk | Waarde |
    | :--- | :------ |
    | name | Frequentie |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author |  |
    | version | 1.10.0 |
    | created | 2025-03-26 11:12:49 |
    | modified | 2025-12-22 15:26:48 |
    | id | EAID\_8640ED99\_341B\_4f10\_A335\_9324459F19B3 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |


### EnumLeveringsvorm
Geen Definitie

Het enumeratie EnumLeveringsvorm kent de volgende waarden:

* **ZIN**: 
* **PGB**: 
* **Onbekend**: 
* **Leeg**: 


De enumeratie EnumLeveringsvorm heeft de volgende kenmerken:

??? info "Kenmerken Model EnumLeveringsvorm"

    | Kenmerk | Waarde |
    | :--- | :------ |
    | name | EnumLeveringsvorm |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author |  |
    | version | 1.10.0 |
    | created | 2025-03-26 11:12:49 |
    | modified | 2026-10-28 19:09:51 |
    | id | EAID\_DC1D1F90\_E28B\_4fb7\_A5E1\_C2F76132BE12 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |


### Soort Verwijzer
Geen Definitie

Het enumeratie Soort Verwijzer kent de volgende waarden:

* **Gemeente**: 
* **Huisarts**: 
* **Jeugdarts**: 
* **Gecertificeerde instelling**: 
* **Medisch specialist**: 
* **Zelfverwijzer / geen verwijzer**: 
* **Rechter, Officier van Justitie, functionaris Justitiële jeugdinrichting**: 
* **Leeg**: 
* **Onbekend**: 


De enumeratie Soort Verwijzer heeft de volgende kenmerken:

??? info "Kenmerken Model Soort Verwijzer"

    | Kenmerk | Waarde |
    | :--- | :------ |
    | name | Soort Verwijzer |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author |  |
    | version | 1.10.0 |
    | created | 2025-03-26 11:12:49 |
    | modified | 2025-12-22 15:26:48 |
    | id | EAID\_44194E25\_4676\_4eb2\_9E97\_F44196438F4B |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |


### Wet
Geen Definitie

Het enumeratie Wet kent de volgende waarden:

* **Niet van toepassing**: 
* **Wmo**: 
* **Jeugdwet**: dere
* **Andere wet**: 
* **Leeg**: 
* **Onbekend**: 
* **Participatiewet PW-I**: 
* **I.O.A.W./I.O.A.Z.**: 
* **Bijzondere Bijstand**: 


De enumeratie Wet heeft de volgende kenmerken:

??? info "Kenmerken Model Wet"

    | Kenmerk | Waarde |
    | :--- | :------ |
    | name | Wet |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author |  |
    | version | 1.10.0 |
    | created | 2025-03-26 11:12:49 |
    | modified | 2025-12-22 15:26:48 |
    | id | EAID\_3CDE785E\_E631\_4f94\_A1A3\_67F721140B1C |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |


