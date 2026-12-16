---
description: "Editing the documentation of the Delft Municipal Data Model (GGM): deployment process from the Enterprise Architect model to published site."
---

# Deployment

This guide describes how to publish a new version of the **Delft Municipal Data Model** (Dutch: *Gemeentelijk Gegevensmodel*, abbreviated **GGM**) starting from the Enterprise Architect file (`.qea`). The process automatically generates:

- a new Excel specification,
- a set of translated `.qea` files (for Enterprise Architect),
- the Linked Data in `<version>/linked data`: the whole model as an ontology, the SHACL shapes and a submodel per diagram,
- a complete set of Markdown documentation,
- an overview of the changes since the previous version (`GGM_Changes.md`),
- a published version of the documentation on GitHub Pages.

> The process is automated using [Taskfile](https://taskfile.dev/), `crunch_uml`, `mkdocs`, `mike` and other tools.

There are also utility tasks that can be used to make automated changes in the GGM repository. The most important utility writes Excel changes back into the repository.

---

## What does this deployment do?

Once the model in Enterprise Architect is ready, you want to automatically generate all the output needed for publication and use:

1. **Validation** — are all tools and settings correct?
2. **Import** — the Enterprise Architect file (`.qea`) is read directly into a local Crunch UML database. The XMI is only a download for other tools.
3. **Documentation** — Markdown files are generated from the model.
4. **Excel** — an Excel specification is automatically created.
5. **Translations** — the i18n file is updated through the translation pipeline of `crunch_uml` (see [Translations](#translations)), and a `.qea` is generated for each language. You update the i18n file with `util:generate-i18n`; `full-deploy` generates the translated `.qea` files from the existing i18n file.
6. **Linked Data** — `generate:lod` writes the whole model as an ontology (`Gemeentelijk Gegevensmodel Linked Data.ttl`), the SHACL shapes (`Gemeentelijk Gegevensmodel Linked Data-shapes.ttl`) and a submodel per diagram (for example `kern/bag/onderzoek.ttl`) to `<version>/linked data`. `publish:lod` loads the submodels as named graphs into [lod.gemeentelijkgegevensmodel.nl](https://lod.gemeentelijkgegevensmodel.nl).
7. **Changes** — `generate:diff` writes all changes since the previous version (`PREVIOUS_VERSION`) to `GGM_Changes.md`.
8. **Publication** — the documentation is published via GitHub Pages with version management through `mike`.

---

## Prerequisites

To run the deployment automatically you need [Taskfile](https://taskfile.dev/) installed, as well as MkDocs with a number of extensions. You can install MkDocs with the required extensions with:

```bash
pip install mkdocs mkdocs-material mike \
    pymdown-extensions \
    markdown-include \
    mkdocs-glightbox \
    mkdocs-static-i18n
```

You do not need to install `crunch_uml` yourself: the tasks create their own environment (`tools/.venv-crunch`) with the version pinned in the TaskFile (`CRUNCH_UML_VERSION`).

### Translations

Translations go through the translation pipeline of `crunch_uml`, configured with the `CRUNCH_UML_*` variables in `.env`:

- `CRUNCH_UML_TRANSLATE_BACKEND=pipeline` (the default in `.env.example`): term banks and local language models via [Ollama](https://ollama.com/), without sending text to public services. Ollama must be running at `CRUNCH_UML_OLLAMA_URL`; the models are set in `CRUNCH_UML_LLM_WORKHORSES` and `CRUNCH_UML_LLM_HEAVY`.
- `CRUNCH_UML_TRANSLATE_BACKEND=translators`: public translation services, in the order of `CRUNCH_UML_TRANSLATE_CHAIN`, for example `bing,alibaba,google`. With `CRUNCH_UML_TRANSLATE_ON_FAIL=skip`, a text that no service can translate stays untranslated. The translations of v3.0.0 were made this way.

`task util:generate-i18n` first checks that Ollama is reachable. Codes and numbers without letters, such as the codes of enumeration values, are not translated.

### Required files under the version directory

| File                   | Required? | Description                                                       |
|------------------------|-----------|-------------------------------------------------------------------|
| `Gemeentelijk Gegevensmodel.qea` (`GGM_FILE`) | ✅ | The model, straight from Enterprise Architect. All output is generated from it. |
| `translations/ggm.i18n.json` (`i18N_FILE`) | ✅ for translations | An i18n file with translations per language |
| `Gemeentelijk Gegevensmodel XMI2.1.xml` (`XMI_FILE`) | – | Download for other tools, such as Bizzdesign; the deployment does not use it |

`generate:diff` also needs the model of the previous version, in the directory of `PREVIOUS_VERSION`. With the example `.env` file, there must be a directory called `v3.0.0` containing the files above, and a directory `v2.5.1` with the previous model.

## Step 1 — configure `.env`

For each new version, adjust the existing `.env` file so it is clear which version the deployment is for. This file also determines which files and directories are used. It is important that `VERSION` matches exactly the directory of the version you are deploying. All variables are listed in `.env.example`.

### 📄 Example `.env` file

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

## Step 2 — build the deployment

Use the overview below to run individual tasks and build parts of the deployment, or deploy everything in one go with `full-deploy`.

### 📋 Available tasks

| Task                    | What it does                                                                                                  |
|-------------------------|---------------------------------------------------------------------------------------------------------------|
| `prepare:check-tools`   | Checks that the required tools are installed (`mkdocs`, `mike`, Python, etc.)                                  |
| `prepare:check-vars`    | Checks that `VERSION` is set correctly and that the version directory exists                                   |
| `prepare:venv-crunch`   | Creates its own environment with the pinned version of `crunch_uml`                                           |
| `import:model`          | Reads the Enterprise Architect file (`.qea`) and creates a local database                                     |
| `import:previous`       | Reads the model of the previous version, for `generate:diff`                                                  |
| `generate:docs`         | Generates the definition pages from the model and creates `index.md`, `installatie.md` and `generatie.md` from their `.template` |
| `generate:excel`        | Creates an Excel specification                                                                                |
| `util:generate-i18n`    | Updates the i18n file for the languages in `LANGUAGES` (see [Translations](#translations)). By default only missing translations are added; `task util:generate-i18n UPDATE_I18N=False` translates everything again. |
| `generate:translations` | Per language in the i18n file, generates a translated `.qea` version                                          |
| `generate:lod`          | Creates the Linked Data in `<version>/linked data`: the whole model as an ontology, the SHACL shapes and a submodel per diagram |
| `generate:diff`         | Writes the changes since `PREVIOUS_VERSION` to `GGM_Changes.md`                                               |
| `generate:gemma`        | Creates the GEMMA export (objects, relations and subdomains) in `<version>/gemma`. Runs `import:gemma` first. |
| `import:gemma`          | Reads the data published by GEMMA as tags into the `.qea`. Changes the model; makes a backup first.             |
| `publish:local`         | Builds the documentation and puts the version on the local `gh-pages` branch (`mike deploy`); the `latest` alias does not move |
| `publish:release`       | Makes the version the default version of the documentation: the `latest` alias and the start page move (locally) |
| `publish:github`        | Runs `publish:release` and pushes the `gh-pages` branch to GitHub (after confirmation)                         |
| `publish:test`          | Publishes the documentation to the test location                                                              |
| `publish:lod`           | Loads the submodels as named graphs onto the LOD server (via SSH, after confirmation). Not part of `full-deploy`. How it works: `tools/README-lod.md`. |
| `publish:lod-list`      | Shows which named graphs are live on the LOD server                                                           |
| `verify:seo`            | Checks the sitemap, the canonicals and `noindex` on older versions                                            |
| `cleanup:ghpages`       | Removes pre-`mike` content from a `gh-pages` worktree                                                          |
| `full-deploy`           | Creates the Excel, the translated `.qea` files (from the existing i18n file), the documentation (`publish:local`), the Linked Data and `GGM_Changes.md` in one go. Update the i18n file beforehand with `util:generate-i18n`. Publication to GitHub Pages (`publish:github`) and to the LOD server (`publish:lod`) is *not* included. |

### Running tasks

List all tasks:

```bash
task --list
```

Run a single task (prerequisite tasks are run first):

```bash
task generate:excel
```

Run all tasks:

```bash
task full-deploy
```

## Step 3 — test locally

Before publishing, you can test the generated documentation locally. Use this command to build and view the documentation, with the version selector:

```bash
task publish:local
mike serve
```

You can then view the documentation at http://localhost:8000. For a quick look without the version selector, `mkdocs serve` also works.

## Step 4 — publish

If everything works locally, you can publish the documentation to GitHub Pages. This step only works if you have access to the GGM GitHub repository:

```bash
task publish:github
```

Note: this makes the version the default version (`latest`) and publishes directly to the `gh-pages` branch of the GitHub repository. You will be asked to confirm before the site goes live.

## Utilities

The utilities do not use the database that was read before; they read the required information again each time.

### 📋 Available utilities

| Task                | What it does                                                                                                                       |
|---------------------|------------------------------------------------------------------------------------------------------------------------------------|
| `util:import-xlsx`  | Imports the Excel file specified in `.env`, reads all values into the EA repository, and updates anything changed in the Excel file. Use the Excel format as generated by `generate:excel`. Sheets and columns may be removed (except the `id` columns), as long as the column names match. |
| `util:generate-i18n` | Updates the i18n file; see the task table above.                                                                                  |
