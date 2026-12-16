# Sport

To keep good oversight of sport policy, sport locations in the city are administered. A *Sport Location* can be a *Sports Park* with multiple fields, or an *Indoor Venue*. *Line Marking* indicates the kind of markings at the location — football, handball, basketball — because locations with different markings are used for different sports and are not readily usable by every sports club. *Line Marking* therefore belongs to a *Sport*. Only for *Indoor Venues* are *Sport Materials* administered.

![Sport policy][sportbeleid]

<em>Diagram (in Dutch): sport-policy data model — sport locations, line marking, sports and materials.</em>

*Sport Locations* are used by a *Sports Club* and/or a *School*. Often the school rents locations out to the sports club. Schools and sports clubs are *Non-Natural Persons*. A *Sports Club* runs one or more *Sports*.

The next figure shows the relationship of sport object types to *District*, the BAG and inspection reports. *Indoor Venues* serve a particular *District*; *Outdoor Venues* serve the entire municipality. *Indoor Venues* are located in a *Residence Object*, establishing the link with the BAG. *Sports Parks* and *Fields* are on an *Other Named Terrain*.

Inspection reports are recorded in a *Document*.

![Sport locations][sportlocaties]

<em>Diagram (in Dutch): data model linking sport locations to districts, BAG objects and inspection reports.</em>

## Swimming pools

In version 3.0.0 Model Sport was extended with swimming pools and with the use and schedules of sport locations. This extension comes from the Swimming pools proposal by VNG Realisatie (2026).

![Swimming pools][zwembaden]

<em>Diagram (in Dutch): swimming pool, use, customer, schedule and schedule activity, with the link to sport location and Zwembadgebouw.</em>

A *Zwembad* (swimming pool) is an artificial basin of water intended for swimming or bathing. For a *Zwembad*, among other things the kind, the dimensions, the minimum and maximum depth and the number of lanes are recorded, and whether it is an outdoor pool and whether it has a movable floor. A *Zwembad* lies on a *Sportlocatie* (sport location) and is part of a *Zwembadgebouw* (swimming-pool building). The *Zwembadgebouw* is a management object from IMBOR 2025, see [Public Space](ruimteAlgemeen.en.md#management-objects).

*Gebruik* (use) records that an *Afnemer* (customer) uses a *Sportlocatie* in a given period, according to a *Gebruikstype* (type of use), such as rental, free access, single admission, a ten-visit card or a subscription. An *Afnemer* is a *Rechtspersoon* (legal entity): a natural person or, for example, a school or club. The use can lead to a *Factuur* (invoice) from the [Finance](financien.en.md) domain.

A *Rooster* (schedule) describes what is planned on a *Sportlocatie* in a given period, and consists of *Roosteractiviteiten* (schedule activities), such as lane swimming, swimming lessons or a club training, at a fixed time or according to a recurrence pattern. A *Rooster* is maintained by an *OrganisatorischeEenheid* (organisational unit) of the municipality.

*Gebruik*, *Gebruikstype*, *Rooster*, *Roosteractiviteit* and *Afnemer* are in Model Sport itself and are attached to *Sportlocatie*. They can therefore also be used for sport locations other than swimming pools.

[sportbeleid]: image/EAID_25BCAA7D_6255_4f3a_8408_DF91881FE29F.jpg "Sport policy"
[sportlocaties]: image/EAID_BA23F316_FE48_49a8_A26D_9B1D14713F76.jpg "Sport locations"
[zwembaden]: image/EAID_5B708D19_E69C_49dd_A9AD_C0E58A573CC5.jpg "Swimming pools"
