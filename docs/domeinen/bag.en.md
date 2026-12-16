# BAG

The Base Registrations of Addresses and Buildings (BAG) contain data on all addresses and buildings in the Netherlands.

The main goal of the BAG is to uniquely identify and designate addressable objects and buildings. This creates a clear relationship between addressing and the object the address relates to, and lays the basis for more unambiguous relationships between different registrations.

The next figure shows the BAG model:

![BAG model](./image/EAID_53E16E43_EDF1_4b47_B0DD_C77D8FEFCCA3.jpg)

<em>Diagram (in Dutch): the BAG (Addresses and Buildings) information model.</em>

For more information about the BAG information model, see the [BAG Catalogue](https://www.geobasisregistraties.nl/documenten/publicatie/2018/03/12/catalogus-2018) and [Stelselpedia](https://www.amsterdam.nl/stelselpedia/bag-index/catalogus-bag/) (both in Dutch).

## Address designation

In several places in the GGM an address is recorded with *Adresaanduiding* (address designation), for example for *MOR-AanvraagOfMelding*, *Vastgoedobject* and *Locatie*. The next figure shows how an *Adresaanduiding* refers to the *Nummeraanduiding* (address number designation) from the BAG.

![Address designation and BAG][adresaanduidingEnBAG]

<em>Diagram (in Dutch): Adresaanduiding with its attributes, referring to Nummeraanduiding from the BAG.</em>

An *Adresaanduiding* contains the street name, the municipality name, the house number, the house letter, the house number addition, the postcode and a BAG identification. An *Adresaanduiding* refers to at most one *Nummeraanduiding*: a designation of a residence object, a pitch or a mooring assigned by the competent municipal body.

## Investigation

A characteristic of a BAG object is placed under investigation when a formal feedback report or a correction request has not been dealt with within two working days. This is recorded with the object type *Onderzoek* (investigation), elaborated in the next figure.

![Investigation][onderzoek]

<em>Diagram (in Dutch): Onderzoek referring to the BAG object under investigation.</em>

An *Onderzoek* refers through the relationship *objectidentificatie* (object identification) to the object under investigation: a *Woonplaats*, *OpenbareRuimte*, *Nummeraanduiding*, *Pand*, *Verblijfsobject*, *Standplaats* or *Ligplaats*. The attribute *objecttype* indicates which object class is under investigation, and the attribute *kenmerk* which characteristic or relationship of the object, for example the geometry or the status of a *Pand* (building), or the main address of a *Verblijfsobject* (residence object). An *Onderzoek* also records when the characteristic was placed under investigation by the source holder and when the investigation was completed, when the investigation was registered, and the number and date of the source document.

[adresaanduidingEnBAG]: image/EAID_92909E43_46E7_43d1_B7B5_296AFC35D178.jpg "Address designation and BAG"
[onderzoek]: image/EAID_9B0FEF1A_4146_409e_8B71_B12D4B4AB8A8.jpg "Investigation"
