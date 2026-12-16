# HR (Human Resources)

The HR policy domain describes the data on the people who work for the municipality: on the basis of which contract, in which function and in which organisational unit, together with data on leave, absence, training, appraisal and recruitment. In version 3.0.0 the model was extended with appointment, deployment and absence. This extension comes from the change proposal for Model HR, which combines the extension for the Absence Portal (Verzuimportaal) of VNG Risicobeheer with the changes from the exploration for Venster voor Bedrijfsvoering (2026).

![HR data model][gegevensmodelHR]

<em>Diagram (in Dutch): the HR data model centred on Werknemer, Aanstellingscontract and Functie.</em>

Central is the *Werknemer* (employee): a person who works for the organisation on the basis of an employment contract. A *Werknemer* is a *Medewerker* from the Core. Linked to the *Werknemer* are *Verlof* (leave), *Verzuim* (absence), *Declaraties* (expense claims), the *Individueel Keuzebudget* (individual choice budget), completed training, disciplinary measures and incidents of violence. A *Werknemer* may have multiple appraisals, given by a manager (also a *Werknemer*).

The kind of leave and the kind of absence are recorded in the enumerations *Verlofsoort* and *Verzuimsoort*, with values such as maternity leave, parental leave and emergency leave, and illness, occupational accident and illness under the safety net of the Sickness Benefits Act. For *Verzuim* the percentage of incapacity for work and the reason the absence ended are also recorded. A *Geweldsincident* records when an employee is confronted with aggression, violence or other undesirable behaviour during or because of the work, with the kind of aggression and the person who caused it.

## Appointment and deployment

The next figure shows on what basis someone works for the municipality, and where and for which function someone is deployed.

![Appointment and deployment][aanstellingEnInzet]

<em>Diagram (in Dutch): the employment contract with its three subtypes, deployment, roles and the link to Model Inkoop.</em>

A *Werknemer* has one or more employment contracts. An *Aanstellingscontract* (employment contract) is the agreement on the basis of which the employee works, with a start and end date, the number of hours per week and the kind of appointment, such as a regular employment contract, a temporary-agency contract, a secondment or an internship. There are three kinds of employment contract:

* *Arbeidsovereenkomst* (contract of employment): the employee is employed by the municipality, with among other things salary, scale, increment, contract type (fixed or indefinite term) and collective labour agreement. An *Arbeidsovereenkomst* has *Looncomponenten* (pay components) per calendar year, such as salary, individual choice budget, allowances, social security charges and pension contributions. Until version 3.0.0 this object type was called *Dienstverband*.
* *Inhuurovereenkomst* (hiring agreement): an external worker works for the municipality without being employed by it. The hired worker is supplied through a *Leverancier* (supplier) and the hiring is laid down in a *Contract* from the [Procurement](inkoop.en.md) domain.
* *OverigeAanstelling* (other appointment): an employment contract that is neither a contract of employment nor a hiring agreement.

An *Aanstellingscontract* is in line with a *Functie* (function) and belongs to one or more organisational units. The actual *Inzet* (deployment) records for which *Functie* and in which organisational unit someone works in a given period, with the percentage or number of hours, and whether the deployment is for the own organisation or for third parties. In this way an employee with one contract of employment can be deployed in several departments.

A *Werknemer* can also fulfil a *Rol* (role) within an organisational unit, such as a managing or coordinating role, alongside or as part of the function. Per organisational unit an *Opleidingsbudget* (training budget) is budgeted per calendar year.

## Staffing and establishment

The next figure shows the establishment: the posts the municipality has determined, and how they are filled.

![Staffing and establishment][bezettingEnFormatie]

<em>Diagram (in Dutch): establishment posts, functions, norm profiles and the function structure.</em>

A *Formatieplaats* (establishment post) is a post determined in the establishment plan in an organisational unit, for a particular *Functie* and with a number of hours per week. A post is filled by assigning an *Aanstellingscontract* to it. A *Functie* is based on a *NormProfiel*: a generic function from a national job evaluation system. A *NormProfiel* is part of a *Functiehuis* (function structure), in which the functions of an organisation are described.

The organisational units appear in the HR model as *OrganisatorischeEenheidHR*: the organisational unit as recorded in the personnel administration, of a particular type, such as directorate, department or team. It is a specialisation of *OrganisatorischeEenheid* from the RGBZ.

## Recruitment

![Applications HR][sollicitaties]

<em>Diagram (in Dutch): vacancies, applications, applicants and interviews.</em>

The figure above describes the *Sollicitatie* (application), which is always for a *Vacature* (vacancy). A *Vacature* always belongs to one function; the vacancy text is a *Document*. *Sollicitanten* (applicants) make *Sollicitaties* and can have several interviews, in which one or more *Werknemers* take part.

## Documents and persons

![Documents HR][documentenHR]

<em>Diagram (in Dutch): the documents used in HR, recorded as RGBZ Document.</em>

The HR model records documents with *Document* from the RGBZ: the contract of employment, the employee's personnel file and the record of an appraisal.

![Persons and HR][personenHR]

<em>Diagram (in Dutch): Werknemer, Relatie, Sollicitant and Onderwijsinstituut and their link to the RSGB persons.</em>

The HR model does not use persons as defined in the RSGB directly, only derived object types. The figure above shows how the object types *Werknemer*, *Relatie*, *Sollicitant* and *Onderwijsinstituut* are defined. A *Relatie* is a natural person related to the employee, such as a partner or a child.

[gegevensmodelHR]: image/EAID_891372E6_27FB_442d_9CC4_08C2659E8C53.jpg "HR data model"
[aanstellingEnInzet]: image/EAID_DB4DEBDB_947E_4749_B351_9F5F65979804.jpg "Appointment and deployment"
[bezettingEnFormatie]: image/EAID_0B1C1CCE_E0D1_413d_A38B_7A9B03A21610.jpg "Staffing and establishment"
[sollicitaties]: image/EAID_542C38C9_B92F_48de_87F1_F90F64FB5913.jpg "Applications HR"
[documentenHR]: image/EAID_E8C1CCDA_FF3C_498a_8FC9_FD6E461092FA.jpg "Documents HR"
[personenHR]: image/EAID_6409BBCD_026C_40ea_BC54_EE3B816D8CAB.jpg "Persons and HR"
