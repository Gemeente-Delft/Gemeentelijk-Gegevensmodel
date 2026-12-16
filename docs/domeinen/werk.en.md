# Employment

The **Employment** (Werk) sub-domain contains the data municipalities record when guiding residents towards work under the Participation Act (*Participatiewet*). It describes what someone brings to the labour market, such as education, work experience, language proficiency and work capacity, which preferences, limitations and obligations apply, and which placement activities and provisions the municipality deploys.

The model was included in version 2.4.0 on the basis of a proposal by the municipality of Utrecht, which builds on the Thomas model of the municipality of Rotterdam and Utrecht's CommUtr data model. It connects to *Generic Social Domain* (Sociaal Domein Generiek): a **Werkzoekende** (jobseeker) is a specialisation of the **Client** from that model. In content it is close to the *Income* and *Civic Integration* sub-domains.

![Employment data model][werk]

<em>Diagram (in Dutch): data model for Employment, centred on Werkzoekende (jobseeker).</em>

[werk]: image/EAID_F93A23D7_BF68_46e0_A6D4_96508ACED81E.jpg "Employment data model"

## About the diagram

Central is the object type **Werkzoekende**: the work profile of a person, with the period in which someone counts as a jobseeker. Most object types are attached directly to the jobseeker, some via an intermediate object type. They fall into four groups.

### Placement and reintegration

* **Bemiddelingsactiviteit** (placement activity): one concrete placement contact in which the municipality or implementing body puts a jobseeker in touch with an employer or workplace, for example by referral to a vacancy. Records the kind of contact, the status, the result and any placement. This corresponds to *BemiddelingsActiviteit* in the Thomas model.
* **Reintegratievoorziening** (reintegration provision): a provision or service that increases the chances of work, with grant, duration and type.
* **DoelReintegratievoorziening** (reintegration goal): the intended effect of the provisions deployed, such as guidance to work or social participation.
* **Loonkostensubsidie** (wage-cost subsidy): a contribution to an employer for reduced wage value, linked to a reintegration provision.
* **Bemiddelingsberoep** (placement occupation): the occupation someone is being placed in.
* **BeschikbaarVoorBemiddeling** (available for placement): whether someone can be placed directly, and until when.

A participation or reintegration trajectory as a whole and the *tegenprestatie* (service in return) have no object type of their own in this model.

### Availability, preferences and obligations

* **BeschikbaarVoorArbeid** (available for work): from when, on which days and how many hours per week someone is available, with any notice period.
* **Flexibiliteit** (flexibility): the willingness to work outside the desired occupation, below level, in heavy work or at irregular hours.
* **Mobiliteit** (mobility): maximum travel time, means of transport and the willingness to move house.
* **Voorkeur** (preference): wishes regarding sector, kind of job, kind of work and work location.
* **Ontheffing** (exemption): a formal exemption from obligations regarding labour participation, with application, decision and any review.
* **VrijstellingArbeidsplicht** (exemption from the obligation to work): whether and why someone is temporarily or structurally exempted from the obligation to work.
* **Doelgroepenregister** (target-group register): inclusion in the national target-group register, the UWV advice and the jobs agreement.

### Work and work experience

* **Arbeidsverhouding** (employment relationship), with one or more **Arbeidsperiodes** (employment periods): current and previous jobs, with function and hours.
* **Werkervaring** (work experience): experience in an occupation and the number of years.
* **Werkzaamheden anders dan in arbeidsverhouding** (work outside an employment relationship): work without an employment contract, such as volunteering or work as a self-employed person or freelancer. **Werkzaamheden als mantelzorger** (work as an informal carer) is a specialisation of it.

### Qualifications and capacity

* **Opleidingsniveau** (education level) and **Opleiding** (education): the education level and the courses followed. The **Opleidingsnaam** (name of education) is coded (**OpleidingsnaamGecodeerd**, with synonyms) or free text (**OpleidingsnaamOngecodeerd**).
* **Taalbeheersing** and **TaalbeheersingNederlands** (language proficiency): proficiency per language, and in Dutch in particular.
* **Rijbewijs /Certificaat** (driving licence / certificate): driving licences and certificates.
* **Arbeidsmarktkwalificaties** (labour-market qualifications): the client typing, the level of work and thinking and the language proficiency as assessed for placement.
* **Vaardigheidsvaststelling** (skill assessment): the most recently established level of a skill.
* **Arbeidsvermogen** (work capacity): an estimate of what work someone can do, for example below the statutory minimum wage or independently above it.
* **ZelfredzaamheidScore** (self-reliance score): self-reliance per life domain according to the Self-Sufficiency Matrix.

Enumerations fix the permitted values, such as occupational categories according to SETU, education levels, language proficiency, kinds of exemption and the channel of a contact moment. This keeps registration and data exchange between systems unambiguous.

## Jobseeker and client

The next figure shows how the **Werkzoekende** connects to *Generic Social Domain*. A **Werkzoekende** is a specialisation of the **Client**, and so inherits the data of the client and of the registered person. For the jobseeker itself only the start and end date are recorded. A **Client** can fall within one or more **Doelgroepen** (target groups): groups of persons with shared characteristics, such as distance to the labour market, who qualify for certain provisions or guidance. A **Clientbegeleider** (client supporter), an employee, supports the client.

![Client and Jobseeker][clientEnWerkzoekende]

<em>Diagram (in Dutch): Werkzoekende as a specialisation of Client, with Doelgroep and Clientbegeleider.</em>

[clientEnWerkzoekende]: image/EAID_793F0822_F942_4948_A3EA_24C60FCAB576.jpg "Client and Jobseeker"
