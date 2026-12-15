# Tooling voor het manipuleren van het GGM

Dit package bevat tooling voor het manipuleren van de database van het GGM. Hiermee kunnen bijvoorbeeld uitwisselingen met derde partijen worden vormgegeven, wordt de migratie naar MIM bewerkstelligd of kan worden ingezet om JSON-LD of databaseschema's te genereren. De tooling maakt gebruik van het feit dat het GGM is vastgelegd in Enterprise Architect van Sparx en dat deze de repository van het GGM in [Sqllite](https://www.sqlite.org/index.html) wordt bijgehouden. Uit deze SQLlite-database kan de data worden gelezen en gemanipuleerd. Ook kan de SQLlite-database worden aangepast.  

De gebruikte tooling is gebaseerd op [Jupyter Notebooks](https://jupyter.org) en [Python](https://www.python.org).

## Indeling

| Map of bestand | Inhoud | In git |
|---|---|---|
| `README-lod.md` | Werking van de Linked Data-pijplijn (`task generate:lod`, `task publish:lod`) | ja |
| `scripts/` | Scripts en templates van de pijplijn in `TaskFile.yml` | alleen wat de pijplijn gebruikt |
| `notities/` | Analyses, verantwoording en rapporten | nee |
| `fixes/` | Eenmalige scripts die de EA-repository wijzigen | nee |
| `notebooks/`, `Dockerfile`, `docker-compose.yml` | Jupyter-notebooks voor de uitwisseling met GEMMA | ja, zonder werkversies |
| `input/` | Invoer voor de notebooks | nee, alleen de map |
| `output/` | Uitwisseling met GEMMA (`ggm_export_*.csv`) | alleen de GEMMA-exports |
| `docs/` | Afbeeldingen bij deze README | ja |
| `mdg/`, `termbanken/`, `.venv-crunch/` | MDG, termbanken voor de vertalingen, omgeving van crunch_uml | nee |

Wat lokaal blijft, regelt `.gitignore`: `fixes/`, `notities/`, `mdg/` en `termbanken/` staan er helemaal in, en
`input/`, `output/` en `scripts/` laten alleen door wat er expliciet in staat. Een nieuw werkbestand blijft dus
vanzelf lokaal.

## Aan de slag

Zorg dat je [Docker](https://www.docker.com) en [Docker-compose](https://github.com/docker/compose) hebt geïnstalleerd. Dit project is voortgebouwd op [Docker Jupyter Minimal Notebook](https://github.com/jupyter/docker-stacks). Om te kunnen werken met de Jupoyter notebooks moet je de hele repository van het Gemeentelijk Gegevensmodel hebben gedownload. De notebooks bevragen direct de [EA 16-versie](https://github.com/Gemeente-Delft/Gemeentelijk-Gegevensmodel/blob/master/gemeentelijk%20gegevensmodel%20EA16.qea) van het Gemeentelijk Gegevensmodel. 

### Start de container

Ga vanuit de root directory van je download van het Gemeentetelijk Gegevensmodel naar de subdirectory 'tools'. Start de jupyter container met het commando 'docker compose up'. 

```sh
$ docker-compose up
```

### Toegang tot de notebooks

Je kunt nu bij de jupyter notebooks via [http://localhost:8888/](http://localhost:8888/). De directories "input" en "output" uit de tools-directory zijn nu ook binnen de container gekloppeld en zichtbaar bij de notebooks.

![Input en Output zijn zichtbaar](docs/input_output.png)

### Notebooks gebruiken

Binnen de huidige toolset zijn de volgende notebooks beschikbaar:

1. [Import from Gemma](http://localhost:8888/lab/workspaces/auto-1/tree/Import%20from%20GEMMA.ipynb). Maakt onderdeel uit van de uitwisseling van entiteiten met de GEMMA. Bedoeld om exports uit de GEMMA te importeren;
2.  [Export to Gemma](http://localhost:8888/lab/workspaces/auto-1/tree/Export%20to%20GEMMA.ipynb). Maakt onderdeel uit van de uitwisseling van entiteiten met de GEMMA. Bedoeld om exports te maken die in GEMMA geïmporteerd kunnen worden;
3. [Export to MIM](http://localhost:8888/lab/workspaces/auto-1/tree/Export%20to%20MIM.ipynb). **Work in progress!** Bedoeld voor de omzetting van het GGM naar MIM.
