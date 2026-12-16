# RGBZ

Het Referentiemodel Gemeentelijke Basisgegevens Zaken (RGBZ) specificeert de gegevens en hun samenhang die gemeenten, daarmee samenwerkende organisaties en hun klanten minimaal nodig hebben om voldoende op de hoogte te zijn van lopende en afgeronde zaken. Het informatiemodel is gericht op:

- Het adequaat kunnen informeren van betrokkenen bij, en geïnteresseerden in een zaak. Dit loopt van ex- en interne initiatoren van een zaak via medebehandelaars
- Daarvan en belangstellenden in de publicatie van de zaak of het resultaat daarvan tot management dat behoefte heeft aan sturingsinformatie.
- Het (ook achteraf) kunnen verantwoorden van de zaak, zowel inhoudelijk (is de zaak goed afgehandeld) als qua proces (is de zaak op de juiste wijze afgehandeld)
- Desgewenst kunnen reconstrueren van de (behandeling van de) zaak.

Het informatiemodel draagt bij aan:

- het verbeteren van de dienstverlening aan de burger,
- het ondersteunen van elektronische dienstverlening,
- het verbeteren van de bedrijfsvoering van de gemeente,
- het adequater beheren van de, steeds meer digitale, documentaire informatievoorziening en archivering.


In onderstaand diagram wordt het model RGBZ getoond. Kanttekening hierbij is dat Zaken altijd betrekking hebben op één of meer objecten uit andere domeinen. Omwille van de 
overzichtelijkheid zijn die objecten niet opgenomen in het diagram.

![Model RGBZ](image/EAID_8AC9A512_0538_48f7_B25E_5BC65B17A147.jpg)

Voor meer informatie over het model RGBZ kunt u terecht bij deze [GEMMA pagina's](https://vng-realisatie.github.io/RGBZ/)

## Bedrijfsprocessen

In de volgende figuur is uitgewerkt hoe zaken samenhangen met bedrijfsprocessen en producttypen.

![Bedrijfsprocessen][bedrijfsprocessen]

Een ‘Bedrijfsproces’ is een reeks opeenvolgend uit te voeren activiteiten die bijdraagt aan een specifiek resultaat, zoals de levering van een product of dienst. Van een ‘Bedrijfsproces’ worden de naam, een omschrijving, de start- en einddatum en een indicatie of het is afgerond vastgelegd. Een ‘Bedrijfsproces’ wordt uitgevoerd binnen een of meer zaken, en binnen een ‘Zaak’ worden een of meer bedrijfsprocessen uitgevoerd.

Een ‘Bedrijfsproces’ bestaat uit deelprocessen. Een ‘Deelproces’ is een geordende reeks van processtappen die binnen één organisatorische eenheid wordt uitgevoerd, met als doel een specifieke bijdrage te leveren aan een dienst die uiteindelijk wordt geleverd aan een burger, een bedrijf of een andere organisatie. Voorheen heette dit een werkproces. Van een ‘Deelproces’ worden de geplande datum en de datum van afhandeling vastgelegd.

Bedrijfsprocessen en deelprocessen zijn van een bepaald type: ‘Bedrijfsprocestype’ en ‘Deelprocestype’. Een ‘Deelprocestype’ is deel van een ‘Bedrijfsprocestype’, en een ‘Bedrijfsprocestype’ kan onderdeel zijn van andere bedrijfsprocestypen. Een ‘Bedrijfsprocestype’ heeft een of meer zaaktypen en een of meer producttypen. Een ‘Zaak’ is van een ‘Zaaktype’; zowel een ‘Zaak’ als een ‘Zaaktype’ heeft een ‘Producttype’ uit Model VTH. Een ‘Producttype’ is een categorie of variant van producten die dezelfde aard of kenmerken delen.

[bedrijfsprocessen]: image/EAID_63323A39_82A4_4607_8A45_E4CBD1D800B0.jpg "Bedrijfsprocessen"
