# Onderwijs

In onderstaande figuur zijn de zijn de gegevens te zien die worden bijgehouden over scholen en leerlingen.

![Onderwijs leerlingen en scholen][onderwijs]

Een ‘Leerling’ is een ‘IngeschrevenPersoon’ en kan inschrijvingen en uitschrijvingen hebben bij meerdere scholen. Er kan slechts 1 actuele inschrijving zijn, dus zonder uitschrijving. Bij een ‘School’ heeft de ‘Leerling’ een ‘Onderwijsloopbaan’ bestaande uit meerdere loopbaanstappen, waarin het onderwijssoort en leerjaar staat aangegeven. Daarnaast kan een leerling een ‘Startkwalificatie’ hebben, of zijn aangemerkt als ‘kwetsbare jongere’. 
Een ‘School’ is een ‘NietNatuurlijkPersoon’, heeft 1 of meer locaties. Een ‘Locatie’ is van het type ‘Vastgoedobject’, waarmee de relatie met gemeentelijk vastgoed wordt gelegd. Daarnaast heeft een ‘School’ meerdere onderwijssoorten.

In de volgende figuur is weergegeven van welke objecttypen uit de Kern de personen en de school in het onderwijsmodel zijn afgeleid.

![Onderwijs: Relaties met Kern][onderwijsKern]

Een ‘Leerling’ en een ‘Ouder Of Verzorger’ zijn beide een specialisatie van ‘IngeschrevenPersoon’ uit de RSGB. Een ‘Ouder Of Verzorger’ is een persoon die wettelijk verantwoordelijk is voor de zorg en opvoeding van een kind. Een ‘School’ is een specialisatie van ‘NietNatuurlijkPersoon’. De ‘Leerplichtambtenaar’ uit het domein [Leerplicht](leerplicht.md), een ambtenaar die toezicht houdt op de uitvoering van de Leerplichtwet, is een specialisatie van ‘Medewerker’ uit de RGBZ.

[onderwijs]: image/EAID_33E38059_C973_43ff_97EC_B629923074FF.jpg "Onderwijs leerlingen en scholen"
[onderwijsKern]: image/EAID_D33047E8_3A39_4171_A7EC_93B137023ED8.jpg "Onderwijs: Relaties met Kern"
