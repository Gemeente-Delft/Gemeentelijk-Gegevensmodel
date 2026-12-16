# Mobiliteit

De gegevensdefinities voor mobiliteit sluiten aan op die van Ruimte. Een aantal objecttypen uit [Informatiemodel Beheer Openbare Ruimte (IMBOR)](https://www.crow.nl/thema-s/management-openbare-ruimte/imbor) worden bij verkeer hergebruikt. Het gaat hier om de beheerobjecten:

1. Paal (de mast van een verkeerslicht is een ‘Paal’ van de soort verkeerslichtmast);
2. Sensor (de lussen in het wegdek zijn een ‘Detectielus’, een verbijzondering van Sensor);
3. Kast (de kast van een verkeersregelinstallatie is een ‘Kast’ van de soort VRI-kast).

Bovenstaande objecttypen komen sinds versie 3.0.0 uit IMBOR 2025, en zijn in het GGM uitgewerkt in het onderdeel [Openbare ruimte](ruimteAlgemeen.md#beheerobjecten). Het verkeerslicht zelf is in IMBOR 2025 een eigen objecttype ‘Verkeerslicht’, een verbijzondering van ‘Installatie’. In de volgende figuur is te zien hoe het type ‘Verkeerstelling’ en het type V-log-info worden gegenereerd door deze drie objecttypen.

![Gegevensmodel Verkeerstellingen][tellingen]

In de attributen van V-log-info en verkeerstelling is te zien dat V-Log-info meer informatie kan bevatten. In de volgende figuur zijn de verschillende attributen van de V-Log-objecttypes te zien.

![Attributen V-Log][vlog]

Stremmingen staan afgebeeld in de volgende figuur. Het objecttype ‘Stremming’ betreft een aantal wegdelen en wordt ingevoerd of gewijzigd door een ‘Medewerker’. Iedere ‘Stremming’ heeft een aantal kenmerken:

1. Hindercategorie;
2. Aantal gehinderden;
3. Hinderklasse;
4. Stremmingstatus.

![Verkeer Stremmingen][stremmingen]

Verkeersbesluiten zijn vastgelegd in een ‘Document’.

![Gegevensmodel Verkeersbesluiten][verkeersbesluit]

Voor de bestrijding van gladheid wordt vastgelegd welke routes worden gestrooid en wanneer. Dit is weergegeven in de volgende figuur.

![Gladheid][gladheid]

Een ‘Strooiroute’ is het traject waarop het strooien plaatsvindt. Een ‘StrooirouteUitvoering’ is de route die uiteindelijk is gevolgd voor het strooien, met de geplande en de werkelijke start- en eindtijd. Iedere uitvoering is volgens precies één ‘Strooiroute’ en vindt plaats op ten hoogste één ‘Strooidag’. Een ‘Strooidag’ is een dag waarop op wegen gestrooid wordt ter voorkoming van gladheid. Per ‘Strooidag’ worden de minimum- en de maximumtemperatuur vastgelegd, elk met het tijdstip waarop die is bereikt.

[vlog]: image/vlog.png "Attributen V-Log"
[tellingen]: image/EAID_49A15BF5_AB98_4ab9_AE01_D5636641F455.jpg "Gegevensmodel Verkeerstellingen"
[stremmingen]: image/EAID_72A4FC74_EE1B_4bc1_B5BB_540FCE4D04B1.jpg "Verkeer Stremmingen"
[verkeersbesluit]: image/EAID_280799E6_5FC1_4cd0_90E6_F4DB9C7A78A3.jpg "Gegevensmodel Verkeersbesluiten"
[gladheid]: image/EAID_E5BA04D7_A221_4f36_97AB_6E2D7A11C5BB.jpg "Gladheid"
