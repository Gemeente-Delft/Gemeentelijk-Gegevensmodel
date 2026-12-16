# Jeugdbescherming en reclassering

Het domein Jeugdbescherming en reclassering beschrijft de gegevens over zorgmeldingen: meldingen waarin zorgen worden geuit over de veiligheid, gezondheid of ontwikkeling van een kind of jongere. Het model bouwt voort op het generieke model van het [sociaal domein](socdomeingeneriek.md) en op ‘AanvraagOfMelding’ uit [Dienstverlening](dienstverlening.md). De definities van de objecttypen staan in [Model Jeugdbescherming](../definities/definitie_Model Jeugdbescherming.md).

## Zorgmelding

In de volgende figuur is de ‘Zorgmelding’ uitgewerkt. Binnen het kader *Uitbreiding Zorgmelding* staan de objecttypen die voor de zorgmelding zijn toegevoegd; de objecttypen daarbuiten komen uit Dienstverlening, het RSGB en het RGBZ.

![Zorgmelding][zorgmelding]

Een ‘Zorgmelding’ is een officiële melding bij een gemeente of jeugdhulporganisatie waarin zorgen worden geuit over de veiligheid, gezondheid of ontwikkeling van een kind of jongere. De melding kan worden gedaan door professionals, zoals leraren, huisartsen of politie, maar ook door burgers of familieleden. Bij de zorgmelding worden onder meer de soort zorgmelding, het verzoek, een omschrijving en of terugkoppeling gewenst is vastgelegd.

Een ‘Zorgmelding’ is een specialisatie van ‘AanvraagOfMelding’. Daarmee heeft een zorgmelding ook de relaties van ‘AanvraagOfMelding’: een melder (een ‘Rechtspersoon’), een of meer onderwerpen, documenten, een behandelaar (een ‘Medewerker’) en een eventueel klantcontact, en een zorgmelding kan leiden tot een ‘Zaak’.

Een ‘Zorgmelding’ betreft precies één ‘NatuurlijkPersoon’, en kan daarnaast andere natuurlijke personen als betrokkenen hebben. Medewerkers kunnen als betrokken professional aan de zorgmelding worden gekoppeld.

Een ‘Zorgmelding’ wordt gedaan naar aanleiding van een of meer zorgelijke situaties; een ‘Zorgelijke Situatie’ hoort bij precies één zorgmelding. Een zorgelijke situatie is een omstandigheid waarin de veiligheid, gezondheid of ontwikkeling van een kind of jongere in het geding is, bijvoorbeeld door verwaarlozing, mishandeling of huiselijk geweld. Bij de ‘Zorgelijke Situatie’ worden een situatieschets en een nadere omschrijving vastgelegd. De situatie wordt toegelicht per ‘Leefgebied’: een domein in het leven van een kind of jongere waarin factoren van invloed zijn op diens veiligheid, welzijn en ontwikkeling, zoals gezinssituatie, onderwijs, sociale relaties, gezondheid, vrije tijd en financiën.

Een ‘Zorgelijke Situatie’ berust op nul of meer incidenten. Een ‘Incident’ uit [Sociaal Domein Generiek](socdomeingeneriek.md) is een afzonderlijke gebeurtenis die kan afwijken van de normale gang van zaken, met een begin- en eindtijd, een omschrijving, een soort en een locatie. Bij een incident kan met ‘Informering’ worden vastgelegd of een natuurlijk persoon is geïnformeerd: een ‘Informering’ hoort bij precies één incident en precies één ‘NatuurlijkPersoon’, met de datum, de reactie en zo nodig de reden waarom niet is geïnformeerd.

De soort verzoek, het leefgebied en de soort incident worden vastgelegd met de enumeraties ‘EnumVerzoeksoort’, ‘EnumLeefgebied’ en ‘EnumIncidenttype’.

[zorgmelding]: image/EAID_96845001_991F_4bd6_9249_FBE26A26AC4C.jpg "Zorgmelding"
