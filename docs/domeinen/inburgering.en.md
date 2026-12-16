# Civic Integration

The *Civic Integration* sub-domain contains the data municipalities register under the Civic Integration Act 2021 (*Wet inburgering 2021*). The Act obliges municipalities to direct the integration process of newcomers. The information model supports this by recording data on learning route, participation, examination, exemptions, dispensations and progress, providing a coherent and reusable picture of integration trajectories within the municipality.

The sub-domain aligns with the legal framework of the Civic Integration Act and facilitates collaboration between municipalities, DUO, language schools and other involved organisations. The model connects to the *Person*, *Education*, *Health*, *Employment* and *Regulation* domains so that coherent service delivery is possible alongside, for example, employment trajectories, education or social guidance.

![Civic Integration model][inburgering]

<em>Diagram (in Dutch): the data model for Civic Integration, centred on "Inburgeringsplichtige" (person with a duty to integrate).</em>

## About the diagram

The diagram shows the information model of the *Civic Integration* sub-domain. Central is the object type **Inburgeringsplichtige** (person obliged to integrate), which groups all data on a person under the Civic Integration Act. All relevant components of the integration trajectory are linked to it.

The main object types are:

- **Inburgeringsplichtige**: who has the integration obligation, the status of that obligation and the responsible municipality.
- **Startinburgering**: data on the formal start of integration and relevant characteristics such as moment of arrival.
- **Inburgeringsaanbod**: what has been offered to the person — for example language lessons, guidance or participation.
- **PIP (Personal Integration and Participation Plan)**: the plan in which learning route, participation, terms and goals are recorded.
- **Leerroute**: the type of learning route the person follows (B1 route, Z route or education route), with characteristics such as language level and exam goals.
- **B1-route**: additional data specific to this route — results, exam attempts, lesson hours.
- **Z-route**: the route for people with low learnability and limited language skills.
- **Onderwijsroute**: the route aimed at progression to education.
- **KNM (Knowledge of Dutch Society)**: the component testing knowledge of Dutch society.
- **MAP (Module Labour Market and Participation)**: data on the mandatory module preparing newcomers for the Dutch labour market.
- **Participatiecomponent**: how social participation is realised as part of integration — for example volunteering.
- **Voortgangsmeting**: progress within the trajectory at fixed measurement moments.
- **Ontheffing**: whether and why a dispensation has been granted from (parts of) the integration obligation.
- **Vrijstelling**: whether someone is exempt based on previous diplomas or test results.
- **Diplomawaardering**: the valuation of foreign diplomas for determining route or exemption.
- **Voorbereiding op inburgering**: activities before the formal start, e.g. in an asylum-seekers centre (AZC).
- **Introductiemodule**: the introduction period in which the municipality gets to know the newcomer and their situation.
- **ICT-vaardigheid**: assessment of digital skills.
- **Taalvaardigheid**: assessment of language proficiency, the basis for route determination.

Enumerations are used to record standard values such as learning-route categories, exam results and language levels. This enables reliable and consistent registration and data exchange.

The diagram shows how the object types interrelate, so municipalities can record structured information across all phases of integration — from preparation to completion — and use it for monitoring, steering and accountability.

## Learning route

The next figure shows the *Leerroute* (learning route) in detail, with the *PIP* in which the learning route is agreed and the *B1-route*.

![Learning route][leerroute]

<em>Diagram (in Dutch): the learning route with the personal plan (PIP) and the B1 route.</em>

A *Leerroute* is the trajectory, set by the municipality, that a person obliged to integrate follows to meet the integration obligation, consisting of language lessons, participation activities and additional modules. For the learning route, the model records among other things the type of learning route, the level, the estimated intensity of the B1 route, the literacy indicator and the permission for the A2 exam, and whether the learnability test was not taken because of a sensory impairment.

A *Leerroute* is agreed in exactly one *PIP* (*Persoonlijk Plan Inburgering en Participatie*, Personal Integration and Participation Plan); a *PIP* contains at most one learning route. For the *PIP*, the model records the date of the initial PIP and that of the PIP, the name and email address of the contact person, and whether the person obliged to integrate may complete a course of study.

The *B1-route* is one of the three learning routes. In it, the person obliged to integrate prepares for the civic integration exam at language level B1. A *B1-route* is part of exactly one *Leerroute*; a learning route has at most one B1 route. For the *B1-route*, the model records the exam date, the result or the reason why there is no result, the number of free exam attempts still available, and the number of hours of participation and language lessons followed. In the model, the *Z-route*, the *MAP* and the *PVT* are also part of a *Leerroute*; these are not shown in this figure.

[inburgering]: image/EAID_96927C60_9F7B_4e67_806A_02EE0191983D.jpg "Civic Integration"
[leerroute]: image/EAID_1B629406_49FC_4622_9F65_EF0B8F33CCF8.jpg "Learning route"
