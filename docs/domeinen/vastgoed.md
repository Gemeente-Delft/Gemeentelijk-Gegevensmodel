# Gemeentelijk Vastgoed

Het vastgoed van de gemeente betreft kadastrale onroerende zaken. Dit objecttype is overgenomen uit de Kern:RSGB. Voor deze onroerende zaken is het objecttype ‘Object’ gedefinieerd. Deze objecten kunnen uit bouwdelen en bouwdeelelementen bestaan. Alle objecten en bijbehorende bouwdelen en bouwdeelelementen worden opgenomen in een MJOP (Meerjarig Onderhoudsplan). Koppeling in het gegevensmodel verloopt via de MJOP-Items. Bij het feitelijk uitvoeren van werkzaamheden wordt een ‘Werkbon’ aangemaakt die de wordt gebruikt als opdracht voor werkzaamheden door een ‘Leverancier’. Een ‘Leverancier’ kan een aanbesteding hebben gewonnen.
Huurcontracten en koopcontracten worden volgens Kern:RSGB gemodelleerd via het objecttype ‘ZakelijkRecht’. Hieraan is dan wel een eigenaar, dan wel een huurder gekoppeld. Beide zijn een ‘Rechtspersoon’ uit de Kern: RSGB.
Het ‘Object’ is gekoppeld aan een ‘Kostenplaats’ uit het financiële model en de ‘Werkbon’ hoort bij een ‘Verplichting’ uit het financiële model. Zo is de koppeling met financiën verankerd.
Bovenstaande is weergegeven in onderstaande figuren.

![Gegevensmodel Vastgoed][gegevensmodelVastgoed]

De relatie met leveranciers is weergegeven in onderstaand figuur.

![Vastgoed Leveranciers][vastgoedLeveranciers]

Het gemeentelijk vastgoed objecttype ‘Vastgoedobject’ is gekoppeld aan ‘KadastraleOnroerendeZaak’. Immers met het objecttype ‘Vastgoedobject’ wordt het bezit van een bepaald object weergegeven. Bezit van onroerende zaken is vastgelegd in de BRK, en beschikbaar via ‘KadastraleOnroerendeZaak’. Deze koppeling verloopt via een meer-op-meer-relatie, aangezien een bezit meerdere percelen kan beslaan, en er meerdere bezittingen op een perceel kunnen liggen (in het geval van appartementsrechten).
Aan een ‘KadastraleOnroerendeZaak’ zijn adresseerbare objecten (‘AdresseerbaarObject’) gekoppeld; dit kunnen een ‘Verblijfsobject’, ‘OverigGebouwdObject’, ‘Standplaats’, ‘Ligplaats’ of ‘OverigBenoemdTerrein’ zijn. Deze hebben op hun beurt een ‘Nummeraanduiding’, waarmee het adres kan worden bepaald.
De koppeling naar de eigenaar van een ‘KadastraleOnroerendeZaak’ verloopt via het ‘ZakelijkRecht’ en de ‘Tenaamstelling’. Er bestaan overigens ook andere soorten zakelijkrecht, zoals: recht van vruchtgebruik en recht van overpad.  

