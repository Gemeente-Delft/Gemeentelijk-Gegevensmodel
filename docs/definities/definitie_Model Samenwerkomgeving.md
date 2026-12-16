# Model Samenwerkomgeving
## Inleiding
> **Definitie Model Samenwerkomgeving:** 
>
> Het informatiesubdomein dat gegevens omvat over de digitale samenwerkomgevingen van de gemeente, zoals Microsoft Teams en SharePoint, gericht op teams, hun leden en rollen, kanalen en chatberichten, bestanden, lijsten en de gezamenlijke mailbox met agenda en taken.

??? info "Kenmerken Model Model Samenwerkomgeving"

    | Kenmerk | Waarde |
    | :--- | :------ |
    | name | Model Samenwerkomgeving |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.0 |
    | created | 2026-11-04 14:15:32 |
    | modified | 2026-11-04 14:15:32 |
    | id | EAPK\_74015DE4\_F12B\_4A7D\_A79E\_0A2C1A26D388 |
    

Het model 'Model Samenwerkomgeving' kent de volgende objecttypen:

* **Samenwerkomgeving**: Digitale werkomgeving van een team waarin de leden samenwerken aan bestanden, lijsten en gesprekken, zoals een site in Microsoft Teams of SharePoint. Als in een team een privékanaal wordt aangemaakt, ontstaat een nieuwe samenwerkomgeving met eigen leden en een eigen kanaal.
* **Team**: Groep personen die binnen een samenwerkomgeving samenwerkt, met eigen leden en rollen, kanalen en een gezamenlijke mailbox.
* **Kanaal**: Kanaal binnen een samenwerkomgeving, gewijd aan een onderwerp of deelgroep, waarin teamleden chatberichten uitwisselen.
* **Chatbericht**: Bericht van een teamlid in een kanaal van de samenwerkomgeving.
* **Teamlid**: Interne medewerker of externe persoon die lid is van een team en daarmee rechten heeft in de samenwerkomgeving.
* **Teamlidmaatschap**: Het lidmaatschap van een teamlid van een team, met de rol die het teamlid in dat team heeft.
* **Mailbox**: Mailbox van het team waarin teammails, de teamagenda en teamtaken worden vastgelegd.
* **Emailbericht**: E-mailbericht dat via de mailbox van het team is ontvangen of verzonden.
* **AgendaItem**: Afspraak of gebeurtenis in de gezamenlijke agenda van het team.
* **Teamtaak**: Taak in de gezamenlijke takenlijst van het team, die aan een teamlid kan zijn toegewezen.
* **Bibliotheek**: Logische groepering van bestanden binnen een samenwerkomgeving.
* **Bestand**: Bestand dat in een bibliotheek van de samenwerkomgeving is opgeslagen.
* **Lijst**: Lijst met een groep eigenschappen (kolommen) waarin gegevens binnen de samenwerkomgeving worden vastgelegd.
* **Inhoudstype**: Groep van kenmerken (kolommen) die samen een soort inhoud in een lijst beschrijft.
* **Kolom**: Kenmerk (veld) van een inhoudstype in een lijst.
* **Lijstitem**: Waarde van een kenmerk voor een item in een lijst.


## Objecttypen Model Samenwerkomgeving


### Samenwerkomgeving
> **Definitie Samenwerkomgeving:** 
>
> Digitale werkomgeving van een team waarin de leden samenwerken aan bestanden, lijsten en gesprekken, zoals een site in Microsoft Teams of SharePoint. Als in een team een privékanaal wordt aangemaakt, ontstaat een nieuwe samenwerkomgeving met eigen leden en een eigen kanaal.

??? info "Kenmerken Model Samenwerkomgeving"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Samenwerkomgeving |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.0 |
    | created | 2026-11-04 14:15:32 |
    | modified | 2026-12-02 16:21:48 |
    | id | EAID\_9A534549\_67DA\_4AA6\_8F54\_C428979FF254 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Samenwerkomgeving

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| titel | CharacterString | Titel van de samenwerkomgeving. |
| beschrijving | CharacterString | Beschrijving van de samenwerkomgeving. |
| URL | URI | Locatie van en link naar de samenwerkomgeving. |
| datumCreatie | DateTime | Datum en tijd waarop de samenwerkomgeving is aangemaakt. |
| datumLaatstGebruikt | Date | Datum waarop de samenwerkomgeving voor het laatst is gebruikt. |
| grootte | Real | Opslagruimte die de totale samenwerkomgeving inneemt, in MB. |
| soort | CharacterString | Soort samenwerkomgeving, zoals hubsite, teamsite of communicatiesite. |



### Team
> **Definitie Team:** 
>
> Groep personen die binnen een samenwerkomgeving samenwerkt, met eigen leden en rollen, kanalen en een gezamenlijke mailbox.

