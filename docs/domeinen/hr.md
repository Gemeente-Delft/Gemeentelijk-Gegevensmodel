# HR (Human Resources)

Het beleidsdomein HR beschrijft de gegevens over de mensen die voor de gemeente werken: op grond van welk contract, in welke functie en bij welke organisatorische eenheid, en daarnaast gegevens over verlof, verzuim, opleiding, beoordeling en werving. In versie 3.0.0 is het model uitgebreid met aanstelling, inzet en verzuim. Deze uitbreiding komt uit het wijzigingsvoorstel voor Model HR, dat de uitbreiding voor het Verzuimportaal van VNG Risicobeheer samenvoegt met de aanpassingen uit de verkenning voor Venster voor Bedrijfsvoering (2026).

![Gegevensmodel HR][gegevensmodelHR]

Centraal staat de ‘Werknemer’: een persoon die op grond van een aanstellingscontract werkzaamheden verricht voor de organisatie. Een ‘Werknemer’ is een ‘Medewerker’ uit de Kern. Aan de ‘Werknemer’ zijn ‘Verlof’, ‘Verzuim’, ‘Declaraties’, het ‘Individueel Keuzebudget’, genoten opleidingen, disciplinaire maatregelen en geweldsincidenten gekoppeld. Een ‘Werknemer’ kan meerdere beoordelingen hebben, welke worden beoordeeld door een leidinggevende, ook een ‘Werknemer’.

De soort verlof en de soort verzuim staan in de enumeraties ‘Verlofsoort’ en ‘Verzuimsoort’, met waarden als zwangerschaps- en bevallingsverlof, ouderschapsverlof en calamiteitenverlof, en ziekte, arbeidsongeval en ziekte onder het vangnet van de Ziektewet. Bij ‘Verzuim’ worden ook het percentage arbeidsongeschiktheid en de reden van het einde van het verzuim vastgelegd. Een ‘Geweldsincident’ legt vast wanneer een werknemer tijdens of door het werk te maken krijgt met agressie, geweld of ander ongewenst gedrag, met de soort agressie en de veroorzaker.

## Aanstelling en inzet

In de volgende figuur is uitgewerkt op grond waarvan iemand voor de gemeente werkt, en waar en voor welke functie iemand wordt ingezet.

![Aanstelling en inzet][aanstellingEnInzet]

Een ‘Werknemer’ heeft een of meer aanstellingscontracten. Een ‘Aanstellingscontract’ is de overeenkomst op grond waarvan de werknemer werkzaamheden verricht, met een begin- en einddatum, het aantal uren per week en de aanstellingssoort, zoals een reguliere arbeidsovereenkomst, een uitzendovereenkomst, een detachering of een stage. Er zijn drie soorten aanstellingscontracten:

* ‘Arbeidsovereenkomst’: de werknemer is in dienst van de gemeente, met onder meer salaris, schaal, periodiek, contractsoort (bepaalde of onbepaalde tijd) en cao. Een ‘Arbeidsovereenkomst’ heeft per kalenderjaar ‘Looncomponenten’, zoals salaris, individueel keuzebudget, toeslagen, sociale lasten en pensioenpremie. Tot versie 3.0.0 heette dit objecttype ‘Dienstverband’.
* ‘Inhuurovereenkomst’: een externe kracht werkt voor de gemeente zonder in dienst te zijn. De inhuur wordt geleverd via een ‘Leverancier’ en is vastgelegd in een ‘Contract’ uit het domein [Inkoop](inkoop.md).
* ‘OverigeAanstelling’: een aanstellingscontract dat geen arbeidsovereenkomst en geen inhuurovereenkomst is.

Een ‘Aanstellingscontract’ is conform een ‘Functie’ en hoort bij een of meer organisatorische eenheden. De feitelijke ‘Inzet’ legt vast voor welke ‘Functie’ en bij welke organisatorische eenheid iemand in een bepaalde periode werkt, met het percentage of het aantal uren, en of de inzet voor de eigen organisatie of voor derden is. Zo kan een werknemer met één arbeidsovereenkomst bij meerdere afdelingen worden ingezet.

Een ‘Werknemer’ kan daarnaast een ‘Rol’ vervullen binnen een organisatorische eenheid, zoals een leidinggevende of coördinerende rol, naast of als onderdeel van de functie. Per organisatorische eenheid wordt per kalenderjaar een ‘Opleidingsbudget’ begroot.

## Bezetting en formatie

In de volgende figuur is de formatie uitgewerkt: de arbeidsplaatsen die de gemeente heeft vastgesteld, en hoe die zijn bezet.

![Bezetting en formatie][bezettingEnFormatie]

Een ‘Formatieplaats’ is een in het formatieplan vastgestelde arbeidsplaats bij een organisatorische eenheid, voor een bepaalde ‘Functie’ en met een aantal uren per week. Een formatieplaats wordt bezet doordat er een ‘Aanstellingscontract’ aan wordt toegewezen. Een ‘Functie’ is gebaseerd op een ‘NormProfiel’: een generieke functie uit een landelijk functiewaarderingssysteem. Een ‘NormProfiel’ is onderdeel van een ‘Functiehuis’, waarin de functies van een organisatie worden beschreven.

De organisatorische eenheden staan in het HR-model als ‘OrganisatorischeEenheidHR’: de organisatorische eenheid zoals vastgelegd in de personeelsadministratie, van een bepaald type, zoals directie, afdeling of team. Het is een specialisatie van ‘OrganisatorischeEenheid’ uit het RGBZ.

## Werving

![Sollicitaties HR][sollicitaties]

In bovenstaand figuur staat de ‘Sollicitatie’ beschreven, welke altijd is op een ‘Vacature’. Een ‘Vacature’ hoort altijd bij 1 functie; de vacaturetekst is een ‘Document’. ‘Sollicitanten’ doen ‘Sollicitaties’ en kunnen meerdere gesprekken hebben, waarbij 1 of meer ‘Werknemers’ betrokken zijn.

## Documenten en personen

![Documenten HR][documentenHR]

Het HR-model legt documenten vast met ‘Document’ uit het RGBZ: de arbeidsovereenkomst, het personeelsdossier van de werknemer en de vastlegging van een beoordeling.

![Personen en HR][personenHR]

Het HR-model gebruikt niet direct personen, zoals gedefinieerd in de RSGB, alleen afgeleide objecttypen. In voorgaand figuur is te zien hoe de objecttypen ‘Werknemer’, ‘Relatie’, ‘Sollicitant’ en ‘Onderwijsinstituut’ zijn gedefinieerd. Een ‘Relatie’ is een natuurlijk persoon die in een betrekking staat tot de werknemer, zoals een partner of een kind.

[gegevensmodelHR]: image/EAID_891372E6_27FB_442d_9CC4_08C2659E8C53.jpg "Gegevensmodel HR"
[aanstellingEnInzet]: image/EAID_DB4DEBDB_947E_4749_B351_9F5F65979804.jpg "Aanstelling en inzet"
[bezettingEnFormatie]: image/EAID_0B1C1CCE_E0D1_413d_A38B_7A9B03A21610.jpg "Bezetting en formatie"
[sollicitaties]: image/EAID_542C38C9_B92F_48de_87F1_F90F64FB5913.jpg "Sollicitaties HR"
[documentenHR]: image/EAID_E8C1CCDA_FF3C_498a_8FC9_FD6E461092FA.jpg "Documenten HR"
[personenHR]: image/EAID_6409BBCD_026C_40ea_BC54_EE3B816D8CAB.jpg "Personen en HR"