De kadastrale objecttypen zijn verder uitgewerkt bij [Openbare ruimte](ruimteAlgemeen.md#bag-basisregistratie-adressen-en-gebouwen). Conform RSGB 3.0 ligt de ‘Tenaamstelling’ tussen ‘ZakelijkRecht’ en ‘Rechtspersoon’. Ook is de relatie ‘gerelateerd’ ([varkensoortje](../generatie.md#voorbeeld-c)) van ‘KadastraleOnroerendeZaak’ met zichzelf toegevoegd. Dit om het gemakkelijk mogelijk te maken de bepalen op welk perceel een bepaald appartementsrecht ligt.

![Vastgoed Relatie tot RSGB][vastgoedRelatieRSGB]

## Verankering in RSGB en BAG

In de volgende figuur is de hiervoor beschreven verankering van het gemeentelijk vastgoed in de RSGB en de BAG volledig uitgewerkt.

![Vastgoed verankering RSGB IMBAG][vastgoedVerankering]

Een ‘Vastgoedobject’ is een perceel of vastgoed waarop de gemeente een zakelijk recht heeft, en dat optioneel is verhuurd, verpacht of anderszins in gebruik is gegeven aan een derde partij. Behalve aan ‘KadastraleOnroerendeZaak’ is een ‘Vastgoedobject’ gekoppeld aan een ‘Pand’ en een ‘Verblijfsobject’ uit de BAG. Een ‘Vastgoedobject’ heeft nul of meer verhuurbare eenheden (‘Verhuurbaar Eenheid’): eenheden die individueel verhuurbaar zijn. Een ‘Vastgoed Contract’ is een afspraak tussen twee of meer partijen, heeft één ‘Rechtspersoon’ en bestaat uit een of meer contractregels (‘Vastgoedcontractregel’), met onder meer een bedrag, een frequentie en een begin- en einddatum. Contractregels zijn gekoppeld aan het ‘Vastgoedobject’ en kunnen een ‘Verhuurbaar Eenheid’ betreffen.

De koppeling tussen een ‘KadastraleOnroerendeZaak’ en de BAG verloopt via ‘Locatieonroerendezaak’: de locatie van een geregistreerd goed, met een omschrijving, de cultuurcode bebouwd, het adrestype en een geometrie. Een ‘Locatieonroerendezaak’ hoort bij één ‘KadastraleOnroerendeZaak’ en heeft één ‘AdresseerbaarObject’. Specialisaties van ‘AdresseerbaarObject’ zijn ‘Verblijfsobject’, ‘Standplaats’, ‘Ligplaats’, ‘OverigBenoemdTerrein’ en ‘OverigGebouwdObject’. Een ‘AdresseerbaarObject’ heeft een ‘Nummeraanduiding’ als hoofdadres en nul of meer nummeraanduidingen als nevenadres. Een ‘Nummeraanduiding’ ligt aan een ‘OpenbareRuimte’, ligt in een ‘Buurt’ en eventueel in een ‘Woonplaats’; buurten liggen in een ‘Wijk’ en woonplaatsen in een ‘Gemeente’.

Bij een ‘Appartementsrechtsplitsing’ is het recht op een stuk grond of op een gebouw met de bijbehorende grond gesplitst in appartementsrechten. ‘KpBetrokkenBij’ en ‘KpOnstaanUit’ koppelen een ‘Appartementsrechtsplitsing’ aan de zakelijke rechten die erbij betrokken zijn en waaruit de splitsing is ontstaan, elk met een begin- en einddatum van geldigheid.

## WOZ

In de volgende figuur is uitgewerkt hoe de gegevens op grond van de Wet waardering onroerende zaken (Wet WOZ) aansluiten op de BRK en de BAG.

![Vastgoed WOZ][vastgoedWOZ]

Een ‘WOZ-object’ is de onroerende zaak waarvan op grond van de Wet WOZ de waarde moet worden bepaald en vastgesteld. Een ‘WOZ-object’ bestaat uit een of meer WOZ-deelobjecten (‘WOZ-deelobject’): afzonderlijke elementen die voor de onderbouwing van de vastgestelde waarde van belang zijn. Een ‘WOZ-deelobject’ kan bestaan uit een ‘Pand’ en uit een ‘AdresseerbaarObject’ uit de BAG. Een ‘WOZ-object’ bevat nul of meer kadastrale onroerende zaken (‘KadastraleOnroerendeZaak’) en ligt aan ten hoogste één ‘OpenbareRuimte’. Een ‘WOZ-Waarde’ is de op grond van de Wet WOZ vastgestelde waarde van het WOZ-object naar de waardepeildatum; een ‘WOZ-object’ kan meerdere WOZ-waarden hebben.

Een ‘WOZ-Belang’ legt vast welke (rechts)persoon door de gemeente is aangewezen als belanghebbende eigenaar, belanghebbende gebruiker of medebelanghebbende van het WOZ-object. Een ‘WOZ-object’ heeft een of meer WOZ-belangen, elk van één ‘Rechtspersoon’. Bij een ‘WOZ-object’ hoort een ‘LocatieaanduidingWozObject’: een nadere aanduiding van het WOZ-object, met een locatieomschrijving, die is gekoppeld aan een ‘Nummeraanduiding’ uit de BAG.

[gegevensmodelVastgoed]: image/EAID_00D4246F_6ED7_4690_A180_ACCCD6AB1291.jpg "Gegevensmodel Vastgoed"
[vastgoedLeveranciers]: image/EAID_06E44472_8C2A_40eb_9965_DCF91A1322C9.jpg "Vastgoed Leveranciers"
[vastgoedRelatieRSGB]: image/EAID_EFF3FBED_B92D_4172_B142_567C2B6ACF01.jpg "Vastgoed Relatie tot RSGB"
[vastgoedVerankering]: image/EAID_FDB58817_3F2A_4d73_A7DB_7906F9B9EB45.jpg "Vastgoed verankering RSGB IMBAG"
[vastgoedWOZ]: image/EAID_0CF01F05_D23F_454a_A0CD_042C2DD9EE7D.jpg "Vastgoed WOZ"
