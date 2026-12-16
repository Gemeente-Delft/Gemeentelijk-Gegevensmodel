# BAG
De Basisregistraties Adressen en Gebouwen (BAG) bevatten gegevens van alle adressen en gebouwen in Nederland.

Het belangrijkste doel van de BAG is het uniek identificeren en aanduiden van adresseerbare objecten en panden. Op deze wijze ontstaat een duidelijke relatie tussen de
adressering en het object waarop het adres betrekking heeft en wordt een aanzet gegeven tot het leggen van meer eenduidige relaties tussen verschillende registraties.

In de volgende figuur is het model van de BAG weergegeven:

![Model BAG](./image/EAID_53E16E43_EDF1_4b47_B0DD_C77D8FEFCCA3.jpg)


Voor meer informatie over het informatiemodel BAG kunt u terecht bij de [Catalogus BAG](https://www.geobasisregistraties.nl/documenten/publicatie/2018/03/12/catalogus-2018) en
[Stelselpedia](https://www.amsterdam.nl/stelselpedia/bag-index/catalogus-bag/).

## Adresaanduiding

Op verschillende plaatsen in het GGM wordt een adres vastgelegd met ‘Adresaanduiding’, bijvoorbeeld bij ‘MOR-AanvraagOfMelding’, ‘Vastgoedobject’ en ‘Locatie’. In de volgende figuur is te zien hoe een ‘Adresaanduiding’ verwijst naar de ‘Nummeraanduiding’ uit de BAG.

![Adresaanduiding en BAG][adresaanduidingEnBAG]

Een ‘Adresaanduiding’ bevat de straatnaam, de gemeentenaam, het huisnummer, de huisletter, de huisnummertoevoeging, de postcode en een BAG-identificatie. Een ‘Adresaanduiding’ verwijst naar ten hoogste één ‘Nummeraanduiding’: een door het bevoegde gemeentelijke orgaan toegekende aanduiding van een verblijfsobject, een standplaats of een ligplaats.

## Onderzoek

Een kenmerk van een BAG-object wordt in onderzoek geplaatst als een formele terugmelding of een correctieverzoek niet binnen twee werkdagen is afgehandeld. Dit wordt vastgelegd met het objecttype ‘Onderzoek’, waarvan de uitwerking in de volgende figuur staat.

![Onderzoek][onderzoek]

Een ‘Onderzoek’ verwijst met de relatie ‘objectidentificatie’ naar het object dat in onderzoek staat: een ‘Woonplaats’, ‘OpenbareRuimte’, ‘Nummeraanduiding’, ‘Pand’, ‘Verblijfsobject’, ‘Standplaats’ of ‘Ligplaats’. Het attribuut ‘objecttype’ geeft aan welke objectklasse in onderzoek staat, en het attribuut ‘kenmerk’ welk kenmerk of welke relatie van het object, bijvoorbeeld de geometrie of de status van een ‘Pand’, of het hoofdadres van een ‘Verblijfsobject’. Daarnaast legt een ‘Onderzoek’ vast wanneer het kenmerk bij de bronhouder in onderzoek is geplaatst en wanneer het onderzoek is afgerond, wanneer het onderzoek is geregistreerd, en het nummer en de datum van het brondocument.

[adresaanduidingEnBAG]: image/EAID_92909E43_46E7_43d1_B7B5_296AFC35D178.jpg "Adresaanduiding en BAG"
[onderzoek]: image/EAID_9B0FEF1A_4146_409e_8B71_B12D4B4AB8A8.jpg "Onderzoek"
