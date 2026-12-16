# Generieke definities Sociaal Domein

Binnen het Sociaal Domein is één objecttype ‘Client’ waaraan alle dienstverlening is gekoppeld. Zo is het sociaal domein losgekoppeld van de andere domeinen en kan persoonsgebonden informatie apart toegankelijk gemaakt worden.

In de volgende figuur is te zien hoe de generieke objecttypen van het sociaal domein zijn afgeleid van de Kern. Een ‘Client’ is een ‘IngeschrevenPersoon’ uit het RSGB, en daarmee een ‘NatuurlijkPersoon’ en een ‘Rechtspersoon’. Een ‘Relatie’ van een client is een ‘NatuurlijkPersoon’. Een ‘Leverancier’ is een ‘Rechtspersoon’, en een ‘Clientbegeleider’ is een ‘Medewerker’ uit het RGBZ die een client ondersteunt en deel uitmaakt van een ‘Team’. Ook de ‘Inburgeraar’ uit [Inburgering](inburgering.md) is in deze figuur opgenomen.

![Relaties Sociaal Domein tot Kern][sockern]

## Huishouden

Er maakt tenminste 1 Natuurlijk Persoon deel uit van een Huishouden, en een Natuurlijk Persoon heeft maximaal 1 huishouden. Een Huishouden heeft altijd precies 1 adres. Er is gekozen het huishouden te koppelen aan Natuurlijk Persoon zodat ook niet geregistreerde personen deel kunnen uitmaken van een huishouden. Daarnaast is het Huwelijk of Geregistreerd partnerschap gekoppeld aan Natuurlijk Persoon en zijn de Groepsattribuutsoorten Sluiting en Ontbinding aan het Huwelijk gekoppeld.

![Gegevensmodel Client, Huishouden en huwelijk][huishouden]

## Sociale Relaties en Sociale Groepen

We introduceren Sociale Relatie en Sociale Groep en koppelen die aan Natuurlijk Persoon. We introduceren de rol die iemand in de Sociale Relatie met iemand anders heeft.
-	De buurman
-	Hangjongerengroep in het winkelcentrum
-	Lid van voetbalvereniging
-	Lid van motorbende
-	De scope van de mensen waar deze casus, dit plan betrekking op heeft

![Gegevensmodel Sociale relaties][socialerelaties]

## Gezagsverhouding

De gezagsverhouding definieert het gezag over een persoon. Hierbij is het belangrijk onderscheid te maken tussen gezag over een minderjarige en over een meerderjarige. De gezagsverhouding kan gebaseerd zijn op een Gerechtelijke uitspraak.

![Gegevensmodel Gezagsverhouding][gezagsverhouding]

### Gezag minderjarige

In Nederland zijn er verschillende vormen van gezag mogelijk over een kind, die bepalen wie verantwoordelijk is voor de verzorging en opvoeding van het kind, wie het kind wettelijk mag vertegenwoordigen en beslissingen mag nemen over belangrijke zaken zoals onderwijs en medische behandelingen. De belangrijkste vormen van gezag zijn:

1.	Ouderlijk gezag: Dit is het meest voorkomende type gezag, uitgeoefend door één of beide ouders. Ouderlijk gezag kan gezamenlijk door beide ouders worden uitgeoefend of alleen door één ouder, afhankelijk van de situatie na bijvoorbeeld een scheiding.
2.	Voogdij: Wanneer geen van de ouders het gezag kan of mag uitoefenen, bijvoorbeeld door overlijden of ontzetting uit het ouderlijk gezag, kan een voogd worden aangewezen. De voogd neemt dan de verantwoordelijkheid voor de verzorging en opvoeding van het kind op zich.
3.	Gezamenlijk gezag door ouder en niet-ouder: Naast de ouders kan ook een niet-ouder gezamenlijk gezag over een kind uitoefenen. Dit moet dan wel door de rechter worden toegewezen, bijvoorbeeld in het geval van een stiefouder of een andere nauw betrokken persoon bij de opvoeding van het kind.
4.	Gedeeld gezag door twee niet-ouders: In uitzonderlijke gevallen kan het gezag over een kind ook worden toegekend aan twee personen die niet de biologische ouders zijn. Ook dit vereist een beslissing van de rechter.

Elke vorm van gezag is bedoeld om het welzijn en de belangen van het kind te beschermen en te waarborgen, en wordt vastgelegd in het gezagsregister dat wordt beheerd door de Rechtbank.
In Nederland kunnen maximaal twee personen gezag hebben over een kind. Dit kan een combinatie zijn van ouders (biologisch of adoptief) of een ouder en een niet-ouder (bijvoorbeeld een stiefouder) die gezamenlijk gezag uitoefenen, of in uitzonderlijke gevallen twee niet-ouders. De wet is ingericht om ervoor te zorgen dat er niet meer dan twee personen tegelijkertijd het gezag over een kind uitoefenen, om de besluitvorming en verantwoordelijkheid duidelijk en overzichtelijk te houden.
In Nederland kan het gezag over een kind inderdaad ook aan een instantie worden toegekend, niet alleen aan natuurlijke personen. Dit gebeurt in de vorm van voogdij. Wanneer geen van de ouders het gezag kan uitoefenen en er geen geschikte voogd onder de natuurlijke personen gevonden kan worden, kan een instelling door de rechter worden benoemd tot voogd. Dergelijke instellingen zijn vaak gespecialiseerd in de zorg voor minderjarigen en kunnen bijvoorbeeld een jeugdzorginstelling of een andere door de overheid aangewezen organisatie zijn. Deze vorm van voogdij zorgt ervoor dat het kind de nodige verzorging en opvoeding krijgt, ook als er geen geschikte individuele voogd beschikbaar is.

