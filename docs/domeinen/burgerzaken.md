# Burgerzaken

De gebruikte entiteiten bij burgerzaken zijn direct afgeleid van de RSGB. De administratie van personen is geheel ondergebracht bij ‘Ingezetene’ en ‘IngeschrevenPersoon’. De ingezetenen geven de definitie voor de inwoners en de ingezetenen geven de definitie voor inwoners met een Nederlandse identiteit, waardoor stemrecht en dergelijke kan worden verkregen. Uitwerking is te vinden in de volgende figuur.  

![Gegevens Burgerzaken][burgerzakenGegevens]

Ingeschreven personen kunnen een rijbewijs en reisdocumenten (paspoort of identiteitskaart) hebben.  ‘Ingezetene’ en ‘Ingeschreven Persoon’ worden in de RSGB aangeduid als subjecten. Bovenstaand model steunt hier sterk op. In de hierop volgende figuur is de gehele uitwerking, zoals die in het GGM wordt toegepast te zien.

![Subjecten][subjecten]

De uitwerking van de baliewerkzaamheden in het kader van burgerzaken steunt sterk op het model van dienstverlening. In de volgende figuur is de koppeling van ‘Klantcontact’ met ‘Zaak’ uit het RGBZ getoond. Hier is te zien dat een ‘Klantcontact’ betrekking kan hebben op een ‘Zaak’. Een ‘AanvraagOfMelding’ kan leiden tot een ‘Zaak’.

Ten opzichte van de RGBZ is het model uitgebreid met een ‘Betaling’ en ‘Heffing’, immers de gemeente legt voor veel producten en diensten een ‘Heffing’ op waarop een ‘Betaling’ plaats moet vinden.

![Objecttypen Dienstverlening][dienstverlening]

In de volgende figuur is de relatie van de ‘Betrokkene’ met het ‘Klantcontact’ en de ‘Zaak’ te zien.

![Objecttypen Betrokkenen][betrokkene]

[burgerzakenGegevens]: image/EAID_D9511F60_3CA7_43bd_B6C8_F66447D66DBA.jpg "Gegevens Burgerzaken"
[subjecten]: image/EAID_30391B0F_CF52_4dc1_BC1B_36D428BF0120.jpg "Subjecten"
[dienstverlening]: image/EAID_48B6C3F9_CCF1_4794_8252_FC6543409B78.jpg "Objecttypen Dienstverlening"
[betrokkene]: image/EAID_1D7802F4_3458_4bb4_8431_16C7F85473FC.jpg "Objecttypen Betrokkenen"
