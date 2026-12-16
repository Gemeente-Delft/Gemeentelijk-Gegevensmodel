# RGBZ

The Reference Model for Municipal Basic Case Data (RGBZ, Dutch: *Referentiemodel Gemeentelijke Basisgegevens Zaken*) specifies the data and its coherence that municipalities, their collaborating organisations and their customers minimally need to be sufficiently informed about ongoing and completed cases. The information model is aimed at:

- Adequately informing those involved in and interested in a case. This ranges from external and internal initiators of a case, via co-handlers, to those interested in the publication of the case or its result, to management in need of steering information.
- Being able (also after the fact) to account for the case, both substantively (has the case been handled properly) and procedurally (has the case been handled in the right way).
- Reconstructing the case — or its handling — if needed.

The information model contributes to:

- improving services to citizens,
- supporting electronic service delivery,
- improving the municipality's operations,
- more adequately managing the increasingly digital documentary information and archiving.

The diagram below shows the RGBZ model. Note that cases always relate to one or more objects from other domains. For clarity those objects are not included in the diagram.

![RGBZ model](image/EAID_8AC9A512_0538_48f7_B25E_5BC65B17A147.jpg)

<em>Diagram (in Dutch): the RGBZ (case-oriented working) information model.</em>

For more information about the RGBZ model, see these [GEMMA pages](https://vng-realisatie.github.io/RGBZ/) (in Dutch).

## Business processes

The next figure elaborates how cases relate to business processes and product types.

![Business processes][bedrijfsprocessen]

<em>Diagram (in Dutch): Bedrijfsproces and Deelproces with their types, linked to Zaak, Zaaktype and Producttype.</em>

A *Bedrijfsproces* (business process) is a series of activities to be carried out in succession that contributes to a specific result, such as the delivery of a product or service. For a *Bedrijfsproces*, the name, a description, the start and end date and an indication of whether it has been completed are recorded. A *Bedrijfsproces* is carried out within one or more cases, and one or more business processes are carried out within a *Zaak* (case).

A *Bedrijfsproces* consists of sub-processes. A *Deelproces* (sub-process) is an ordered series of process steps carried out within one organisational unit, with the aim of making a specific contribution to a service that is ultimately delivered to a citizen, a business or another organisation. It was previously called a work process. For a *Deelproces*, the planned date and the date of completion are recorded.

Business processes and sub-processes are of a particular type: *Bedrijfsprocestype* (business process type) and *Deelprocestype* (sub-process type). A *Deelprocestype* is part of a *Bedrijfsprocestype*, and a *Bedrijfsprocestype* may be part of other business process types. A *Bedrijfsprocestype* has one or more case types and one or more product types. A *Zaak* is of a *Zaaktype* (case type); both a *Zaak* and a *Zaaktype* have a *Producttype* (product type) from Model VTH. A *Producttype* is a category or variant of products sharing the same nature or characteristics.

[bedrijfsprocessen]: image/EAID_63323A39_82A4_4607_8A45_E4CBD1D800B0.jpg "Business processes"
