# Early Warning

At the core of the Early Warning (Vroegsignalering) information model are *Vroegsignaal* (early signal) and *Vroegsignaalzaak* (early-signal case). Early signals are submitted by signal partners, such as energy suppliers, landlords, health insurers and water companies. Early signals concern a particular *Client*, for whom at least the address details are available. At a certain interval all early signals are then picked up on behalf of a municipality in a *Vroegsignaalzaak*. Within a *Vroegsignaalzaak* a number of contact attempts are made to reach the *Client*.

Early signals have a status that always starts with "Nog niet opgepakt" (not yet picked up) and ends with one of the other statuses from *EnumSignaalstatus*. The same goes for early-signal cases: they also always start with "Nog niet opgepakt" and end with another status.

![Main structure of Early Warning][vroegsignaleringHoofdindeling]

<em>Diagram (in Dutch): main structure of Early Warning — Vroegsignaal, Vroegsignaalzaak, Client and Signaalpartner.</em>

The next figure shows the information model for early warning in more detail, with the attributes and the enumerations.

![Early Warning in detail][vroegsignaleringDetails]

<em>Diagram (in Dutch): detailed Early Warning information model.</em>

A *Vroegsignaal* is sent by a *Signaalpartner* (signal partner) of a particular type from *EnumSignaalpartner*, such as energy, rent, care or water. A *Contactpoging* (contact attempt) records on which date, in which part of the day and in which way contact was sought, for example by letter, telephone or home visit, and whether the *Client* was reached. The result of a *Vroegsignaalzaak* comes from *EnumEindresultaat*.

The next figure shows how the model connects to the Core. A *Client* is an *IngeschrevenPersoon* (registered person) from the RSGB, with a *Nummeraanduiding* (address designation) as address. A *Signaalpartner* is a *Rechtspersoon* (legal entity). A *Vroegsignaalzaak* is a *Zaak* (case) from the RGBZ, and is picked up on behalf of a *Gemeente* (municipality) and by an organisation, a *NietNatuurlijkPersoon* (non-natural person), such as a debt-counselling organisation.

![Early Warning and the Core][vroegsignaleringView]

<em>Diagram (in Dutch): Model Vroegsignalering and its relations to the Core (RSGB, RGBZ, BAG).</em>

[vroegsignaleringHoofdindeling]: image/EAID_AFFABC16_BCDB_44c6_8E2F_C3D8C49884A5.jpg "Main structure of Early Warning"
[vroegsignaleringDetails]: image/EAID_6D5829BF_AF12_4464_9EAD_E336DEFDF442.jpg "Early Warning in detail"
[vroegsignaleringView]: image/EAID_07334A5A_E2F0_41ce_8510_B41BAF6876BD.jpg "Early Warning and the Core"
