# Gegevensdefinities Wmo en Jeugd

Aangezien de gegevensdefinities van Wmo en de jeugdwet sterk op elkaar lijken wordt uitgegaan van een generiek gegevensmodel waar zowel in het kader van de jeugdwet als in het kader van de Wmo vanuit wordt gegaan. Het gegevensmodel voor Wmo en Jeugd is net als de andere modellen binnen het sociaal domein opgebouwd rond het [objecttype ‘Client’](socdomeingeneriek.md).

In de volgende figuur is dit generieke gegevensmodel uitgewerkt. Er wordt onderscheid gemaakt in de van toepassing zijnde wet via het attribuut wet, deze is in de volgende entiteiten opgenomen: Beschikking, Voorziening, Toewijzing, Voorzieningssoort, Voorzieningscategorie, Prijs, Leveringsvorm, Beperking, Beperkingsscore, Beperkingssoort en Beperkingsscoresoort.

![Beschikkingenen voorzieningen Wmo en Jeugd][sociaalBeschikkingenEnVoorzieningen]

In de ‘Beschikking’ samen met de daaraan gekoppelde ‘Beschikte Voorzieningen’ geeft de gemeente aan van welke voorzieningen de client gebruik kan maken. Via de Toewijzing wordt de beschikte zorg toegewezen aan een ‘Leverancier’, die op basis van die ‘Toewijzing’ doet de leverancier ‘Leveringen’, en dient hij ‘Declaraties’ in. ‘Beschikte Voorzieningen’ zijn van een bepaalde ‘Voorziening’ (zoals hulp en de huishouding, een scootmobiel of een woningaanpassing), waarover met de ‘Leverancier’ prijsafspraken worden gemaakt, welke in ‘Tarief’ zijn terug te vinden.
De gemeente stuurt een ‘Melding Eigenbijdrage’ aan het CAK, zodat het CAK de maandelijkse eigen bijdrage gaat innen. Dit is gebaseerd op het systeem wat vanaf 2019 is ingevoerd waar een vierwekelijkse eigen bijdrage verschuldigd is van maximaal €17,50 per maand in 2019 (wordt €19,00), dus geen eigen bijdrage gekoppeld aan de voorziening meer. 

Een ‘Beschikte Voorziening’ heeft een bepaalde leveringsvorm: ZIN (Zorg in Natura) of PGB (PersoonsGebonden Budget). Als de zorg wordt geleverd in de vorm van een PGB, dan krijgt de Client een budget (opgenomen in de entiteit ‘Beschikte Voorziening’: eenheid in Euro’s). Voor de afhandeling stuurt de gemeente een TBK-bericht aan het SVB voor verdere afhandeling. Deze informatie wordt opgenomen in ‘PGB-Toekenning’ waarbij periodiek een ‘Budgetuitputting’ hoort.

![Beperkingen bij Wmo en Jeugd][sociaalBeperkingen]

Een ‘Client’ kan meerdere ‘Beschikkingen’ hebben op basis van 1 of meer beperkingen die gescoord zijn met een ‘Beperkingscore’. Zowel ‘Beperking’ als de score komen uit een referentietabel. In de ‘Wmo-beschikkingen’ worden 1 of meer voorzieningen toegekend, die voorkomen in de lijst voorzieningen die de gemeente ondersteunt.

De definities van de beperkingen zijn opgenomen omdat ze formeel onderdeel uitmaken van de onderliggende standaarden, ook als een gemeente de beperkingen zelf niet gebruikt.

Het domeinmodel voor de Wmo en de Jeugdwet bouwt voort op het generieke datamodel van het sociaal domein. Het model steunt op de gegevensdefinities uit de [iWmo](https://www.istandaarden.nl/iwmo), [iJw](https://www.istandaarden.nl/ijw) en [iPgb](https://www.istandaarden.nl/ipgb)  waarin het berichtenverkeer tussen gemeenten en zorgaanbieders staat beschreven.

## Aanvragen en meldingen

In de volgende figuur is uitgewerkt hoe aanvragen en meldingen in het kader van de Wmo en de Jeugdwet aan de ‘Client’ en de ‘Beschikking’ zijn gekoppeld.

![Aanvragen en meldingen Wmo en Jeugd][sociaalAanvraagOfMelding]

Er zijn twee specialisaties van het generieke objecttype ‘AanvraagOfMelding’ uit [Dienstverlening](dienstverlening.md):

* ‘AOM_AanvraagWmoJeugd’: een aanvraagtraject voor ondersteuning onder de Wmo en/of de Jeugdwet. Een aanvraag kan leiden tot een of meer beschikkingen; een ‘Beschikking’ komt voort uit ten hoogste één aanvraag.
* ‘AOMMeldingWmoJeugd’: een melding van een situatie of hulpvraag in het kader van de Wmo en/of de Jeugdwet. Een ‘Beschikking’ kan een of meer meldingen betreffen.

Een aanvraag, een melding en een ‘Beschikking’ horen elk bij precies één ‘Client’.

## Verplichtingen

In de volgende figuur is de ‘Verplichting Wmo Jeugd’ uitgewerkt, met de koppeling naar de financiële administratie.

![Verplichtingen Wmo en Jeugd][sociaalVerplichtingen]

Een ‘Verplichting Wmo Jeugd’ is een specialisatie van ‘Inkooporder’ uit [Financiën](financien.md). Daarmee wordt een verplichting, net als een inkooporder, geschreven op een of meer hoofdrekeningen en kan zij aan kostenplaatsen worden gekoppeld. Een ‘Verplichting Wmo Jeugd’ heeft ten hoogste één ‘Client’, is een verplichting aan ten hoogste één ‘Leverancier’ en hoort bij ten hoogste één ‘Beschikte Voorziening’ en ten hoogste één aanvraag (‘AOM_AanvraagWmoJeugd’).

[sociaalBeperkingen]: image/EAID_9B278A50_862A_4085_B362_C41392101916.jpg "Beperkingen bij Wmo en Jeugd"
[sociaalBeschikkingenEnVoorzieningen]: image/EAID_5AE29494_3572_4924_B2B8_3206E55D71BB.jpg "Beschikkingenen voorzieningen Wmo en Jeugd"
[sociaalAanvraagOfMelding]: image/EAID_5F3782EB_C416_461c_A9FA_40991A7F0165.jpg "Aanvragen en meldingen Wmo en Jeugd"
[sociaalVerplichtingen]: image/EAID_4E7479D8_ACA3_45ed_B349_24A3CC271F29.jpg "Verplichtingen Wmo en Jeugd"