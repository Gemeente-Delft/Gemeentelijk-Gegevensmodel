# Groepattribuutsoort
## Inleiding
> **Definitie Groepattribuutsoort:** 
>
> Geen definitie

??? info "Kenmerken Model Groepattribuutsoort"

    | Kenmerk | Waarde |
    | :--- | :------ |
    | name | Groepattribuutsoort |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | mante\_h |
    | version | 1.3 |
    | created | 2010-10-19 17:22:12 |
    | modified | 2025-12-22 15:27:01 |
    | id | EAPK\_8C03F493\_3B41\_4f2b\_9E64\_2F62244C19B0 |
    

Het model 'Groepattribuutsoort' kent de volgende objecttypen:

* **AfwijkendBuitenlandsCorrespondentieadresRol**: De gegevens van het adres in het buitenland waarop BETROKKENE in zijn/haar ROL in de ZAAK in de regel schriftelijk bereikbaar is indien dat afwijkt van het reguliere buitenlandse correspondentieadres van BETROKKENE
* **AfwijkendCorrespondentiePostadresRol**: De gegevens die tezamen een postbusadres of antwoordnummeradres vormen waarvan BETROKKENE, geen ORGANISATORISCHE EENHEID en MEDEWERKER ziinde, heeft aangegeven schriftelijk bereikbaar te zijn in verband met zijn/haar ROL in de ZAAK en dat afwijkt van de reguliere correspondentiegegevens van BETROKKENE.
* **AnderZaakobjectZaak**: Aanduiding van het object (of de objecten) waarop de ZAAK betrekking heeft indien dat object (of die objecten) niet aangeduid kan worden met de relatie "heeft betrekking op ZAAKOBJECT".
* **ContactpersoonRol**: De gegevens van de persoon die anderen desgevraagd in contact brengt met medewerkers van de BETROKKENE, een NIET-NATUURLIJK PERSOON of VESTIGING zijnde, of met BETROKKENE zelf, een NATUURLIJK PERSOON zijnde, vanuit het belang van BETROKKENE in haar ROL bij een ZAAK,.
* **KenmerkenZaak**: Identificatie-gegevens over de zaak in andere administraties
* **OpschortingZaak**: Gegevens omtrent het tijdelijk opschorten van de behandeling van de ZAAK
* **VerlengingZaak**: Gegevens omtrent het verlengen van de doorlooptijd van de behandeling van de ZAAK


## Objecttypen Groepattribuutsoort


### AfwijkendBuitenlandsCorrespondentieadresRol
> **Definitie AfwijkendBuitenlandsCorrespondentieadresRol:** 
>
> De gegevens van het adres in het buitenland waarop BETROKKENE in zijn/haar ROL in de ZAAK in de regel schriftelijk bereikbaar is indien dat afwijkt van het reguliere buitenlandse correspondentieadres van BETROKKENE

??? info "Kenmerken Model AfwijkendBuitenlandsCorrespondentieadresRol"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | AfwijkendBuitenlandsCorrespondentieadresRol |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | mante\_h |
    | version | 1.12.0 |
    | created | 2010-08-23 10:24:50 |
    | modified | 2026-11-04 20:50:07 |
    | id | EAID\_6F75D9F8\_50B8\_4d89\_9798\_26B7FD9A6DA2 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype AfwijkendBuitenlandsCorrespondentieadresRol

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| adresBuitenland1 | CharacterString | <ontbrekende specificatie> |
| adresBuitenland2 | CharacterString | <ontbrekende specificatie> |
| adresBuitenland3 | CharacterString | <ontbrekende specificatie> |
| landPostadres | Land | Het LAND dat behoort bij het afwijkend buitenlandse correspondentieadres van de betrokkene in zijn/haar rol bij de zaak |



### AfwijkendCorrespondentiePostadresRol
> **Definitie AfwijkendCorrespondentiePostadresRol:** 
>
> De gegevens die tezamen een postbusadres of antwoordnummeradres vormen waarvan BETROKKENE, geen ORGANISATORISCHE EENHEID en MEDEWERKER ziinde, heeft aangegeven schriftelijk bereikbaar te zijn in verband met zijn/haar ROL in de ZAAK en dat afwijkt van de reguliere correspondentiegegevens van BETROKKENE.

??? info "Kenmerken Model AfwijkendCorrespondentiePostadresRol"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | AfwijkendCorrespondentiePostadresRol |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | mante\_h |
    | version | 1.12.0 |
    | created | 2010-08-20 04:08:34 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_8F133649\_AE11\_491c\_998B\_6288B7FC8FE4 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype AfwijkendCorrespondentiePostadresRol

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| postcodePostadres | CharacterString | De officiële Nederlandse PTT codering, bestaande uit een numerieke woonplaatscode en een alfabetische lettercode. |
| postadresType | CharacterString | Aanduiding van het soort postadres |
| postbusOfAntwoordnummer | Integer | De numerieke aanduiding zoals deze door de Nederlandse PTT is vastgesteld voor postbusadressen en antwoordnummeradressen. |



