# RSGB

The *Reference Model for the System of Municipal Basic Data* (RSGB, Dutch: *Referentiemodel Stelsel van Gemeentelijke Basisgegevens*) is a municipal standard that helps structure and exchange basic data within government.

The RSGB provides a standardised model for recording and exchanging essential information such as addresses, buildings, roads and other municipal data. The goal of the municipal RSGB is to promote consistency, interoperability and efficiency within municipal information provision, so data can easily be exchanged between municipal systems and organisations.

The RSGB is based on the Base Registrations of Addresses (BRA), Buildings (BRG), Persons (GBA), Businesses (NHR), Cadastre (BRK) and Real-estate Valuation (BRWOZ), and on the large-scale topography defined in the Geographic Information Model (IMGeo). Additional data from the 1998 predecessor of the reference model — GFO BasisGegevens — has been added, keeping the model deliberately constrained.

The reference model is built from:

- object types such as *Verblijfsobject* (Residence Object) and *Ingeschreven persoon* (Registered Person);
- attribute kinds describing their properties, such as *Bruto inhoud* (Gross volume) and *Voornamen* (Given names);
- relationship kinds between these object types, such as *Registered person resides in Residence Object*.

Because of this setup, the RSGB is not tied to a single domain — elements from the RSGB appear in various domains. The model can therefore also be used to visualise relationships between domains.

The diagram below shows the RSGB at a high level:

![RSGB model](./image/EAID_BE50EA2F_917E_434f_91ED_0EB06CCBEFB6.jpg)

<em>Diagram (in Dutch): high-level overview of the RSGB (Reference Model for the System of Municipal Basic Data).</em>

For more information about the RSGB, see these [GEMMA pages](https://vng-realisatie.github.io/RSGB/) (in Dutch).

## Registration of rights and annotation

The next figure shows two object types for the rights on cadastral objects: *Tenaamstelling* (registration of a right in a person's name) and *Aantekening* (annotation).

![Registration of rights][tenaamstelling]

<em>Diagram (in Dutch): Tenaamstelling and Aantekening with their attributes.</em>

A *Tenaamstelling* forms the relationship between a right and a person and indicates which right, with the exception of mortgage and attachment, a person exercises on a cadastral object. For a *Tenaamstelling*, the share in the right, the marital status at the time of acquisition, the kind of partnership (such as a professional partnership, general partnership or limited partnership) on behalf of which a natural person acquired the registration, and the start and end date of validity are recorded, among other things. In the model, a *Rechtspersoon* has registrations of rights, and a *Tenaamstelling* relates to one *ZakelijkRecht* (property right). How a property right rests on a cadastral object is described in [Public Space](ruimteAlgemeen.en.md#cadastral-objects-and-restrictions).

An *Aantekening* is an addition to the registration of a registered property concerning facts that may affect the exercise of the rights to that property. For an *Aantekening*, the nature, a description, the boundary of the area to which the annotation applies, whether the annotation concerns part of the parcel, and the end date of the annotation and of the right are recorded, among other things. Several annotations may belong to one *Tenaamstelling*.

[tenaamstelling]: image/EAID_9954AB09_9924_4152_AFE2_55EDC153747C.jpg "Registration of rights"