### Gezag meerderjarige 

Bij meerderjarigen in Nederland wordt niet gesproken over gezag, maar over mentorschap, bewindvoering, of curatele. Deze maatregelen zijn bedoeld om volwassenen te beschermen die niet in staat zijn om geheel of gedeeltelijk voor zichzelf te zorgen of hun financiële zaken te regelen. Deze maatregelen kunnen worden ingesteld voor personen die vanwege hun geestelijke toestand of wegens verkwisting of het hebben van problematische schulden, beperkt zijn in hun capaciteit om hun belangen behoorlijk waar te nemen.
1.	Mentorschap is bedoeld voor mensen die niet in staat zijn om zelf beslissingen te maken over persoonlijke zaken, zoals verzorging, verpleging, behandeling, of begeleiding. Een mentor neemt in deze zaken beslissingen namens de betrokkene.
2.	Bewindvoering richt zich op financiële zaken en wordt ingesteld voor mensen die hun financiën niet zelf kunnen beheren. Een bewindvoerder beheert dan het vermogen van de betrokkene.
3.	Curatele is een combinatie van mentorschap en bewindvoering en is de meest vergaande maatregel. Een persoon onder curatele wordt juridisch onbekwaam verklaard om over persoonlijke zaken en financiële zaken te beslissen. De curator neemt beslissingen over zowel de financiële als persoonlijke zaken van de betrokkene.

Deze maatregelen moeten door de rechter worden ingesteld, en het is mogelijk dat een natuurlijke persoon of een professionele instantie (zoals een stichting) de rol van mentor, bewindvoerder, of curator op zich neemt. Het doel van deze maatregelen is om de belangen van de meerderjarige te beschermen en te bevorderen.

## Inkomsten en Vermogen

Vanuit het GBI (Generieke Basisprocessen Inkomen) zijn de deelmodellen *Inkomsten* en *Vermogen* als generieke profielen aan het objecttype Client gekoppeld. Deze deelmodellen bevatten objecttypen die breder toepasbaar zijn dan alleen het inkomensdomein en zijn daarom in het Sociaal Domein Generiek opgenomen.

In de volgende figuur is te zien hoe de inkomsten en het vermogen via het ‘Profiel’ aan de ‘Client’ zijn gekoppeld.

![Profiel][socprofiel]

Een ‘Client’ heeft een of meer profielen, en een ‘Profiel’ hoort bij precies één ‘Client’. Een ‘Profiel’ heeft een type en een begin- en einddatum, en bevat de inkomstenverhoudingen en de vermogenscomponenten van de client. Een ‘Vermogenscomponent’ hoort bij een of twee profielen. Een ‘Client’ kan daarnaast bankrekeningen bezitten; een ‘Bankrekening’ hoort bij een of twee clients.

Een ‘Inkomstenverhouding’, bijvoorbeeld een arbeidsverhouding, geeft per inkomstensoort aan welke partij de inkomsten verstrekt, in welke periode de verhouding bestond en met welke periodiciteit wordt uitbetaald. Omdat de inkomstenverhouding in het profiel van de client is opgenomen, is de ontvanger van de inkomsten niet apart vastgelegd: dat is de client. Een ‘Inkomstenverhouding’ bevat primaire inkomstencomponenten, die in het deelmodel *Inkomsten* zijn uitgewerkt.

### Inkomsten

Het deelmodel *Inkomsten* omvat objecttypen voor de verschillende inkomstenbronnen van een cliënt, zoals alimentatie, betaald werk, uitkeringen en overige inkomsten, inclusief de draagkrachtberekening. In de volgende figuur is dit deelmodel uitgewerkt.

![Inkomsten][socinkomsten]

Bovenaan staat het ‘Inkomstencomponent’: een deel van de totale inkomsten van een persoon. Hiermee worden onder meer het type inkomsten, het bedrag, de periode waarover het bedrag is ontvangen en de boekingsdatum vastgelegd. De boekingsdatum is nodig om onderscheid te maken tussen loon-in (loon toegerekend aan het tijdvak waarin het is betaald) en loon-over (loon toegerekend aan een verstreken loontijdvak). Er zijn twee soorten inkomstencomponenten:

