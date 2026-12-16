# Generic Social Domain Definitions

Within the Social Domain there is a single object type *Client* to which all services are linked. This way the social domain is decoupled from other domains and person-bound information can be made accessible separately.

The next figure shows how the generic object types of the social domain derive from the Core. A *Client* is an *IngeschrevenPersoon* (registered person) from the RSGB, and therefore a *NatuurlijkPersoon* (natural person) and a *Rechtspersoon* (legal entity). A *Relatie* (relation) of a client is a *NatuurlijkPersoon*. A *Leverancier* (supplier) is a *Rechtspersoon*, and a *Clientbegeleider* (client supporter) is a *Medewerker* (employee) from the RGBZ who supports a client and is part of a *Team*. The *Inburgeraar* (civic-integration participant) from [Civic Integration](inburgering.en.md) is also included in this figure.

![Relations Social Domain to Core][sockern]

<em>Diagram (in Dutch): how Client, Relatie, Leverancier and Clientbegeleider derive from the RSGB and RGBZ.</em>

## Household

A *Household* contains at least one *Natural Person*, and a *Natural Person* has at most one household. A *Household* always has exactly one address. The household is linked to *Natural Person* so that non-registered persons can also be part of a household. *Marriage* and *Registered Partnership* are linked to *Natural Person*, and the group-attribute kinds *Solemnisation* and *Dissolution* are linked to *Marriage*.

![Data model — Client, Household and Marriage][huishouden]

<em>Diagram (in Dutch): data model for Client, Household and Marriage.</em>

## Social Relations and Social Groups

*Social Relation* and *Social Group* are introduced and linked to *Natural Person*. We also introduce the role someone has in a *Social Relation* with someone else:
- The neighbour
- Group of youths hanging out at the shopping centre
- Member of a football club
- Member of a motor gang
- The scope of the people this case or plan concerns

![Social relations data model][socialerelaties]

<em>Diagram (in Dutch): data model for Social Relations and Social Groups.</em>

## Authority relationship

The authority relationship defines authority over a person. It is important to distinguish between authority over a minor and over an adult. The relationship may be based on a court order.

![Authority relationship data model][gezagsverhouding]

<em>Diagram (in Dutch): data model for authority relationships.</em>

### Authority over minors

In the Netherlands, several forms of authority over a child are possible, determining who is responsible for the child's care and upbringing, who may legally represent the child and decide on important matters such as education and medical treatment. The main forms are:

1. **Parental authority** — the most common, exercised by one or both parents. May be exercised jointly or by one parent depending on the situation (e.g. after divorce).
2. **Guardianship** — when neither parent can or may exercise authority (e.g. due to death or dismissal from parental authority), a guardian can be appointed.
3. **Joint authority by a parent and a non-parent** — in addition to the parents, a non-parent can exercise joint authority. This must be assigned by the court — for example in the case of a stepparent or other person closely involved in the upbringing.
4. **Shared authority by two non-parents** — exceptionally, authority may be assigned to two persons who are not the biological parents. This also requires a court decision.

Each form of authority is intended to protect and safeguard the child's welfare and interests and is recorded in the authority register kept by the court.
In the Netherlands, at most two persons can have authority over a child. This can be a combination of parents (biological or adoptive) or of a parent and non-parent (e.g. a stepparent) who jointly exercise authority, or exceptionally two non-parents. The law is designed to ensure no more than two persons hold authority over a child simultaneously, keeping decision-making and responsibility clear.
In the Netherlands, authority over a child may also be assigned to an institution, not only to natural persons. This takes the form of guardianship. When neither parent can exercise authority and no suitable individual guardian can be found, an institution can be appointed guardian by the court. Such institutions are often specialised in the care of minors — for example a youth-care institution or another government-designated organisation.

### Authority over adults

For adults in the Netherlands, we do not speak of authority but of *mentorship*, *administration* (bewindvoering) or *curatorship*. These measures protect adults who cannot (fully or partially) take care of themselves or their finances. They can be instituted for persons whose mental state, or wastefulness or problematic debts, limit their capacity to look after their interests.

1. **Mentorship** — for people unable to make decisions themselves about personal matters such as care, nursing, treatment or supervision. A mentor makes these decisions on their behalf.
2. **Administration** (*bewindvoering*) — focuses on financial matters and is instituted for people unable to manage their finances. An administrator manages the person's assets.
3. **Curatorship** — a combination of mentorship and administration, the most far-reaching measure. A person under curatorship is legally declared incompetent to decide on personal and financial matters. The curator decides on both.

These measures must be instituted by the court, and a natural person or a professional institution (e.g. a foundation) may take on the role of mentor, administrator or curator. The aim is to protect and promote the adult's interests.

## Income and Assets

From GBI (*Generieke Basisprocessen Inkomen*, Generic Basic Processes for Income), the sub-models *Inkomsten* (income) and *Vermogen* (assets) are linked to the object type *Client* as generic profiles. These sub-models contain object types that are applicable more widely than the income domain alone, and are therefore included in the generic Social Domain.

The next figure shows how income and assets are linked to the *Client* through the *Profiel* (profile).

![Profile][socprofiel]

<em>Diagram (in Dutch): the profile of a client, with income relationships, asset components and bank accounts.</em>

A *Client* has one or more profiles, and a *Profiel* belongs to exactly one *Client*. A *Profiel* has a type and a start and end date, and contains the client's income relationships and asset components. A *Vermogenscomponent* (asset component) belongs to one or two profiles. A *Client* can also own bank accounts; a *Bankrekening* (bank account) belongs to one or two clients.

