# RSGB

Het “Referentiemodel Stelsel van Gemeentelijke Basisgegevens (RSGB) is een gemeentelijke standaard die helpt bij het structureren en uitwisselen van basisgegevens binnen de overheid. 
Het RSGB biedt een gestandaardiseerd model voor het vastleggen en uitwisselen van essentiële informatie, zoals adressen, gebouwen, wegen, en andere gemeentelijke gegevens. 
Het doel van het gemeentelijk RSGB is om consistentie, interoperabiliteit en efficiëntie te bevorderen binnen de gemeentelijke informatievoorziening, zodat gegevens eenvoudig kunnen 
worden uitgewisseld tussen verschillende gemeentelijke systemen en organisaties.

Het RSGB is gebaseerd op de Basisregistraties Adressen (BRA), Gebouwen (BGR), Personen (GBA), Bedrijven (NHR), Kadaster (BRK) en WOZ (BRWOZ) en op de grootschalige
topografie die in het Informatiemodel Geografie (IMGeo) is gedefinieerd. We hebben dit aangevuld met gegevens van de voorloper van het referentiemodel, het GFO BasisGegevens
uit 1998, waarbij het model bewust beperkt gehouden is. 

Het referentiemodel is opgebouwd uit:

- objecttypen zoals ‘Verblijfsobject’ en ‘Ingeschreven persoon’;
- attribuutsoorten die eigenschappen van deze objecttypen beschrijven zoals ‘Bruto inhoud’ en ‘Voornamen’;
- relatiesoorten tussen deze objecttypen zoals ‘Ingeschreven persoon verblijft in Verblijfsobject’.

Door deze opzet is het RSGB niet gebonden aan één specifiek domein maar komen elementen uit het RSGB in verschillende domeinen voor. Het model is dan ook te gebruiken om de relaties tussen 
verschillende domeinen in beeld te brengen.

In onderstaand diagram ziet u het RSGB op hoofdlijnen:
![Model RSGB](./image/EAID_BE50EA2F_917E_434f_91ED_0EB06CCBEFB6.jpg)


Voor meer informatie over het RSGB kunt u terecht bij deze [GEMMA Pagina's](https://vng-realisatie.github.io/RSGB/)

## Tenaamstelling en aantekening

In de volgende figuur staan twee objecttypen voor de rechten op kadastrale objecten: ‘Tenaamstelling’ en ‘Aantekening’.

![Tenaamstelling][tenaamstelling]

Een ‘Tenaamstelling’ vormt de relatie tussen een recht en een persoon en geeft aan welk recht, met uitzondering van hypotheek en beslag, door een persoon wordt uitgeoefend op een kadastraal object. Van een ‘Tenaamstelling’ worden onder meer het aandeel in het recht, de burgerlijke staat ten tijde van de verkrijging, de aard van het samenwerkingsverband (zoals een maatschap, vof of cv) namens welk een natuurlijk persoon de tenaamstelling heeft verkregen, en de begin- en einddatum van de geldigheid vastgelegd. In het model heeft een ‘Rechtspersoon’ tenaamstellingen, en heeft een ‘Tenaamstelling’ betrekking op één ‘ZakelijkRecht’. Hoe een zakelijk recht rust op een kadastraal object, staat bij [Openbare ruimte](ruimteAlgemeen.md#kadastrale-objecten-en-beperkingen).

Een ‘Aantekening’ is een aanvulling op de registratie van een registergoed met betrekking tot feiten die gevolgen kunnen hebben voor de uitoefening van de rechten op dit registergoed. Van een ‘Aantekening’ worden onder meer de aard, een omschrijving, de begrenzing van het gebied waarop de aantekening betrekking heeft, of de aantekening een gedeelte van het perceel betreft, en de einddatum van de aantekening en van het recht vastgelegd. Bij een ‘Tenaamstelling’ kunnen meerdere aantekeningen horen.

[tenaamstelling]: image/EAID_9954AB09_9924_4152_AFE2_55EDC153747C.jpg "Tenaamstelling"
