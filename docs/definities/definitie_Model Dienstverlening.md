# Model Dienstverlening
## Inleiding
> **Definitie Model Dienstverlening:** 
>
> Het informatiedomein dat gegevens omvat over meldingen, aanvragen, baliecontacten, telefonische afhandeling en digitale interacties die faciliterend zijn voor andere domeinen.

??? info "Kenmerken Model Model Dienstverlening"

    | Kenmerk | Waarde |
    | :--- | :------ |
    | name | Model Dienstverlening |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.5 |
    | created | 2018-04-16 13:48:36 |
    | modified | 2025-12-22 15:26:59 |
    | id | EAPK\_7F780248\_C88C\_450f\_8318\_98C5020AB372 |
    

Het model 'Model Dienstverlening' kent de volgende objecttypen:

* **Aanvraagdata**: 
> Bron: GEN\_REQ\_DATA
> ID: REQ\_DATA icm VELD\_NAAM
* **AanvraagOfMelding**: 
> Komt overeen met een VJV
> Bron: GEM\_VJV (Distinct op REQ\_ID)
> ID: REQ\_ID
* **Afspraakstatus**: de toestand van de afspraak
* **Artikel**: Tekst die is gemaakt om gepubliceerd te worden als een onafhankelijk deel van een tijdschrift, krant, encyclopedie of ander werk
* **Balieafspraak**: Balieafspraken zijn afspraken voor een klantcontact. Dit ongeacht of deze werkelijk heeft plaatsgevonden of gaat plaatsvinden, soms liggen deze in de toekomst of is iemand niet op komen dagen, of iets anders waardoor het klantcontact nog niet heeft plaatsgevonden.
* **ExterneBron**: Bron buiten de eigen organisatie
* **Formuliersoort**: 
> Bron: GEM\_FORM
> ID: FORM\_ID
* **Formuliersoortveld**: 
> Bron: GEM\_VELD
> ID: FORM\_ID en VELD\_NAAM
* **Klantbeoordeling**: goed- of afkeurende uitspraak; = mening, opvatting
* **Klantbeoordelingreden**: Reden voor de beoordeling
* **MOR-AanvraagOfMelding**: Bericht van een inwoner over een gebrek of opvallendheid in de openbare ruimte
* **Onderwerp**: 
> Bron: GEM\_VJV\_ONDERWERP
> ID: ONDERWERP\_ID
* **ProductOfDienst**: Bron: QP_CALENDAR.CFM_SERVICES
* **Telefoononderwerp**: Onderwerp waarover het telefooncontact gaat
* **Telefoonstatus**: 
> ABANDONEDALERTING: “Opgehangen tijdens overgaan telefoon”
> DROPPEDCANCELED: “Opgehangen door systeem”
> ABANDONEDQUEUED: “Opgehangen tijdens wachten, zonder boodschap. ”
> CONNECTEDDIRECT: “Direct verbonden”
> CONNECTEDQUEUEDANNOUNCE: “Verbonden na wachtrij met boodschap”
> AbandonedQUEUEDANNOUNCE: “Opgehangen in wachtrij met boodschap”
> DroppedBusy: “Opgehangen door systeem, te druk”
> REJECTED: “Geweigerd door systeem”
> Droppedoverload: “Opgehangen door systeem vanwege overbelasting”
* **Telefoontje**: De telefoontgesprekken zijn alle keren dat iemand naar de gemeente belt en het telefoonsysteem neemt deze telefoongesprekken aan. Ongeacht of iemand daarna ophangt, door het systeem uit de wachtrij wordt gezet, doorverbonden wordt met een derde partij of er werkelijk wordt opgenomen.


## Objecttypen Model Dienstverlening


### Aanvraagdata
> **Definitie Aanvraagdata:** 
>
> 
> Bron: GEN\_REQ\_DATA
> ID: REQ\_DATA icm VELD\_NAAM