An *Inkomstenverhouding* (income relationship), for example an employment relationship, records per type of income which party provides the income, the period in which the relationship existed and the frequency of payment. Because the income relationship is part of the client's profile, the recipient of the income is not recorded separately: that is the client. An *Inkomstenverhouding* contains primary income components, which are worked out in the *Inkomsten* sub-model.

### Income

The *Inkomsten* sub-model covers object types for a client's various sources of income, such as alimony, paid work, benefits and other income, including the calculation of financial capacity. The next figure shows this sub-model.

![Income][socinkomsten]

<em>Diagram (in Dutch): the income sub-model, with primary and secondary income components, cost components, maintenance obligation, financial capacity and income disregard.</em>

At the top is the *Inkomstencomponent* (income component): part of a person's total income. It records, among other things, the type of income, the amount, the period over which the amount was received and the booking date. The booking date is needed to distinguish between *loon-in* (wages allocated to the period in which they were paid) and *loon-over* (wages allocated to a past wage period). There are two kinds of income components:

* *Primair inkomstencomponent* (primary income component), with the specialisations *Alimentatie*, *Ander inkomen*, *Betaald werk*, *Eigen bedrijf*, *Hobby*, *Pensioen*, *Stage*, *Studiefinanciering* and *Uitkering* (alimony, other income, paid work, own business, hobby, pension, internship, student finance and benefit).
* *Secundair inkomstencomponent* (secondary income component), with the specialisations *Dertiende maand - eindejaarsuitkering*, *Heffingskorting*, *Vakantiegeld*, *Vergoeding* and *Inkomstenvermindering* (thirteenth month or year-end bonus, tax credit, holiday pay, allowance and income reduction). A *Vergoeding* is a *Maaltijdvergoeding*, *Onkostenvergoeding*, *Reiskostenvergoeding* or *Vergoeding in natura* (meal, expense, travel or in-kind allowance). An *Inkomstenvermindering* is a *Loonbeslag* (wage garnishment), a *Verlaging door boete* (reduction by fine) or a *Verlaging door maatregel* (reduction by sanction).

Secondary income components are linked to the primary income component they belong to. *Betaald werk* can have a meal, expense and travel allowance, a thirteenth month or year-end bonus, tax credit, holiday pay and wage garnishment. *Stage* can have a meal, expense and travel allowance and an in-kind allowance. *Uitkering* can have holiday pay, wage garnishment and a reduction by fine or by sanction, and *Pensioen* can have holiday pay and wage garnishment.

At the top right of the figure are object types that are not income components:

* *Kostencomponent* (cost component): necessary living costs that lead to a lower (calculated) income. Specialisations are *Beslag op inkomen* (garnishment of income), *Eigen bijdrage* (own contribution, for example for the CAK or childcare), *Reiskosten naar het werk* (travel costs to work) and *Te betalen alimentatie* (alimony payable).
* *Onderhoudsplicht* (maintenance obligation): someone's legal obligation to maintain another person, such as between spouses or registered partners, or of parents for their children. The *Onderhoudsverhouding* (maintenance relationship) records who has the maintenance obligation; the client is the person entitled to maintenance. Maintenance obligation and maintenance relationship are recorded when the person liable for maintenance fulfils the obligation (after recovery) to the municipality. If the person liable pays the person entitled directly, this is *Alimentatie*, a primary income component.
* *Draagkracht* (financial capacity): the part of income or assets that someone can contribute themselves. Financial capacity is determined for a year and has a *Draagkrachtregime* (financial-capacity regime), with the initial and remaining capacity at a reference date.
* *Vrijlating inkomsten* (income disregard): the part of income from work that is not set off against the benefit, with the type of disregard, the period and the amount disregarded.

### Assets

The *Vermogen* sub-model covers object types for a client's assets, such as bank accounts, real estate, motor vehicles and mortgages, supplemented by valuations. The next figure shows this sub-model.

![Assets][socvermogen]

<em>Diagram (in Dutch): the assets sub-model, with asset components and their valuation.</em>

A *Vermogenscomponent* (asset component) is a part of the total assets of a person or household that is shown separately, such as savings, investments, net owner-occupied home or pension assets. Specialisations are *Bankrekening*, *Hypotheek*, *Motorvoertuig* and *Onroerend goed* (bank account, mortgage, motor vehicle and real estate). A *Hypotheek* is a loan secured on real estate, and rests on *Onroerend goed*. The value of an asset component is recorded with a *Waardepeiling* (valuation): a determination or estimate of the value, with the value itself, the reference date, the source and, where available, evidence.

[sockern]: image/EAID_D7287848_8118_4aab_8823_D555A599063C.jpg "Generic entity — relations to Core"
[huishouden]: image/EAID_CABB9F3F_A6ED_479a_A175_6F61BE2BE8F8.jpg "Household data model"
[gezagsverhouding]: image/EAID_227EBDFE_6FD0_4a47_85A4_FAC4AEFE003E.jpg "Authority relationship data model"
[socialerelaties]: image/EAID_69607C8F_8048_4516_BE75_80C681DFEAC0.jpg "Social relations data model"
[socprofiel]: image/EAID_60B49988_60E9_4fa6_A70B_990FA6C64BC2.jpg "Profile"
[socinkomsten]: image/EAID_7683FAC9_3F9C_4e21_8D02_5B9FDEBC7D1F.jpg "Income"
[socvermogen]: image/EAID_8B78D87D_33A0_48bc_B883_C6C956FB5C6D.jpg "Assets"