??? info "Kenmerken Model Team"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Team |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.0 |
    | created | 2026-11-04 14:15:32 |
    | modified | 2026-11-04 14:15:32 |
    | id | EAID\_974226A0\_B4D1\_4483\_9AD8\_B631AE501F11 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Team

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| naam | CharacterString | Naam van het team. |
| indicatieHoofdteam | Boolean | Indicatie of dit het hoofdteam is waaruit privékanalen zijn afgesplitst. |
| omschrijving | CharacterString | Omschrijving van het team. |



### Kanaal
> **Definitie Kanaal:** 
>
> Kanaal binnen een samenwerkomgeving, gewijd aan een onderwerp of deelgroep, waarin teamleden chatberichten uitwisselen.

??? info "Kenmerken Model Kanaal"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Kanaal |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.0 |
    | created | 2026-11-04 14:15:32 |
    | modified | 2026-11-04 14:15:32 |
    | id | EAID\_2E02B243\_5BB3\_4774\_82DC\_05306C18FF1F |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Kanaal

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| naam | CharacterString | Naam van het kanaal. |
| omschrijving | CharacterString | Omschrijving van het kanaal. |



### Chatbericht
> **Definitie Chatbericht:** 
>
> Bericht van een teamlid in een kanaal van de samenwerkomgeving.

??? info "Kenmerken Model Chatbericht"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Chatbericht |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.0 |
    | created | 2026-11-04 14:15:32 |
    | modified | 2026-11-04 14:15:32 |
    | id | EAID\_8E3ACB9E\_F442\_4711\_A5B0\_03DAB974EF10 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Chatbericht

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| datumCreatie | DateTime | Datum en tijd waarop het bericht is aangemaakt. |
| datumLaatsteWijziging | DateTime | Datum en tijd waarop het bericht voor het laatst is gewijzigd. |
| inhoud | CharacterString | Het bericht zelf. |



### Teamlid
> **Definitie Teamlid:** 
>
> Interne medewerker of externe persoon die lid is van een team en daarmee rechten heeft in de samenwerkomgeving.

??? info "Kenmerken Model Teamlid"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Teamlid |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.0 |
    | created | 2026-11-04 14:15:32 |
    | modified | 2026-11-04 14:15:32 |
    | id | EAID\_D9870EEB\_BEB7\_4338\_8805\_3A169C274713 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Teamlid

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| naam | CharacterString | Naam die wordt getoond. |
| emailadres | CharacterString | E-mailadres van het teamlid; identificeert interne en externe leden uniform. |
| organisatorischeEenheid | CharacterString | Organisatorische eenheid waartoe het teamlid behoort. |



### Teamlidmaatschap
> **Definitie Teamlidmaatschap:** 
>
> Het lidmaatschap van een teamlid van een team, met de rol die het teamlid in dat team heeft.

??? info "Kenmerken Model Teamlidmaatschap"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Teamlidmaatschap |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.0 |
    | created | 2026-11-04 14:15:32 |
    | modified | 2026-11-04 14:15:32 |
    | id | EAID\_569325CE\_96C1\_407B\_BBA9\_F30124846FBE |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Teamlidmaatschap

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| rol | Teamrol | Rechtenrol van het teamlid binnen het team. |
| datumToetreding | Date | Datum waarop het teamlid tot het team is toegetreden. |



### Mailbox
> **Definitie Mailbox:** 
>
> Mailbox van het team waarin teammails, de teamagenda en teamtaken worden vastgelegd.

??? info "Kenmerken Model Mailbox"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Mailbox |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.0 |
    | created | 2026-11-04 14:15:32 |
    | modified | 2026-11-04 14:15:32 |
    | id | EAID\_BE8CB3AF\_7A40\_4A93\_8EA7\_16727425E254 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Mailbox

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| emailadres | CharacterString | E-mailadres van het team. |



### Emailbericht
> **Definitie Emailbericht:** 
>
> E-mailbericht dat via de mailbox van het team is ontvangen of verzonden.

??? info "Kenmerken Model Emailbericht"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Emailbericht |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.0 |
    | created | 2026-11-04 14:15:32 |
    | modified | 2026-11-04 14:15:32 |
    | id | EAID\_CA404AFE\_A4C8\_4E9B\_B8D3\_C3276284338A |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Emailbericht

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| onderwerp | CharacterString | Onderwerp van het e-mailbericht. |
| datumVerzonden | DateTime | Datum en tijd waarop het e-mailbericht is verzonden. |
| afzender | CharacterString | E-mailadres van de afzender. |



### AgendaItem
> **Definitie AgendaItem:** 
>
> Afspraak of gebeurtenis in de gezamenlijke agenda van het team.

??? info "Kenmerken Model AgendaItem"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | AgendaItem |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.0 |
    | created | 2026-11-04 14:15:32 |
    | modified | 2026-11-04 14:15:32 |
    | id | EAID\_727748CF\_ABD4\_459A\_81B2\_9B9630633D1D |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype AgendaItem

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| onderwerp | CharacterString | Onderwerp van het agenda-item. |
| datumTijdBegin | DateTime | Datum en tijd waarop het agenda-item begint. |
| datumTijdEinde | DateTime | Datum en tijd waarop het agenda-item eindigt. |
| locatie | CharacterString | Locatie van het agenda-item. |



