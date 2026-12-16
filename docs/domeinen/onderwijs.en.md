# Education

The figure below shows the data tracked for schools and pupils.

![Education — pupils and schools][onderwijs]

<em>Diagram (in Dutch): data model for schools and pupils — enrolments, educational career steps, start qualifications.</em>

A *Pupil* is a *Registered person* and may have enrolments and de-enrolments at multiple schools. Only one current enrolment may exist (i.e. without a matching de-enrolment). At a *School*, a *Pupil* has an *Educational Career* consisting of multiple career steps, each indicating the kind of education and school year. A pupil may also have a *Starting Qualification* or be marked as a *vulnerable young person*.

A *School* is a *Non-natural person* and has one or more locations. A *Location* is of type *Real Estate Object*, establishing the link to municipal real estate. A *School* also has multiple kinds of education.

The next figure shows from which Core object types the persons and the school in the education model are derived.

![Education — relationships with the Core][onderwijsKern]

<em>Diagram (in Dutch): Leerling, Ouder Of Verzorger, School and Leerplichtambtenaar as specialisations of Core object types.</em>

A *Leerling* (pupil) and an *Ouder Of Verzorger* (parent or carer) are both specialisations of *IngeschrevenPersoon* (registered person) from the RSGB. An *Ouder Of Verzorger* is a person who is legally responsible for the care and upbringing of a child. A *School* is a specialisation of *NietNatuurlijkPersoon* (non-natural person). The *Leerplichtambtenaar* (compulsory-education officer) from the [Compulsory Education](leerplicht.en.md) domain, an official who supervises the implementation of the Compulsory Education Act, is a specialisation of *Medewerker* (staff member) from the RGBZ.

[onderwijs]: image/EAID_33E38059_C973_43ff_97EC_B629923074FF.jpg "Education — pupils and schools"
[onderwijsKern]: image/EAID_D33047E8_3A39_4171_A7EC_93B137023ED8.jpg "Education — relationships with the Core"
