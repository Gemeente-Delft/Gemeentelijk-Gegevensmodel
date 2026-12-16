# Metagegevens
## Inleiding
> **Definitie Metagegevens:** 
>
> Geen definitie

??? info "Kenmerken Model Metagegevens"

    | Kenmerk | Waarde |
    | :--- | :------ |
    | name | Metagegevens |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Debat\_E |
    | version | 1.3 |
    | created | 2011-02-15 15:15:28 |
    | modified | 2025-12-22 15:27:01 |
    | id | EAPK\_BB99418E\_DCA8\_493d\_99A2\_67E5EB095ED0 |
    

Het model 'Metagegevens' kent de volgende objecttypen:

* **Brondocumenten**: Indicatie of bij een opname, mutatie of verwijdering van de relatie het brondocument aangeduid wordt op basis waarvan de verandering van de relatie heeft plaatsgevonden en zo ja, de specificatie van de metagegevens waarmee het brondcument aangeduid wordt, zijnde één of meer van de volgende metagegevens: Documentidentificatie, Documentdatum, Documentcode, Documentomschrijving, Document- soort, Documenthouder.
* **FormeleHistorie**: Indicatie of de formele historie van de attribuutsoort te bevragen is. Formele historie geeft aan wanneer in de administratie een verandering is verwerkt van de attribuutwaarde (wanneer was de verandering bekend en is deze verwerkt)
* **InOnderzoek**: De indicatie of te bevragen is dat er twijfel is of is geweest aan de juistheid van de attribuutwaarde en dat een onderzoek wordt of is uitgevoerd naar de juistheid van de attribuutwaarde.
* **MaterieleHistorie**: Indicatie of de materiële historie van de attribuutsoort te bevragen is. Materiële historie geeft aan wanneer een verandering is opgetreden in de werkelijkheid die heeft geleid tot veranderjng van de attribuutwaarde.
* **StrijdigheidOfNietigheid**: De aanduiding of te bevragen is dat de attribuutwaarde strijdig met de openbare orde dan wel nietig is.


## Objecttypen Metagegevens


### Brondocumenten
> **Definitie Brondocumenten:** 
>
> Indicatie of bij een opname, mutatie of verwijdering van de relatie het brondocument aangeduid wordt op basis waarvan de verandering van de relatie heeft plaatsgevonden en zo ja, de specificatie van de metagegevens waarmee het brondcument aangeduid wordt, zijnde één of meer van de volgende metagegevens: Documentidentificatie, Documentdatum, Documentcode, Documentomschrijving, Document- soort, Documenthouder.

??? info "Kenmerken Model Brondocumenten"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | Brondocumenten |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Debat\_E |
    | version | 1.13.0 |
    | created | 2011-02-08 15:04:00 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_C8CE34A2\_362A\_4c99\_A934\_C66A2E6A0793 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype Brondocumenten

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| documentGemeente | Integer | De code uit de gemeentetabel die aangeeft in welke gemeente de ontlening aan of de afleiding uit het document heeft plaatsgevonde |
| akteGemeente | Integer | De code uit de gemeentetabel die aangeeft in welke gemeente de akte in de registers van de burgerlijke stand in Nederland is opgenomen. |
| documentOmschrijving | CharacterString | Beschrijving van het document waaraan de gegevens zijn ontleend of waaruit de gegevens zijn afgeleid |
| datumDocument | Date | De datum waarop het brondocument is vastgesteld, op basis waarvan een opname, mutatie of een verwijdering van gegevens ten aanzien van de entiteit heeft plaatsgevonden |
| documentIdentificatie | CharacterString | De unieke aanduiding van het brondocument op basis waarvan een opname, mutatie of een verwijdering van gegevens ten aanzien van een entiteit heeft plaatsgevonden |



### FormeleHistorie
> **Definitie FormeleHistorie:** 
>
> Indicatie of de formele historie van de attribuutsoort te bevragen is. Formele historie geeft aan wanneer in de administratie een verandering is verwerkt van de attribuutwaarde (wanneer was de verandering bekend en is deze verwerkt)

??? info "Kenmerken Model FormeleHistorie"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | FormeleHistorie |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Debat\_E |
    | version | 1.13.0 |
    | created | 2011-02-08 14:57:38 |
    | modified | 2025-12-22 15:27:01 |
    | id | EAID\_BB4E5922\_F0E8\_40bb\_8BB6\_9B0DC648DD85 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype FormeleHistorie

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| tijdstipRegistratieGegevens | DateTime | De datum en tijd waarop één of meer gegevens van de entiteit gelijktijdig zijn opgenomen in de registratie. |



### InOnderzoek
> **Definitie InOnderzoek:** 
>
> De indicatie of te bevragen is dat er twijfel is of is geweest aan de juistheid van de attribuutwaarde en dat een onderzoek wordt of is uitgevoerd naar de juistheid van de attribuutwaarde.

??? info "Kenmerken Model InOnderzoek"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | InOnderzoek |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Debat\_E |
    | version | 1.13.0 |
    | created | 2011-02-08 14:41:15 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_E4DA500D\_AB53\_4e8a\_B1A5\_411F354F4AD2 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype InOnderzoek

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| aanduidingGegevensInOnderzoek | CharacterString | Een aanduiding waarmee wordt aangegeven dat een onderzoek wordt uitgevoerd naar de juistheid van een of meerdere gegevens van het betreffende object. |



### MaterieleHistorie
> **Definitie MaterieleHistorie:** 
>
> Indicatie of de materiële historie van de attribuutsoort te bevragen is. Materiële historie geeft aan wanneer een verandering is opgetreden in de werkelijkheid die heeft geleid tot veranderjng van de attribuutwaarde.

??? info "Kenmerken Model MaterieleHistorie"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | MaterieleHistorie |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Debat\_E |
    | version | 1.13.0 |
    | created | 2011-02-08 14:50:17 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_3D63DBCE\_3FD5\_4988\_81D5\_93A2D01A9D99 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype MaterieleHistorie

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| datumEindeGeldigheidGegevens | Date | De einddatum van een periode waarin een of meer gegevens die worden bijgehouden over de entiteit een wijziging hebben ondergaan |
| datumBeginGeldigheidGegevens | Date | De begindatum van een periode waarin een of meer gegevens die worden bijgehouden over de entiteit een wijziging hebben ondergaan |



### StrijdigheidOfNietigheid
> **Definitie StrijdigheidOfNietigheid:** 
>
> De aanduiding of te bevragen is dat de attribuutwaarde strijdig met de openbare orde dan wel nietig is.

??? info "Kenmerken Model StrijdigheidOfNietigheid"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | StrijdigheidOfNietigheid |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | Debat\_E |
    | version | 1.13.0 |
    | created | 2011-02-08 14:45:29 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_85741CBC\_594C\_43f9\_A2B5\_C50166F1A461 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype StrijdigheidOfNietigheid

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| aanduidingStrijdigheidNietigheid | CharacterString | De aanduiding dat één of meer gegevens van het object strijdig met de openbare orde dan wel nietig zijn |




