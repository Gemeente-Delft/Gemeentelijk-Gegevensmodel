# Archives

Below, the various entities involved in the archive are elaborated.

![Archive data definitions][archiefGegevensdefinities]

<em>Diagram (in Dutch): the entities and relationships of the Archives data model, centred around "Archiefstuk" (Archive Item).</em>

The central entity within Atlantis and TMS is *Archive Item*. Archive items refer to documents and other things physically stored in the archive. Archive items can be found at a *Location*, which always consists of a *Depot*, a *Stack* within that depot, and within it directly on a *Shelf* or in a *Cabinet* and within that on a *Shelf*. Each has its own number, so the archive item can be traced.

An *Archive Item* is derived from a *Document* in the RGBZ, so it inherits all attributes of *Document*. This ensures consistency between documents in municipal processes and documents to be archived. Additionally, an *Archive Item* has a *Publisher*, and an *Archive* has a *Rights holder*; both are derived from person types in the RSGB (see the next figure).

The RGBZ entity *Document* has attributes from Dublin Core, needed to archive documents correctly.

Archive items are part of an *Archief* (archive) and originate from a particular *Period*.

![Archive and visitors][archiefEnBezoekers]

<em>Diagram (in Dutch): visitors can submit requests and pay visits to the archive.</em>

The previous figure shows that visitors can submit requests and pay visits.

![Archive — persons and documents][archiefPersonenEnDocumenten]

<em>Diagram (in Dutch): publishers and rights holders are derived from the RSGB type "Rechtspersoon" (Legal Entity); visitors are always natural persons.</em>

The figure shows that publishers and rights holders derive from the Core RSGB type *Legal Entity* — they may be natural or non-natural persons. Visitors are always natural persons and are therefore derived from the Core RSGB type *Natural Person*. An *Author* is derived from *Historisch Persoon* (historical person) in [Generic Heritage Object Types](erfgoedgeneriek.en.md).

An *Identification key* has been added to the RGBZ type *Document* so that several kinds of identifiers (URI, URI, DOI, ISBN) are supported.

In future, archiving will be done based on the Core RGBZ entity *Case*, via `case.archiefnominatie`.

The next figure shows how archive items are classified.

![Archive classification model][archiefIndeling]

<em>Diagram (in Dutch): Archief, Archiefcategorie, Indeling, Periode, Ordeningsschema, Nadere Toegang and Index around Archiefstuk.</em>

An *Archiefstuk* (archive item) is part of exactly one *Archief*: the repository of important data recorded in document form, and also the collection of documents produced for a particular purpose. For an *Archief*, among other things the name, the archive number and the access restriction are recorded. An *Archief* falls within zero or more archive categories (*Archiefcategorie*): the typology of an archive according to the national classification. An *Archief* can have a *Rechthebbende* (rights holder).

Within an *Archief*, archive items are grouped in an *Indeling* (classification). A classification is one of three kinds: records creator, chapter or series. An *Indeling* belongs to exactly one *Archief* and can itself fall within another classification. An *Archiefstuk* falls within at most one *Indeling*.

Both an *Archief* and an *Archiefstuk* originate from one or more periods (*Periode*). An *Archiefstuk* can also have ordering schemes (*Ordeningsschema*), to make archives and collections easier to find and use, and a *Nadere Toegang* (further access), which is described by one or more indexes (*Index*), each with an index name and an index value.

[archiefGegevensdefinities]: image/EAID_59241C4B_FD65_484b_88E5_83189334A510.jpg "Archive data definitions"
[archiefEnBezoekers]: image/EAID_8D468696_4B9D_40b4_92F0_3BED39502098.jpg "Archive and visitors"
[archiefPersonenEnDocumenten]: image/EAID_EF872947_BE6B_4af5_8221_2A6AA2A0D4B7.jpg "Archive — persons and documents"
[archiefIndeling]: image/EAID_691E6481_68AC_4754_88F0_60D2877D1549.jpg "Archive classification model"
