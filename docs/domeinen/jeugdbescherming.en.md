# Youth Protection and Probation

The Youth Protection and Probation domain describes the data on care reports: reports in which concerns are raised about the safety, health or development of a child or young person. The model builds on the generic model of the [social domain](socdomeingeneriek.en.md) and on *AanvraagOfMelding* (application or notification) from [Service Delivery](dienstverlening.en.md). The definitions of the object types are in [Model Jeugdbescherming](../definities/definitie_Model Jeugdbescherming.md).

## Care report

The next figure shows the *Zorgmelding* (care report). The frame *Uitbreiding Zorgmelding* (care report extension) contains the object types added for the care report; the object types outside it come from Service Delivery, the RSGB and the RGBZ.

![Care report][zorgmelding]

<em>Diagram (in Dutch): the care report as a specialisation of AanvraagOfMelding, with worrying situations, areas of life, incidents and informing.</em>

A *Zorgmelding* is an official report to a municipality or youth care organisation in which concerns are raised about the safety, health or development of a child or young person. The report can be made by professionals, such as teachers, general practitioners or the police, but also by citizens or family members. For the care report, the model records among other things the type of care report, the request, a description and whether feedback is wanted.

A *Zorgmelding* is a specialisation of *AanvraagOfMelding*. A care report therefore also has the relationships of *AanvraagOfMelding*: a reporter (a *Rechtspersoon*, legal person), one or more subjects, documents, a handler (a *Medewerker*, employee) and possibly a customer contact, and a care report can lead to a *Zaak* (case).

A *Zorgmelding* concerns exactly one *NatuurlijkPersoon* (natural person), and can also have other natural persons as persons involved. Employees can be linked to the care report as the professional involved.

A *Zorgmelding* is made in response to one or more worrying situations; a *Zorgelijke Situatie* (worrying situation) belongs to exactly one care report. A worrying situation is a circumstance in which the safety, health or development of a child or young person is at stake, for example through neglect, abuse or domestic violence. For the *Zorgelijke Situatie*, a sketch of the situation and a further description are recorded. The situation is explained per *Leefgebied* (area of life): a domain in the life of a child or young person in which factors affect their safety, well-being and development, such as family situation, education, social relationships, health, leisure time and finances.

A *Zorgelijke Situatie* rests on zero or more incidents. An *Incident* from [Generic Social Domain Definitions](socdomeingeneriek.en.md) is a separate event that may deviate from the normal course of affairs, with a start and end time, a description, a type and a location. For an incident, *Informering* (informing) can record whether a natural person has been informed: an *Informering* belongs to exactly one incident and exactly one *NatuurlijkPersoon*, with the date, the response and, where applicable, the reason why the person was not informed.

The type of request, the area of life and the type of incident are recorded with the enumerations *EnumVerzoeksoort*, *EnumLeefgebied* and *EnumIncidenttype*.

[zorgmelding]: image/EAID_96845001_991F_4bd6_9249_FBE26A26AC4C.jpg "Care report"
