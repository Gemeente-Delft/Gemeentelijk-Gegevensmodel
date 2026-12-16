# Collaboration Environment

The Collaboration Environment (Samenwerkomgeving) policy domain describes the digital environments in which municipal employees, sometimes together with external parties, work together in teams: Microsoft Teams and SharePoint, and possibly other environments such as Nextcloud in the future. The model was submitted by the municipality of 's-Hertogenbosch, went through public consultation in May and June 2026 and was adopted by the expert group on 12 August 2026.

![Collaboration Environment data model][gegevensmodelSamenwerkomgeving]

<em>Diagram (in Dutch): teams, team memberships, channels, libraries, lists and the team mailbox.</em>

Central is the *Team*: a group of persons who work together in one or more *Collaboration environments* (Samenwerkomgeving). Who is in the team, and with which rights, is recorded in the *Team membership* (Teamlidmaatschap): the link between a *Team member* (Teamlid) and a *Team* with a *Team role* (Teamrol: owner, member or guest). A *Team member* can be a *Medewerker* (employee) from the Core, but also an external person; the e-mail address identifies both in the same way. When a private channel is created in a team, a new *Collaboration environment* with its own members is created.

A *Collaboration environment* consists of one or more *Channels* (Kanaal), each dedicated to a topic or subgroup, in which team members exchange *Chat messages* (Chatbericht). In addition, a *Collaboration environment* contains *Libraries* (Bibliotheek) with *Files* (Bestand) and *Lists* (Lijst). A *List* has one or more *Content types* (Inhoudstype), each with *Columns* (Kolom); the values per characteristic are *List items* (Lijstitem).

A *Team* has a shared *Mailbox* in which the *E-mail messages* (Emailbericht), the *Agenda items* of the team calendar and the *Team tasks* (Teamtaak) of the task list are recorded. A *Team task* can be assigned to a *Team member*.

Technical keys from the source application are not included: the URL of a collaboration environment, the e-mail address of a team member or mailbox and the name of a team are the functional keys. All attributes use the data types from [MIM](../cookbook/modelelementen.md#ondersteunde-primitieve-datatypes).

[gegevensmodelSamenwerkomgeving]: image/EAID_8FAD3A01_3E43_4848_8621_B47FE3B5EA4F.jpg "Collaboration Environment data model"
