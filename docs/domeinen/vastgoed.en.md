# Municipal Real Estate

Municipal real estate concerns cadastral real-estate objects. This object type is taken from the Core: RSGB. For these real-estate objects, the object type *Object* is defined. Objects may consist of building parts and building-part elements. All objects and their building parts and elements are included in a *MJOP* (Multi-year Maintenance Plan). The link in the data model goes via *MJOP items*. When work is actually carried out, a *Work Order* is created and used as the order for work by a *Supplier*. A *Supplier* may have won a tender.

Rental and sale contracts are modelled per Core:RSGB via the object type *Property Right*. A *Property Right* has either an owner or a tenant attached. Both are *Legal entity* from Core:RSGB.

The *Object* is linked to a *Cost Centre* from the financial model, and the *Work Order* belongs to an *Obligation* from the financial model — anchoring the link with Finance.

The above is shown in the figures below.

![Real Estate data model][gegevensmodelVastgoed]

<em>Diagram (in Dutch): data model for Municipal Real Estate — Object, MJOP, Work Order, and link to Cost Centre.</em>

The relationship with suppliers is shown below.

![Real Estate — Suppliers][vastgoedLeveranciers]

<em>Diagram (in Dutch): relationship between Work Orders and Suppliers in the real-estate model.</em>

The municipal real-estate object type *Real Estate Object* is linked to *Cadastral Real Estate*. After all, *Real Estate Object* represents ownership of a particular object; ownership of real estate is recorded in the BRK and available through *Cadastral Real Estate*. The link is many-to-many, since one holding may span multiple parcels and one parcel may bear multiple holdings (apartment rights).

*Named Objects* are linked to a *Cadastral Real Estate* — these may be *Other Built Object*, *Residence Object*, *Standplaats*, *Ligplaats* or *Other Named Terrain*. They each have a *Number Designation* that determines the address.

The link to the owner of a *Cadastral Real Estate* runs through *Property Right* (ZakelijkRecht) and *Name Designation* (Tenaamstelling). Other kinds of property right also exist — right of usufruct, right of way, etc.

The cadastral object types are elaborated in more detail under [Public Space](ruimteAlgemeen.en.md#bag-base-registration-of-addresses-and-buildings). Per RSGB 3.0, *Name Designation* sits between *Property Right* and *Legal Entity*. The relationship *gerelateerd* (related; see the ["Varkensoortje" pattern](../generatie.en.md#example-c)) from *Cadastral Real Estate* to itself has also been added, making it easy to determine on which parcel a given apartment right lies.

![Real Estate — Relationship to RSGB][vastgoedRelatieRSGB]

<em>Diagram (in Dutch): how Municipal Real Estate relates to RSGB — Cadastral Real Estate, Property Right, Named Objects.</em>

## Anchoring in RSGB and BAG

The next figure fully elaborates the anchoring of municipal real estate in the RSGB and the BAG described above.

![Real Estate anchoring in RSGB and IMBAG][vastgoedVerankering]

<em>Diagram (in Dutch): Vastgoedobject linked to cadastral real estate, property rights, persons and the BAG (addressable objects, number designations, public spaces, neighbourhoods, districts, places and municipalities).</em>

A *Vastgoedobject* (real estate object) is a parcel or property on which the municipality holds a property right, and which is optionally let, leased or otherwise made available to a third party. Besides *KadastraleOnroerendeZaak* (cadastral real estate), a *Vastgoedobject* is linked to a *Pand* (building) and a *Verblijfsobject* (residence object) from the BAG. A *Vastgoedobject* has zero or more lettable units (*Verhuurbaar Eenheid*): units that can be let individually. A *Vastgoed Contract* (real estate contract) is an agreement between two or more parties, has one *Rechtspersoon* (legal entity) and consists of one or more contract lines (*Vastgoedcontractregel*), with among other things an amount, a frequency and a start and end date. Contract lines are linked to the *Vastgoedobject* and can concern a *Verhuurbaar Eenheid*.

The link between a *KadastraleOnroerendeZaak* and the BAG runs via *Locatieonroerendezaak* (location of real estate): the location of a registered property, with a description, the built-up land-use code, the address type and a geometry. A *Locatieonroerendezaak* belongs to one *KadastraleOnroerendeZaak* and has one *AdresseerbaarObject* (addressable object). Specialisations of *AdresseerbaarObject* are *Verblijfsobject*, *Standplaats* (pitch), *Ligplaats* (mooring), *OverigBenoemdTerrein* (other named terrain) and *OverigGebouwdObject* (other built object). An *AdresseerbaarObject* has a *Nummeraanduiding* (number designation) as main address and zero or more number designations as secondary addresses. A *Nummeraanduiding* lies on an *OpenbareRuimte* (public space), lies in a *Buurt* (neighbourhood) and possibly in a *Woonplaats* (place); neighbourhoods lie in a *Wijk* (district) and places in a *Gemeente* (municipality).

In an *Appartementsrechtsplitsing* (apartment-right division), the right to a piece of land or to a building with its associated land is divided into apartment rights. *KpBetrokkenBij* and *KpOnstaanUit* link an *Appartementsrechtsplitsing* to the property rights involved in it and from which the division arose, each with a start and end date of validity.

## WOZ

The next figure shows how the data under the Valuation of Immovable Property Act (Wet WOZ) connect to the BRK and the BAG.

![Real Estate WOZ][vastgoedWOZ]

<em>Diagram (in Dutch): WOZ-object with its sub-objects, values, interests and location designation, linked to the BRK and the BAG.</em>

A *WOZ-object* is the immovable property whose value must be determined and established under the Wet WOZ. A *WOZ-object* consists of one or more WOZ sub-objects (*WOZ-deelobject*): separate elements that are relevant for substantiating the established value. A *WOZ-deelobject* can consist of a *Pand* and of an *AdresseerbaarObject* from the BAG. A *WOZ-object* contains zero or more cadastral real estate objects (*KadastraleOnroerendeZaak*) and lies on at most one *OpenbareRuimte*. A *WOZ-Waarde* (WOZ value) is the value of the WOZ-object established under the Wet WOZ as at the valuation date; a *WOZ-object* can have several WOZ values.

A *WOZ-Belang* (WOZ interest) records which (legal) person the municipality has designated as interested owner, interested user or co-interested party of the WOZ-object. A *WOZ-object* has one or more WOZ interests, each of one *Rechtspersoon*. A *WOZ-object* has a *LocatieaanduidingWozObject* (location designation): a further designation of the WOZ-object, with a location description, which is linked to a *Nummeraanduiding* from the BAG.

[gegevensmodelVastgoed]: image/EAID_00D4246F_6ED7_4690_A180_ACCCD6AB1291.jpg "Real Estate data model"
[vastgoedLeveranciers]: image/EAID_06E44472_8C2A_40eb_9965_DCF91A1322C9.jpg "Real Estate Suppliers"
[vastgoedRelatieRSGB]: image/EAID_EFF3FBED_B92D_4172_B142_567C2B6ACF01.jpg "Real Estate — Relationship to RSGB"
[vastgoedVerankering]: image/EAID_FDB58817_3F2A_4d73_A7DB_7906F9B9EB45.jpg "Real Estate anchoring in RSGB and IMBAG"
[vastgoedWOZ]: image/EAID_0CF01F05_D23F_454a_A0CD_042C2DD9EE7D.jpg "Real Estate WOZ"
