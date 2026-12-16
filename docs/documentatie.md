# Deployment

Deze handleiding beschrijft hoe je op basis van het EA-bestand (`.qea`) een nieuwe versie van het GGM (Gemeentelijk Gegevensmodel) publiceert. Dit proces genereert automatisch:

- een nieuwe Excel-specificatie,
- een set vertaalde `.qea`-bestanden (voor Enterprise Architect),
- de Linked Data in `<versie>/linked data`: het hele model als ontologie, de SHACL-shapes en per diagram een deelmodel,
- een volledige set Markdown-documentatie,
- een overzicht van de wijzigingen ten opzichte van de vorige versie (`GGM_Changes.md`),
- en een gepubliceerde versie van de documentatie op GitHub Pages.

> Dit proces wordt geautomatiseerd met behulp van [Taskfile](https://taskfile.dev/), `crunch_uml`, `mkdocs`, `mike` en andere tools.

Hiernaast zijn er utils die gebruikt kunnen worden om geautomatiseerd aanpassingen in de GGM-repository te maken. De belangrijkste util werkt doordat wijzigingen in een Excel direct naar de repository worden geschreven. 

---

## Wat doet deze deployment?

Zodra het model in Enterprise Architect klaar is, wil je daaruit automatisch alle benodigde output genereren voor publicatie en gebruik:

1. **Validatie**: Zijn alle tools en instellingen correct?
2. **Import**: Het EA-bestand (`.qea`) wordt rechtstreeks ingelezen in een lokale Crunch UML-database. De XMI is alleen nog een download voor andere tools.
3. **Documentatie**: Markdown-bestanden worden gegenereerd uit het model.
4. **Excel**: Een Excel-specificatie wordt automatisch aangemaakt.
5. **Vertalingen**: Het i18n-bestand wordt bijgewerkt via de vertaalpijplijn van `crunch_uml` (zie [Vertalingen](#vertalingen)) en vervolgens wordt per taal een `.qea` gemaakt. Het i18n-bestand werk je bij met `util:generate-i18n`; `full-deploy` maakt de vertaalde `.qea`'s uit het bestaande i18n-bestand.
6. **Linked Data**: `generate:lod` zet in `<versie>/linked data` het hele model als ontologie (`Gemeentelijk Gegevensmodel Linked Data.ttl`), de SHACL-shapes (`Gemeentelijk Gegevensmodel Linked Data-shapes.ttl`) en per diagram een deelmodel (bijvoorbeeld `kern/bag/onderzoek.ttl`). Met `publish:lod` gaan de deelmodellen als named graphs naar [lod.gemeentelijkgegevensmodel.nl](https://lod.gemeentelijkgegevensmodel.nl).
7. **Wijzigingen**: `generate:diff` schrijft alle wijzigingen ten opzichte van de vorige versie (`PREVIOUS_VERSION`) naar `GGM_Changes.md`.
8. **Publicatie**: De documentatie wordt gepubliceerd via GitHub Pages met versiebeheer via `mike`.

---

## Randvoorwaarden

Om de deployment automatisch te kunnen uitvoeren moet je [Taskfile](https://taskfile.dev/) geïnstalleerd hebben en ook mkdocs met een aantal extensies. Mkdocs met de benodigde extensies kun je met het volgende commando installeren:

```bash
pip install mkdocs mkdocs-material mike \
    pymdown-extensions \
    markdown-include \
    mkdocs-glightbox \
    mkdocs-static-i18n
```

`crunch_uml` hoef je niet zelf te installeren: de taken maken een eigen omgeving (`tools/.venv-crunch`) met de versie die in de TaskFile vastligt (`CRUNCH_UML_VERSION`).

### Vertalingen

De vertalingen lopen via de vertaalpijplijn van `crunch_uml`, ingesteld met de `CRUNCH_UML_*`-variabelen in `.env`:

- `CRUNCH_UML_TRANSLATE_BACKEND=pipeline` (de standaard in `.env.example`): termbanken en lokale taalmodellen via [Ollama](https://ollama.com/), zonder dat tekst naar publieke diensten gaat. Ollama moet draaien op `CRUNCH_UML_OLLAMA_URL`; de modellen staan in `CRUNCH_UML_LLM_WORKHORSES` en `CRUNCH_UML_LLM_HEAVY`.
- `CRUNCH_UML_TRANSLATE_BACKEND=translators`: publieke vertaaldiensten, in de volgorde van `CRUNCH_UML_TRANSLATE_CHAIN`, bijvoorbeeld `bing,alibaba,google`. Met `CRUNCH_UML_TRANSLATE_ON_FAIL=skip` blijft een tekst die bij geen enkele dienst lukt onvertaald. Zo zijn de vertalingen van v3.0.0 gemaakt.

`task util:generate-i18n` controleert vooraf of Ollama bereikbaar is. Codes en getallen zonder letters, zoals de codes van enumeratiewaarden, worden niet vertaald.

### Benodigde bestanden onder de versie-directory

| Bestand               | Verplicht? | Beschrijving                                                     |
|------------------------|------------|------------------------------------------------------------------|
| `Gemeentelijk Gegevensmodel.qea` (`GGM_FILE`) | ✅ | Het model, rechtstreeks uit Enterprise Architect. Alle uitvoer komt hieruit. |
| `translations/ggm.i18n.json` (`i18N_FILE`) | ✅ voor vertalingen | Een i18n-bestand met vertalingen per taal |
| `Gemeentelijk Gegevensmodel XMI2.1.xml` (`XMI_FILE`) | – | Download voor andere tools, zoals Bizzdesign; de deployment gebruikt hem niet |

Voor `generate:diff` moet ook het model van de vorige versie er zijn, in de directory van `PREVIOUS_VERSION`. In het geval van het voorbeeld `.env`-bestand moet er dus een directory zijn genaamd `v3.0.0` met bovengenoemde bestanden erin, en een directory `v2.5.1` met het vorige model.

## Stap 1 – Stel de `.env` goed in

Voor elke nieuwe versie pas je het bestaande `.env`-bestand aan, zodat duidelijk is voor welke nieuwe versie het deployment is. Dit bestand bepaalt ook welke bestanden en directories gebruikt worden. Het is belangrijk dat `VERSION` exact overeenkomt met de directory van de versie die je gaat deployen. Alle variabelen staan in `.env.example`.

### 📄 Voorbeeld `.env`-bestand:

```env
VERSION=v3.0.0
PREVIOUS_VERSION=v2.5.1
XMI_FILE="Gemeentelijk Gegevensmodel XMI2.1.xml"
GGM_FILE="Gemeentelijk Gegevensmodel.qea"
EXCEL_FILE="Gemeentelijk Gegevensmodel.xlsx"
LOD_FILE="Gemeentelijk Gegevensmodel Linked Data.ttl"
CHANGES_MD_FILE="GGM_Changes.md"
TRANSLATIONS_DIR="translations"
i18N_FILE="ggm.i18n.json"
LANGUAGES=en,fr,de,nb,pl,sv
CRUNCH_UML_TRANSLATE_BACKEND=pipeline
...
```

## Stap 2 – deployment maken

Gebruik onderstaand overzicht om losse taken uit te voeren en zo delen van de deployment te maken, of alles in één keer te deployen met `full-deploy`.

### 📋 Overzicht beschikbare taken

| Taaknaam                | Wat het doet                                                               |
|-------------------------|----------------------------------------------------------------------------|
| `prepare:check-tools`   | Controleert of benodigde tools zijn geïnstalleerd (`mkdocs`, `mike`, Python, etc.) |
| `prepare:check-vars`    | Controleert of `VERSION` juist is ingesteld en of de directory van de versie bestaat |
| `prepare:venv-crunch`   | Maakt een eigen omgeving met de vastgezette versie van `crunch_uml`        |
| `import:model`          | Leest het EA-bestand (`.qea`) in en maakt een lokale database              |
| `import:previous`       | Leest het model van de vorige versie in, voor `generate:diff`              |
| `generate:docs`         | Genereert de definitiepagina's vanuit het model en maakt `index.md`, `installatie.md` en `generatie.md` uit hun `.template` |
| `generate:excel`        | Maakt een Excel-specificatie                                               |
| `util:generate-i18n`    | Werkt het i18n-bestand bij voor de talen in `LANGUAGES` (zie [Vertalingen](#vertalingen)). Standaard worden alleen ontbrekende vertalingen aangevuld; met `task util:generate-i18n UPDATE_I18N=False` wordt alles opnieuw vertaald. |
| `generate:translations` | Maakt per taal in het i18n-bestand een vertaalde `.qea`-versie             |
| `generate:lod`          | Maakt de Linked Data in `<versie>/linked data`: het hele model als ontologie, de SHACL-shapes en per diagram een deelmodel. |
| `generate:diff`         | Schrijft de wijzigingen ten opzichte van `PREVIOUS_VERSION` naar `GGM_Changes.md` |
| `generate:gemma`        | Maakt de GEMMA-export (objecten, relaties en subdomeinen) in `<versie>/gemma`. Draait eerst `import:gemma`. |
| `import:gemma`          | Leest de door GEMMA gepubliceerde gegevens in als tags in de `.qea`. Wijzigt het model; maakt eerst een back-up. |
| `publish:local`         | Bouwt de documentatie en zet de versie op de lokale `gh-pages`-branch (`mike deploy`); de alias `latest` verschuift niet |
| `publish:release`       | Maakt de versie de standaardversie van de documentatie: alias `latest` en de startpagina verschuiven (lokaal) |
| `publish:github`        | Draait `publish:release` en pusht de `gh-pages`-branch naar GitHub (na bevestiging) |
| `publish:test`          | Publiceert de documentatie op de testlocatie                               |
| `publish:lod`           | Zet de deelmodellen als named graphs op de LOD-server (via SSH, na bevestiging). Zit niet in `full-deploy`. Werking: `tools/README-lod.md`. |
| `publish:lod-list`      | Toont welke named graphs nu live op de LOD-server staan                    |
| `verify:seo`            | Controleert de sitemap, de canonicals en `noindex` op oudere versies       |
| `cleanup:ghpages`       | Ruimt inhoud van vóór `mike` op uit een `gh-pages`-werkmap                 |
| `full-deploy`           | Maakt de Excel, de vertaalde `.qea`'s (uit het bestaande i18n-bestand), de documentatie (`publish:local`), de Linked Data en `GGM_Changes.md` in één keer. Het i18n-bestand werk je vooraf bij met `util:generate-i18n`. Publicatie op GitHub Pages (`publish:github`) en op de LOD-server (`publish:lod`) zit hier niet in. |

### Taken uitvoeren

Bekijk alle taken:

```bash
task --list
```

Start één enkele taak (taken die randvoorwaardelijk zijn worden eerst uitgevoerd):

```bash
task generate:excel
```

Voer alle taken uit:

```bash
task full-deploy
```

## Stap 3 – lokaal testen

Voordat je publiceert, kun je de gegenereerde documentatie lokaal testen. Gebruik deze opdracht om de documentatie te bouwen en te bekijken, met de versiekeuze:

```bash
task publish:local
mike serve
```

Je kunt de documentatie dan bekijken op http://localhost:8000. Snel kijken zonder versiekeuze kan ook met `mkdocs serve`.

## Stap 4 – publiceren

Als alles goed werkt kun je de documentatie publiceren op GitHub Pages. Deze stap werkt alleen als je toegang hebt tot de GitHub repository van het GGM:

```bash
task publish:github
```

Let op: dit maakt de versie de standaardversie (`latest`) en publiceert direct naar de gh-pages branch van de GitHub-repository. Je wordt gevraagd om bevestiging voordat de site echt live gaat.

## Utils

De utils maken geen gebruik van de eerder ingelezen database, maar lezen de benodigde informatie steeds opnieuw in.  

### 📋 Overzicht beschikbare utils

| Taaknaam                | Wat het doet                                                               |
|-------------------------|----------------------------------------------------------------------------|
| `util:import-xlsx`      | Importeert het excel-bestand in dat in `.env` staat aangegeven en leest alle waarden naar de EA repository, en update alles wat in de Excel-file is aangepast. Gebruik voor de excel-file het formaat zoals die wordt gegenereerd in `generate:excel`. Er mogen tabbladen en kolommen worden verwijderd (behalve de `id`-kolommen), zolang de kolomnamen maar overeenkomen.|
| `util:generate-i18n`    | Werkt het i18n-bestand bij; zie de takentabel hierboven.                   |
