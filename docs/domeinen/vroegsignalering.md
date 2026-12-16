# Vroegsignalering

De kern van het informatiemodel Vroegsignalering bestaat uit ‘Vroegsignaal’ en ‘Vroegsignaalzaak’. Vroegsignalen worden door de signaalpartners aangeboden, zoals energieleveranciers, verhuurders, zorgverzekeraars en drinkwaterbedrijven. Vroegsignalen betreffen een bepaalde ‘Client’, waarvan ten minste de adresgegevens beschikbaar zijn. Vervolgens worden over een bepaald interval alle vroegsignalen namens een gemeente opgepakt in een ‘Vroegsignaalzaak’. Binnen een ‘Vroegsignaalzaak’ wordt er in een aantal contactpogingen contact gezocht met de ‘Client’.

De vroegsignalen hebben een bepaalde status, die altijd start met "Nog niet opgepakt" en eindigt met een van de andere statussen uit ‘EnumSignaalstatus’. Hetzelfde geldt voor vroegsignaalzaken: die beginnen ook altijd met "Nog niet opgepakt" en eindigen met een andere status.

![Hoofdindeling Vroegsignalering][vroegsignaleringHoofdindeling]

In de volgende figuur wordt het informatiemodel voor vroegsignalering in meer detail getoond, met de kenmerken en de enumeraties.

![Vroegsignalering in detail][vroegsignaleringDetails]

Een ‘Vroegsignaal’ wordt verzonden door een ‘Signaalpartner’, van een bepaald type uit ‘EnumSignaalpartner’, zoals energie, huur, zorg of water. Een ‘Contactpoging’ legt vast op welke datum, in welk dagdeel en op welke manier contact is gezocht, bijvoorbeeld per brief, telefoon of huisbezoek, en of de ‘Client’ is bereikt. Het ‘resultaat’ van een ‘Vroegsignaalzaak’ komt uit ‘EnumEindresultaat’.

In de volgende figuur is te zien hoe het model aansluit op de Kern. Een ‘Client’ is een ‘IngeschrevenPersoon’ uit het RSGB, met een ‘Nummeraanduiding’ als adres. Een ‘Signaalpartner’ is een ‘Rechtspersoon’. Een ‘Vroegsignaalzaak’ is een ‘Zaak’ uit het RGBZ, wordt opgepakt namens een ‘Gemeente’ en door een organisatie, een ‘NietNatuurlijkPersoon’, zoals een schuldhulporganisatie.

![Vroegsignalering en de Kern][vroegsignaleringView]

[vroegsignaleringHoofdindeling]: image/EAID_AFFABC16_BCDB_44c6_8E2F_C3D8C49884A5.jpg "Hoofdindeling Vroegsignalering"
[vroegsignaleringDetails]: image/EAID_6D5829BF_AF12_4464_9EAD_E336DEFDF442.jpg "Vroegsignalering in detail"
[vroegsignaleringView]: image/EAID_07334A5A_E2F0_41ce_8510_B41BAF6876BD.jpg "Vroegsignalering en de Kern"
