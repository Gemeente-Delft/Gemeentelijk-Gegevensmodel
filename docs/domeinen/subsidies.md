# Subsidies

In het gegevensmodel voor subsidies staat ‘Subsidie’ centraal. Hiermee wordt een van een ingaande of uitgaande subsidie afgebeeld. Bij een ‘Subsidie’ is altijd een ‘Subsidieaanvraag’ en er kan een ‘Subsidiebeschikking’ aan gekoppeld zijn. Afhankelijk of het een inkomende of een uitgaande ‘Subsidie’ is een ‘Medewerker’ (van de Gemeente) aanvrager of behandelaar (via de relaties). Ook afhankelijk of het een Inkomende of uitgaande ‘Subsidie’ is een (extern) ‘Rechtspersoon’ aanvrager of verstrekker. Als aanvrager kan het een natuurlijk persoon zijn of een niet-natuurlijk persoon. Een verstrekker kan een willekeurige subsidieverstrekkende partij zijn.

Op basis van een ‘Subsidie’ kunnen er meerdere voorschotten ontvangen/betaald worden, en kunnen er meerdere taken bij een ‘Medewerker’ van de gemeente liggen. Ook kunnen er meerdere rapportagemomenten aan een subsidie zijn gekoppeld.

Een ‘Subsidieprogramma’ gaat over een of meer subsidies; een ‘OrganisatorischeEenheid’ (afdeling) is verantwoordelijk voor het programma. Subsidies vallen binnen een bepaalde ‘Sector’ en zijn gekoppeld aan een ‘Kostenplaats’.
‘Subsidiecomponent’ stelt ons in staat een subsidie in componenten over meerdere kostenplaatsen te verdelen. 

![Gegevensdefinities Subsidies][subsidies]

In de volgende figuur is uitgewerkt hoe een subsidie aansluit op de kostenplaatsen en boekingen uit [Financiën](financien.md).

![Subsidie en Kostenplaats][subsidieEnKostenplaats]

Een ‘Subsidiecomponent’ is een onderdeel van een subsidie met een eigen ‘Kostenplaats’, waarvan het toegekende en het gereserveerde bedrag worden vastgelegd. Per ‘Subsidiecomponent’ zijn een of meer betaalmomenten gepland. Een ‘Betaalmoment’ is het moment waarop een bepaald deel van de subsidie betaald moet worden, met de datum, het bedrag en of het om een voorschot gaat. Ook een ‘Subsidie’ zelf kan aan een ‘Kostenplaats’ zijn gekoppeld.

De betalingen die in het kader van een subsidie plaatsvinden, staan als ‘Mutatie’ op de kostenplaatsen. Een ‘Mutatie’ uit het model Financiën is de boeking van een bedrag van de ene hoofdrekening naar de andere op een datum, toegeschreven aan één ‘Kostenplaats’.

[subsidies]: image/EAID_F408BDED_51D4_4204_9B95_F0C6C2474DC3.jpg "Gegevensdefinities Subsidies"
[subsidieEnKostenplaats]: image/EAID_ACD61AD1_1B3D_46aa_96E7_F438387BE495.jpg "Subsidie en Kostenplaats"