### AnderZaakobjectZaak
> **Definitie AnderZaakobjectZaak:** 
>
> Aanduiding van het object (of de objecten) waarop de ZAAK betrekking heeft indien dat object (of die objecten) niet aangeduid kan worden met de relatie "heeft betrekking op ZAAKOBJECT".

??? info "Kenmerken Model AnderZaakobjectZaak"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | AnderZaakobjectZaak |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | mante\_h |
    | version | 1.12.0 |
    | created | 2010-08-24 15:53:55 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_ABF8E616\_8600\_49e8\_BD38\_52F7C9FB70CA |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype AnderZaakobjectZaak

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| anderZaakobjectRegistratie | CharacterString | De naam van de registratie waarin gegevens van het ANDER ZAAKOBJECT worden beheerd. |
| anderZaakobjectOmschrijving | CharacterString | Een korte omschrijving van de aard van het zaakobject. |
| anderZaakobjectAanduiding | CharacterString | Een identificerende beschrijving van het zaakobject. |
| anderZaakobjectLocatie | GM_Point | De minimaal tweedimensionale geometrische representatie van de ligging of de omtrek van het zaakobject. |



### ContactpersoonRol
> **Definitie ContactpersoonRol:** 
>
> De gegevens van de persoon die anderen desgevraagd in contact brengt met medewerkers van de BETROKKENE, een NIET-NATUURLIJK PERSOON of VESTIGING zijnde, of met BETROKKENE zelf, een NATUURLIJK PERSOON zijnde, vanuit het belang van BETROKKENE in haar ROL bij een ZAAK,.

??? info "Kenmerken Model ContactpersoonRol"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | ContactpersoonRol |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | mante\_h |
    | version | 1.12.0 |
    | created | 2010-10-19 16:48:16 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_22A29BB4\_15B8\_43bb\_ACF5\_2EAF09ABFFFB |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype ContactpersoonRol

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| Contactpersoonnaam | CharacterString | De opgemaakte naam van de contactpersoon namens de BETROKKENE. |
| contactpersoonFunctie | CharacterString | De aanduiding van de taken, rechten en plichten die de contactpersoon heeft binnen de organisatie van BETROKKENE. |
| contactpersoonTelefoonnummer | CharacterString | Telefoonnummer waaronder de contactpersoon in de regel bereikbaar is. |
| contactpersoonEmailadres | CharacterString | Elektronich postadres waaronder de contactpersoon in de regel bereikbaar is. |



### KenmerkenZaak
> **Definitie KenmerkenZaak:** 
>
> Identificatie-gegevens over de zaak in andere administraties

??? info "Kenmerken Model KenmerkenZaak"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | KenmerkenZaak |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | mante\_h |
    | version | 1.12.0 |
    | created | 2010-08-23 11:32:53 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_9E261D63\_5143\_4aa8\_A1DA\_554AB3D27025 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype KenmerkenZaak

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| kenmerkBron | CharacterString | De aanduiding van de administratie waar het kenmerk op slaat. |
| kenmerk | CharacterString | Identificeert uniek de zaak in een andere administratie. |



### OpschortingZaak
> **Definitie OpschortingZaak:** 
>
> Gegevens omtrent het tijdelijk opschorten van de behandeling van de ZAAK

??? info "Kenmerken Model OpschortingZaak"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | OpschortingZaak |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | mante\_h |
    | version | 1.12.0 |
    | created | 2010-08-24 15:36:26 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_8EF0E043\_5575\_42fe\_B2E7\_81D8F12ADC77 |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype OpschortingZaak

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| indicatieOpschorting | CharacterString | Aanduiding of de behandeling van de ZAAK tijdelijk is opgeschort. |
| redenOpschorting | CharacterString | Omschrijving van de reden voor het opschorten van de behandeling van de zaak. |



### VerlengingZaak
> **Definitie VerlengingZaak:** 
>
> Gegevens omtrent het verlengen van de doorlooptijd van de behandeling van de ZAAK

??? info "Kenmerken Model VerlengingZaak"

    | Eigenschap | Waarde |
    | :--- | :------ |
    | name | VerlengingZaak |
    | toelichting |  |
    | synoniemen |  |
    | uri |  |
    | bron |  |
    | author | mante\_h |
    | version | 1.12.0 |
    | created | 2010-08-24 15:47:01 |
    | modified | 2026-11-04 16:26:10 |
    | id | EAID\_7014565C\_F8AF\_459a\_A2FD\_30E8D7F9F0CC |
    | domein_iv3 |  |
    | domein_dcat |  |
    | gemma_naam |  |
    | gemma_type |  |
    | gemma_url |  |
    | gemma_definitie |  |
    | gemma_toelichting |  |
    | owl:equivalentClass |  |
    | skos:exactMatch |  |

Attributen van objecttype VerlengingZaak

| Attribute | Datatype | Description |
| :--- | :--- | :--- |
| redenVerlenging | CharacterString | Omschrijving van de reden voor het verlengen van de behandeling van de zaak. |
| duurVerlenging | Integer | Het aantal werkbare dagen waarmee de doorlooptijd van de behandeling van de ZAAK is verlengd (of verkort) ten opzichte van de eerder gecommuniceerde doorlooptijd. |