### Teamtaak
> **Definitie Teamtaak:** 
>
> Taak in de gezamenlijke takenlijst van het team, die aan een teamlid kan zijn toegewezen.

??? info "Kenmerken Model Teamtaak"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Teamtaak |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.0 |
    | created | 2026-11-04 14:15:32 |
    | modified | 2026-11-04 14:15:32 |
    | id | EAID\_2F3575C4\_210D\_4C4A\_9042\_4BA7407DB501 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Teamtaak

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| titel | CharacterString | Titel van de taak. |
| status | CharacterString | Status van de taak, zoals niet gestart, bezig of afgerond. |
| datumGereed | Date | Datum waarop de taak gereed moet zijn. |



### Bibliotheek
> **Definitie Bibliotheek:** 
>
> Logische groepering van bestanden binnen een samenwerkomgeving.

??? info "Kenmerken Model Bibliotheek"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Bibliotheek |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.0 |
    | created | 2026-11-04 14:15:32 |
    | modified | 2026-11-04 14:15:32 |
    | id | EAID\_17834333\_0475\_4FE7\_93EB\_8E2FB5325D79 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Bibliotheek

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| naam | CharacterString | Naam van de bibliotheek. |



### Bestand
> **Definitie Bestand:** 
>
> Bestand dat in een bibliotheek van de samenwerkomgeving is opgeslagen.

??? info "Kenmerken Model Bestand"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Bestand |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.0 |
    | created | 2026-11-04 14:15:32 |
    | modified | 2026-12-02 16:21:48 |
    | id | EAID\_7F2B6EBA\_2084\_4C69\_B200\_4BAFE5238BA5 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Bestand

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| naam | CharacterString | Naam van het bestand. |
| bestandstype | CharacterString | Bestandsformaat (mimetype). |
| grootte | Real | Grootte van het bestand in MB. |
| datumCreatie | DateTime | Datum en tijd waarop het bestand is aangemaakt. |
| datumLaatsteWijziging | DateTime | Datum en tijd waarop het bestand voor het laatst is gewijzigd. |



### Lijst
> **Definitie Lijst:** 
>
> Lijst met een groep eigenschappen (kolommen) waarin gegevens binnen de samenwerkomgeving worden vastgelegd.

??? info "Kenmerken Model Lijst"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Lijst |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.0 |
    | created | 2026-11-04 14:15:32 |
    | modified | 2026-11-04 14:15:32 |
    | id | EAID\_C7CA155E\_4911\_4173\_A864\_7E3510F2AC19 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Lijst

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| naam | CharacterString | Naam van de lijst. |



### Inhoudstype
> **Definitie Inhoudstype:** 
>
> Groep van kenmerken (kolommen) die samen een soort inhoud in een lijst beschrijft.

??? info "Kenmerken Model Inhoudstype"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Inhoudstype |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.0 |
    | created | 2026-11-04 14:15:32 |
    | modified | 2026-11-04 14:15:32 |
    | id | EAID\_721965B5\_FCBC\_4C01\_9919\_E4C87E8D15AF |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Inhoudstype

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| naam | CharacterString | Naam van het inhoudstype. |



### Kolom
> **Definitie Kolom:** 
>
> Kenmerk (veld) van een inhoudstype in een lijst.

??? info "Kenmerken Model Kolom"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Kolom |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.0 |
    | created | 2026-11-04 14:15:32 |
    | modified | 2026-11-04 14:15:32 |
    | id | EAID\_FF1774A2\_CB56\_45EC\_B847\_29DEEE99004E |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Kolom

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| naam | CharacterString | Naam van de kolom. |
| datatype | CharacterString | Datatype van de kolom. |



### Lijstitem
> **Definitie Lijstitem:** 
>
> Waarde van een kenmerk voor een item in een lijst.

??? info "Kenmerken Model Lijstitem"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Lijstitem |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.0 |
    | created | 2026-11-04 14:15:32 |
    | modified | 2026-11-04 14:15:32 |
    | id | EAID\_0D7B8E23\_6FA4\_48E4\_B48F\_4FA2324983D6 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Lijstitem

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| waarde | CharacterString | Waarde van een veld in een lijst. |






## Enumeraties Model Samenwerkomgeving


### Teamrol
Rechtenrol die een teamlid binnen een team heeft.

Het enumeratie Teamrol kent de volgende waarden:

* **eigenaar**: 
* **lid**: 
* **gast**: 


De enumeratie Teamrol heeft de volgende kenmerken:

??? info "Kenmerken Model Teamrol"

    | Kenmerk | Waarde |
    | :--- | :------ |
    | name | Teamrol |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Arjen Brienen |
    | version | 1.0 |
    | created | 2026-11-04 14:15:32 |
    | modified | 2026-11-04 14:15:32 |
    | id | EAID\_2E3B2394\_E3B1\_4741\_BF87\_F0FCD83855BE |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |


