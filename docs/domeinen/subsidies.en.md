# Subsidies

The subsidies data model centres on *Subsidy*, representing an incoming or outgoing subsidy. A *Subsidy* always has a *Subsidy Application* and may have a *Subsidy Decision* attached. Depending on whether it is incoming or outgoing, a municipal *Staff Member* is applicant or handler (via the relationships). Likewise, depending on direction, an (external) *Legal Entity* is applicant or grantor. As applicant, the party may be a natural person or a non-natural person. A grantor may be any subsidy-granting party.

Based on a *Subsidy*, multiple advances may be received or paid, and multiple tasks may sit with a municipal *Staff Member*. Multiple reporting moments may also be linked to a subsidy.

A *Subsidy Programme* covers one or more subsidies; an *Organisational Unit* (department) is responsible for the programme. Subsidies fall within a particular *Sector* and are linked to a *Cost Centre*.

*Subsidiecomponent* (subsidy component) lets us split a subsidy across multiple cost centres.

![Subsidies data definitions][subsidies]

<em>Diagram (in Dutch): data definitions for Subsidies — applications, decisions, programmes and components.</em>

The next figure shows how a subsidy connects to the cost centres and bookings from [Finance](financien.en.md).

![Subsidy and Cost Centre][subsidieEnKostenplaats]

<em>Diagram (in Dutch): Subsidiecomponent with Betaalmoment; Subsidie and Subsidiecomponent linked to Kostenplaats, to which Mutatie from the Finance model relates.</em>

A *Subsidiecomponent* is a part of a subsidy with its own *Kostenplaats* (cost centre), for which the granted and the reserved amount are recorded. One or more payment moments are planned per *Subsidiecomponent*. A *Betaalmoment* (payment moment) is the moment at which a certain part of the subsidy must be paid, with the date, the amount and whether it is an advance. A *Subsidie* itself may also be linked to a *Kostenplaats*.

The payments made in the context of a subsidy appear as *Mutatie* (mutation) on the cost centres. A *Mutatie* from the Finance model is the booking of an amount from one main account to another on a date, attributed to one *Kostenplaats*.

[subsidies]: image/EAID_F408BDED_51D4_4204_9B95_F0C6C2474DC3.jpg "Subsidies data definitions"
[subsidieEnKostenplaats]: image/EAID_ACD61AD1_1B3D_46aa_96E7_F438387BE495.jpg "Subsidy and Cost Centre"