* ‘Primair inkomstencomponent’, met als specialisaties ‘Alimentatie’, ‘Ander inkomen’, ‘Betaald werk’, ‘Eigen bedrijf’, ‘Hobby’, ‘Pensioen’, ‘Stage’, ‘Studiefinanciering’ en ‘Uitkering’.
* ‘Secundair inkomstencomponent’, met als specialisaties ‘Dertiende maand - eindejaarsuitkering’, ‘Heffingskorting’, ‘Vakantiegeld’, ‘Vergoeding’ en ‘Inkomstenvermindering’. Een ‘Vergoeding’ is een ‘Maaltijdvergoeding’, ‘Onkostenvergoeding’, ‘Reiskostenvergoeding’ of ‘Vergoeding in natura’. Een ‘Inkomstenvermindering’ is een ‘Loonbeslag’, een ‘Verlaging door boete’ of een ‘Verlaging door maatregel’.

Secundaire inkomstencomponenten zijn gekoppeld aan de primaire inkomstencomponent waar ze bij horen. ‘Betaald werk’ kan een maaltijd-, onkosten- en reiskostenvergoeding, een dertiende maand of eindejaarsuitkering, heffingskorting, vakantiegeld en loonbeslag hebben. ‘Stage’ kan een maaltijd-, onkosten- en reiskostenvergoeding en een vergoeding in natura hebben. ‘Uitkering’ kan vakantiegeld, loonbeslag en een verlaging door boete of door maatregel hebben, en ‘Pensioen’ kan vakantiegeld en loonbeslag hebben.

Rechtsboven in de figuur staan objecttypen die geen inkomstencomponent zijn:

* ‘Kostencomponent’: noodzakelijke kosten voor het bestaan die leiden tot een lager (berekend) inkomen. Specialisaties zijn ‘Beslag op inkomen’, ‘Eigen bijdrage’ (bijvoorbeeld voor het CAK of kinderopvang), ‘Reiskosten naar het werk’ en ‘Te betalen alimentatie’.
* ‘Onderhoudsplicht’: de wettelijke verplichting van iemand om een ander te onderhouden, zoals tussen echtgenoten of geregistreerde partners, of van ouders voor hun kinderen. In de ‘Onderhoudsverhouding’ wordt vastgelegd wie de onderhoudsplicht heeft; de client is de onderhoudsgerechtigde. Onderhoudsplicht en onderhoudsverhouding worden vastgelegd als de onderhoudsplichtige de onderhoudsplicht (na verhaal) aan de gemeente voldoet. Betaalt de onderhoudsplichtige rechtstreeks aan de onderhoudsgerechtigde, dan gaat het om ‘Alimentatie’, een primair inkomstencomponent.
* ‘Draagkracht’: het deel van het inkomen of vermogen dat iemand zelf kan bijdragen. De draagkracht wordt voor een jaar vastgesteld en heeft een ‘Draagkrachtregime’, met de initiële en de resterende draagkracht op een peildatum.
* ‘Vrijlating inkomsten’: het deel van de inkomsten uit werk dat niet met de uitkering wordt verrekend, met de soort vrijlating, de periode en het vrijgelaten bedrag.

### Vermogen

Het deelmodel *Vermogen* omvat objecttypen voor de vermogensbestanddelen van een cliënt, zoals bankrekeningen, onroerend goed, motorvoertuigen en hypotheken, aangevuld met waardepeilingen. In de volgende figuur is dit deelmodel uitgewerkt.

![Vermogen][socvermogen]

Een ‘Vermogenscomponent’ is een onderdeel van het totale vermogen van een persoon of huishouden dat afzonderlijk wordt weergegeven, zoals spaargeld, beleggingen, eigen woning netto of pensioenvermogen. Specialisaties zijn ‘Bankrekening’, ‘Hypotheek’, ‘Motorvoertuig’ en ‘Onroerend goed’. Een ‘Hypotheek’ is een lening waarbij een onroerend goed als onderpand dient, en rust op ‘Onroerend goed’. De waarde van een vermogenscomponent wordt vastgelegd met een ‘Waardepeiling’: een bepaling of schatting van de waarde, met de waarde zelf, het peilmoment, de bron en eventueel een bewijs.

[sockern]: image/EAID_D7287848_8118_4aab_8823_D555A599063C.jpg "Gegevensmodel Generieke entiteit Relaties tot kern"
[huishouden]: image/EAID_CABB9F3F_A6ED_479a_A175_6F61BE2BE8F8.jpg "Gegevensmodel Huishouden"
[gezagsverhouding]: image/EAID_227EBDFE_6FD0_4a47_85A4_FAC4AEFE003E.jpg "Gegevensmodel Gezagsverhouding"
[socialerelaties]: image/EAID_69607C8F_8048_4516_BE75_80C681DFEAC0.jpg "Gegevensmodel Sociale relaties"
[socprofiel]: image/EAID_60B49988_60E9_4fa6_A70B_990FA6C64BC2.jpg "Profiel"
[socinkomsten]: image/EAID_7683FAC9_3F9C_4e21_8D02_5B9FDEBC7D1F.jpg "Inkomsten"
[socvermogen]: image/EAID_8B78D87D_33A0_48bc_B883_C6C956FB5C6D.jpg "Vermogen"
