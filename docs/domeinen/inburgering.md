# Inburgering

Het subdomein **Inburgering** bevat de gegevens die gemeenten registreren in het kader van de Wet inburgering 2021. Deze wet verplicht gemeenten om regie te voeren op het inburgeringsproces van nieuwkomers. Het informatiemodel ondersteunt dit proces door gegevens vast te leggen over leerroute, participatie, toetsing, vrijstellingen, ontheffingen en voortgang. Zo ontstaat een samenhangend en herbruikbaar gegevensbeeld van de inburgeringstrajecten binnen de gemeente.

Het subdomein is afgestemd op de wettelijke kaders van de Wet inburgering, en faciliteert samenwerking tussen gemeenten, DUO, taalscholen en andere betrokken organisaties. Het model sluit aan op de domeinen *Persoon*, *Onderwijs*, *Gezondheid*, *Werk* en *Regeling*, zodat ook samenhangende dienstverlening mogelijk is met bijvoorbeeld werktrajecten, educatie of maatschappelijke begeleiding.

![Model Inburgering][inburgering]

## Over de afbeelding

De afbeelding toont het informatiemodel van het subdomein *Inburgering*. Centraal daarin staat het objecttype **Inburgeringsplichtige**, dat alle gegevens groepeert over een persoon die onder de Wet inburgering valt. Hieraan zijn alle relevante onderdelen van het inburgeringstraject gekoppeld.

De belangrijkste objecttypen zijn:

- **Inburgeringsplichtige**: beschrijft wie inburgeringsplichtig is, de status van die plicht en de verantwoordelijke gemeente.
- **Startinburgering**: bevat de gegevens over het formele startmoment van de inburgering en relevante kenmerken zoals moment van aankomst.
- **Inburgeringsaanbod**: legt vast wat er aan de inburgeringsplichtige is aangeboden, bijvoorbeeld taalles, begeleiding of participatie.
- **PIP (Persoonlijk Plan Inburgering en Participatie)**: het plan waarin leerroute, participatie, termijnen en doelen zijn vastgelegd.
- **Leerroute**: het type leerroute dat iemand volgt (B1-route, Z-route of onderwijsroute), inclusief kenmerken zoals taalniveau en examendoelen.
- **B1-route**: bevat aanvullende gegevens specifiek voor deze leerroute, zoals resultaat, examenpogingen en gevolgde lesuren.
- **Z-route**: aanduiding voor de leerroute voor personen met lage leerbaarheid en beperkte taalvaardigheid.
- **Onderwijsroute**: aanduiding voor de leerroute gericht op doorstroom naar onderwijs.
- **KNM (Kennis Nederlandse Maatschappij)**: bevat informatie over het onderdeel waarin wordt getoetst of iemand kennis heeft van de Nederlandse samenleving.
- **MAP (Module Arbeidsmarkt en Participatie)**: bevat gegevens over het verplichte onderdeel dat nieuwkomers voorbereidt op de Nederlandse arbeidsmarkt.
- **Participatiecomponent**: geeft invulling aan maatschappelijke participatie als onderdeel van de inburgering, bijvoorbeeld vrijwilligerswerk.
- **Voortgangsmeting**: registreert de voortgang binnen het traject op vaste meetmomenten.
- **Ontheffing**: legt vast of en waarom iemand ontheffing heeft gekregen van (delen van) de inburgeringsplicht.
- **Vrijstelling**: legt vast of iemand vrijstelling heeft op basis van eerder behaalde diploma’s of toetsresultaten.
- **Diplomawaardering**: bevat de waardering van buitenlandse diploma’s voor de bepaling van leerroute of vrijstelling.
- **Voorbereiding op inburgering**: registreert activiteiten vóór de officiële start van de inburgering, bijvoorbeeld in een AZC.
- **Introductiemodule**: bevat gegevens over de introductieperiode waarin de gemeente kennismaakt met de nieuwkomer en diens situatie.
- **ICT-vaardigheid**: beoordeling van de digitale vaardigheden van de inburgeringsplichtige.
- **Taalvaardigheid**: beoordeling van het niveau van taalbeheersing, als basis voor leerroutebepaling.

Enumeraties worden gebruikt om standaardwaarden vast te leggen, zoals leerroutecategorieën, examenresultaten of taalniveaus. Hiermee wordt betrouwbare en consistente registratie en gegevensuitwisseling mogelijk gemaakt.

De afbeelding laat zien hoe de objecttypen onderling samenhangen, zodat gemeenten over alle fasen van de inburgering – van voorbereiding tot afronding – gestructureerde informatie kunnen vastleggen en gebruiken voor monitoring, sturing en verantwoording.

## Leerroute

In de volgende figuur is de ‘Leerroute’ in detail uitgewerkt, met het ‘PIP’ waarin de leerroute is afgesproken en de ‘B1-route’.

![Leerroute][leerroute]

Een ‘Leerroute’ is het door de gemeente vastgestelde traject dat een inburgeringsplichtige volgt om te voldoen aan de inburgeringsplicht, bestaande uit taallessen, participatieactiviteiten en aanvullende modules. Bij de leerroute worden onder meer het type leerroute, het niveau, de geschatte intensiteit van de B1-route, de indicatie alfabetisering en de toestemming voor het examen A2 vastgelegd, en of de leerbaarheidstoets niet is afgenomen vanwege een zintuiglijke beperking.

Een ‘Leerroute’ is afgesproken in precies één ‘PIP’ (Persoonlijk Plan Inburgering en Participatie); een ‘PIP’ bevat ten hoogste één leerroute. Bij het ‘PIP’ worden de dagtekening van het initiële PIP en die van het PIP vastgelegd, de naam en het e-mailadres van de contactpersoon, en of de inburgeringsplichtige een opleiding mag afmaken.

De ‘B1-route’ is een van de drie leerroutes. Hierin bereidt de inburgeringsplichtige zich voor op het inburgeringsexamen op taalniveau B1. Een ‘B1-route’ is onderdeel van precies één ‘Leerroute’; een leerroute heeft ten hoogste één B1-route. Bij de ‘B1-route’ worden de examendatum, het resultaat of de reden waarom er geen resultaat is, het aantal gratis examenpogingen dat nog tegoed is en het aantal gevolgde uren participatie en taalles vastgelegd. In het model zijn ook de ‘Z-route’, de ‘MAP’ en het ‘PVT’ onderdeel van een ‘Leerroute’; deze staan niet in deze figuur.

[inburgering]: image/EAID_96927C60_9F7B_4e67_806A_02EE0191983D.jpg "Inburgering"
[leerroute]: image/EAID_1B629406_49FC_4622_9F65_EF0B8F33CCF8.jpg "Leerroute"