??? info "Kenmerken Model Aanvraagdata"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Aanvraagdata |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.14.0 |
    | created | 2018-04-25 16:41:17 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_1F68C981\_7E16\_4368\_8867\_CA00AEB08A04 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Aanvraagdata |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-6f15e2ca-531d-4879-b087-f43559d8c3fd](https://gemmaonline.nl/index.php/GEMMA/id-6f15e2ca-531d-4879-b087-f43559d8c3fd) |
    | gemma_definitie | Bron: GEN\_REQ\_DATA<br>ID: REQ\_DATA icm VELD\_NAAM |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Aanvraagdata

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| veld | CharacterString |  |
| data | CharacterString |  |



### AanvraagOfMelding
> **Definitie AanvraagOfMelding:** 
>
> 
> Komt overeen met een VJV
> Bron: GEM\_VJV (Distinct op REQ\_ID)
> ID: REQ\_ID

??? info "Kenmerken Model AanvraagOfMelding"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | AanvraagOfMelding |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.14.0 |
    | created | 2018-04-16 14:11:57 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_8E6BAEF8\_1878\_400f\_9244\_23575BD41EAB |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | AanvraagOfMelding |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-f14fa1cf-f2c7-4bd6-862d-28ff1616a882](https://gemmaonline.nl/index.php/GEMMA/id-f14fa1cf-f2c7-4bd6-862d-28ff1616a882) |
    | gemma_definitie | Komt overeen met een VJV<br>Bron: GEM\_VJV (Distinct op REQ\_ID)<br>ID: REQ\_ID |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype AanvraagOfMelding

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| afgehandeld | Boolean |  |
| kanaal | CharacterString |  |
| soort | CharacterString | Sluit aan op soorten uit Suite4Omgevingsdiensten: aanvraag, melding.... |
| datumAfhandeling | Date |  |
| categorie | CharacterString |  |
| identificatie | CharacterString |  |
| onderwerp | CharacterString |  |
| status | CharacterString |  |
| subcategorie | CharacterString |  |
| datumAanmaak | Date |  |
| categoriecode | CharacterString |  |
| datumBeginStatus | Date |  |
| datumEindeStatus | Date |  |
| hoofdcategorie | CharacterString |  |
| hoofdcategoriecode | CharacterString |  |
| onderwerpcode | CharacterString |  |
| statuscode | CharacterString |  |
| statusVolgorde | CharacterString |  |
| subcategoriecode | CharacterString |  |
| datumEersteReactie | DateTime | De datum en tijd waarop een behandelaar een eerste reactie op de aanvraag of melding heeft gegeven. |
| indicatieHogePrioriteit | Boolean | Indicatie of de aanvraag of melding met spoed opgepakt dient te worden. |
| datumNormAfhandeling | DateTime | De datum en tijd waarop volgens de geldende servicenorm redelijkerwijs verwacht mag worden dat de aanvraag of melding is behandeld (normtijd). |
| resultaat | CharacterString | Het uiteindelijke resultaat van de aanvraag of melding, zoals opgelost of buiten behandeling gelaten. |



### Afspraakstatus
> **Definitie Afspraakstatus:** 
>
> de toestand van de afspraak

??? info "Kenmerken Model Afspraakstatus"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Afspraakstatus |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.14.0 |
    | created | 2018-10-31 10:59:24 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_5AA9821A\_A88A\_480b\_9950\_70FE017593B3 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Afspraakstatus |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-93731fcf-2b7f-42f2-9f94-6f6f80ce0067](https://gemmaonline.nl/index.php/GEMMA/id-93731fcf-2b7f-42f2-9f94-6f6f80ce0067) |
    | gemma_definitie | de toestand van de afspraak |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Afspraakstatus

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| status | CharacterString |  |



### Artikel
> **Definitie Artikel:** 
>
> Tekst die is gemaakt om gepubliceerd te worden als een onafhankelijk deel van een tijdschrift, krant, encyclopedie of ander werk

??? info "Kenmerken Model Artikel"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Artikel |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-04-16 13:48:36 |
    | modified | 2025-12-22 15:26:59 |
    | id | EAID\_F38E71BC\_DDA2\_4a9c\_A438\_C486EC4C4646 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Artikel |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-1054f6c9-2c53-4bf9-ad9f-04851ce71a4a](https://gemmaonline.nl/index.php/GEMMA/id-1054f6c9-2c53-4bf9-ad9f-04851ce71a4a) |
    | gemma_definitie | Tekst die is gemaakt om gepubliceerd te worden als een onafhankelijk deel van een tijdschrift, krant, encyclopedie of ander werk |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Artikel

| Attribute | Datatype | Description |
| :--- | :--- | :--- |



### Balieafspraak
> **Definitie Balieafspraak:** 
>
> Balieafspraken zijn afspraken voor een klantcontact. Dit ongeacht of deze werkelijk heeft plaatsgevonden of gaat plaatsvinden, soms liggen deze in de toekomst of is iemand niet op komen dagen, of iets anders waardoor het klantcontact nog niet heeft plaatsgevonden.

??? info "Kenmerken Model Balieafspraak"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Balieafspraak |
    | toelichting | Dit ongeacht of deze werkelijk heeft plaatsgevonden of gaat plaatsvinden, soms liggen deze in de toekomst of is iemand niet op komen dagen, of iets anders waardoor het klantcontact nog niet heeft plaatsgevonden. |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-10-31 10:43:28 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_631FEEF1\_88D3\_4d18\_ADB2\_BF999068493E |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Balieafspraak |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-8fd2ff34-a208-4924-bec3-b5ee7e5e7a18](https://gemmaonline.nl/index.php/GEMMA/id-8fd2ff34-a208-4924-bec3-b5ee7e5e7a18) |
    | gemma_definitie | Balieafspraken zijn afspraken voor een klantcontact. Dit ongeacht of deze werkelijk heeft plaatsgevonden of gaat plaatsvinden, soms liggen deze in de toekomst of is iemand niet op komen dagen, of iets anders waardoor het klantcontact nog niet heeft plaatsgevonden. |
    | gemma_toelichting | Dit ongeacht of deze werkelijk heeft plaatsgevonden of gaat plaatsvinden, soms liggen deze in de toekomst of is iemand niet op komen dagen, of iets anders waardoor het klantcontact nog niet heeft plaatsgevonden. |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Balieafspraak

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| starttijdGepland | DateTime |  |
| tijdAangemaakt | DateTime |  |
| toelichting | CharacterString |  |
| tijdsduurGepland | Integer | Werkelijke tijdsduur in minuten |
| wachttijdTotaal | Integer | Wachttijd inclusief de tijd dat iemand te vroeg voor de afspraak verschijnt en de tijd dat iemand moet wachten na de geplande starttijd van de afspraak |
| eindtijdGepland | DateTime |  |
| wachttijdVoorStartAfspraak | Integer | Tijdsduur dat iemand te vroeg is voor de afspraak |
| wachttijdNaStartAfspraak | Integer | Tijdsduur die iemand moet wachten na de starttijd van de afspraak |
| werkelijkeTijdsduur | Integer |  |
| notitie | CharacterString |  |



### ExterneBron
> **Definitie ExterneBron:** 
>
> Bron buiten de eigen organisatie

??? info "Kenmerken Model ExterneBron"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | ExterneBron |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-05-15 16:05:32 |
    | modified | 2025-12-22 15:26:59 |
    | id | EAID\_841FC453\_80B3\_4389\_A91F\_9498FDC629CF |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype ExterneBron

| Attribute | Datatype | Description |
| :--- | :--- | :--- |



### Formuliersoort
> **Definitie Formuliersoort:** 
>
> 
> Bron: GEM\_FORM
> ID: FORM\_ID

??? info "Kenmerken Model Formuliersoort"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Formuliersoort |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.14.0 |
    | created | 2018-04-25 16:31:00 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_0567826D\_81EE\_4bbd\_8D62\_3073B74CDF11 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Formuliersoort

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| naam | CharacterString |  |
| onderwerp | CharacterString |  |
| ingebruik | Boolean |  |



### Formuliersoortveld
> **Definitie Formuliersoortveld:** 
>
> 
> Bron: GEM\_VELD
> ID: FORM\_ID en VELD\_NAAM

??? info "Kenmerken Model Formuliersoortveld"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Formuliersoortveld |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.14.0 |
    | created | 2018-04-26 16:48:10 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_E512AEFD\_85FB\_4b57\_82FE\_709221307861 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Formuliersoortveld

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| veldnaam | CharacterString |  |
| veldtype | CharacterString |  |
| helptekst | CharacterString |  |
| maxLengte | Integer |  |
| isVerplicht | Boolean |  |
| label | CharacterString |  |



### Klantbeoordeling
> **Definitie Klantbeoordeling:** 
>
> goed- of afkeurende uitspraak; = mening, opvatting

??? info "Kenmerken Model Klantbeoordeling"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Klantbeoordeling |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Ashkan Ashkpour |
    | version | 1.12.0 |
    | created | 2024-02-05 15:32:39 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_881F95F7\_7096\_49ab\_B1CA\_4D9FA93BB4A9 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Klantbeoordeling

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| ddBeoordeling | Date | datum en tijdstip van de klantbeoordeling |
| beoordeling | CharacterString | cijfer voor de beoordeling (getal tussen 0 en 10) |
| contactOpnemen | Boolean | of de klant het al dan niet goed vind dat naar aanleiding van zijn/haar beoordeling contact wordt opgenomen |
| categorie | CharacterString |  |
| subCategorie | CharacterString |  |
| onderwerp | CharacterString |  |
| kanaal | CharacterString | waar de beoordeling is uitgevoerd, te weten op de website, naar aanleiding van een webformulier of na schriftelijke uitvraag vanuit onze organisatie |



### Klantbeoordelingreden
> **Definitie Klantbeoordelingreden:** 
>
> Reden voor de beoordeling

??? info "Kenmerken Model Klantbeoordelingreden"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Klantbeoordelingreden |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Ashkan Ashkpour |
    | version | 1.12.0 |
    | created | 2024-02-05 15:32:50 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_40394EFE\_AD3E\_4fd9\_B9FC\_AF73442AF625 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Klantbeoordelingreden

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| reden | CharacterString |  |



### MOR-AanvraagOfMelding
> **Definitie MOR-AanvraagOfMelding:** 
>
> Bericht van een inwoner over een gebrek of opvallendheid in de openbare ruimte

??? info "Kenmerken Model MOR-AanvraagOfMelding"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | MOR-AanvraagOfMelding |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Ashkan Ashkpour |
    | version | 1.13.0 |
    | created | 2020-03-23 15:15:46 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_A9B89FF7\_BCED\_49fc\_97A4\_2A98BCED5B17 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype MOR-AanvraagOfMelding

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| locatie | GM_Point |  |
| locatieOmschrijving | CharacterString |  |
| meldingOmschrijving | CharacterString |  |
| meldingTekst | CharacterString |  |
| adres | Adresaanduiding | Het adres van de locatie waarop de melding betrekking heeft. |
| datumIngepland | DateTime | De datum en tijd waarop de behandeling van de melding is ingepland, bijvoorbeeld het uitvlakken van een stoep of het snoeien van een boom. |
| indicatieAnoniem | Boolean | Indicatie of de melding anoniem is gedaan. |



### Onderwerp
> **Definitie Onderwerp:** 
>
> 
> Bron: GEM\_VJV\_ONDERWERP
> ID: ONDERWERP\_ID

??? info "Kenmerken Model Onderwerp"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Onderwerp |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.14.0 |
    | created | 2018-07-05 14:24:43 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_8D758F67\_6085\_4ac7\_BFDC\_8D97AB632A93 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Onderwerp |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-bc793405-f822-4a23-a8dc-74206f1d45df](https://gemmaonline.nl/index.php/GEMMA/id-bc793405-f822-4a23-a8dc-74206f1d45df) |
    | gemma_definitie | Bron: GEM\_VJV\_ONDERWERP<br>ID: ONDERWERP\_ID |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Onderwerp

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| naam | CharacterString |  |
| toelichting | CharacterString |  |
| isActief | Boolean |  |



### ProductOfDienst
> **Definitie ProductOfDienst:** 
>
> Bron: QP_CALENDAR.CFM_SERVICES

??? info "Kenmerken Model ProductOfDienst"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | ProductOfDienst |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-07-05 14:22:55 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_4B871112\_CB41\_4bfb\_BD43\_117C63D31BB4 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | ProductOfDienst |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-724f019e-158f-4404-8b57-3e1eae109fec](https://gemmaonline.nl/index.php/GEMMA/id-724f019e-158f-4404-8b57-3e1eae109fec) |
    | gemma_definitie | Bron: QP\_CALENDAR.CFM\_SERVICES |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype ProductOfDienst

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| naam | CharacterString |  |
| afhandeltijd | Integer | Standaard afhandeltijd in minuten |
| ingebruik | Boolean |  |



### Telefoononderwerp
> **Definitie Telefoononderwerp:** 
>
> Onderwerp waarover het telefooncontact gaat

??? info "Kenmerken Model Telefoononderwerp"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Telefoononderwerp |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.14.0 |
    | created | 2018-11-22 16:24:16 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_48FE13A9\_2204\_4631\_BAEE\_E2D3B10E9A2D |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Telefoononderwerp |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-c604ce01-282e-4d1a-ade9-d1a4c1938f4e](https://gemmaonline.nl/index.php/GEMMA/id-c604ce01-282e-4d1a-ade9-d1a4c1938f4e) |
    | gemma_definitie | Onderwerp waarover het telefooncontact gaat |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Telefoononderwerp

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| onderwerp | CharacterString |  |



### Telefoonstatus
> **Definitie Telefoonstatus:** 
>
> 
> ABANDONEDALERTING: “Opgehangen tijdens overgaan telefoon”
> DROPPEDCANCELED: “Opgehangen door systeem”
> ABANDONEDQUEUED: “Opgehangen tijdens wachten, zonder boodschap. ”
> CONNECTEDDIRECT: “Direct verbonden”
> CONNECTEDQUEUEDANNOUNCE: “Verbonden na wachtrij met boodschap”
> AbandonedQUEUEDANNOUNCE: “Opgehangen in wachtrij met boodschap”
> DroppedBusy: “Opgehangen door systeem, te druk”
> REJECTED: “Geweigerd door systeem”
> Droppedoverload: “Opgehangen door systeem vanwege overbelasting”

??? info "Kenmerken Model Telefoonstatus"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Telefoonstatus |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.14.0 |
    | created | 2018-11-22 16:22:06 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_D8A82A45\_03C3\_44d5\_AF32\_3138A55B2E75 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Telefoonstatus

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| contactConnectionState | CharacterString |  |
| status | CharacterString |  |



### Telefoontje
> **Definitie Telefoontje:** 
>
> De telefoontgesprekken zijn alle keren dat iemand naar de gemeente belt en het telefoonsysteem neemt deze telefoongesprekken aan. Ongeacht of iemand daarna ophangt, door het systeem uit de wachtrij wordt gezet, doorverbonden wordt met een derde partij of er werkelijk wordt opgenomen.

??? info "Kenmerken Model Telefoontje"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Telefoontje |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.12.0 |
    | created | 2018-11-21 16:33:33 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_EEB60E10\_C244\_4176\_AB68\_F0E30759269F |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam | Telefoontje |
    | gemma_type | business-object |
    | gemma_url | [https://gemmaonline.nl/index.php/GEMMA/id-32052c54-e099-47e7-8ded-599537226dfa](https://gemmaonline.nl/index.php/GEMMA/id-32052c54-e099-47e7-8ded-599537226dfa) |
    | gemma_definitie | De telefoontgesprekken zijn alle keren dat iemand naar de gemeente belt en het telefoonsysteem neemt deze telefoongesprekken aan. Ongeacht of iemand daarna ophangt, door het systeem uit de wachtrij wordt gezet, doorverbonden wordt met een derde partij of er werkelijk wordt opgenomen. |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Telefoontje

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| starttijd | DateTime | Het moment dat de telefooncentrale een telefoontje in behandeling neemt. Dit ligt voor de starttijd van het klantcontact |
| eindtijd | DateTime | Het moment dat de telefooncentrale het telefoontjes beeindigd |
| totaleTijdsduur | Integer | Tijd tussen start- en eindtijd van telefoontje |
| trackID | CharacterString |  |
| totaleWachttijd | Integer | De tijd tussen de starttijd van het telefoontje en het moment dat het telefoontje voor het eerst wordt opgenomen, of het telefoontje wordt afgesloten |
| totaleSpreektijd | Integer | De totale tijd dat met een (of meer) medewerkers van de gemeente wordt gebeld. |
| totaleOnHoldTijd | Integer | De totale tijd dat een beller tussen klantcontacten "on hold" wordt gezet. |
| afhandeltijdNaGesprek | Integer | De tijd die de medewerker nodig heeft om het telefoontje af te handelen totdat hij/zij klaar is voor een volgend telefoontje |
| deltaISDNConnectie | Integer | De totale tijd dat er een teelfoonverbinding was minus totale wachttijd, spreektijd en on hold-tijd. |




