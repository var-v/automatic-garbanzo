
<div align="center">
 
# 🚨 Project 3: Patrol and the Deterrence Effect 🚨
 
*Does increased police patrol prevent crime, and how does that change over time?*
 
STAT 159 · Fall 2026
 
[![Website](https://img.shields.io/badge/website-online-2ea44f)](https://var-v.github.io/automatic-garbanzo)
[![Binder](https://mybinder.org/badge_logo.svg)](https://mybinder.org/v2/gh/var-v/automatic-garbanzo/HEAD)
![R](https://img.shields.io/badge/R-276DC3?logo=r&logoColor=white)
![Quarto](https://img.shields.io/badge/Quarto-75AADB?logo=quarto&logoColor=white)
 
</div>



This project was originally intended to test hypotheses about the deterrence effect in crime, using records from Berkeley's Police Transparency Hub. I accidentally broke the analysis halfway through and stopped, to prevent "p-hacking." So, the project shifted to an exploration of why good statistical methodology and multiple stages of review are important. The project shows how "p-hacking" can happen accidentally, from basic mistakes in statistics. These kinds of mistakes are extremely common, because they are very subtle and hard-to-catch. They also greatly affect the validity of conclusions drawn from the data. 

Statistics requires precision, interpretation, and decisions from the analyst at every stage. Even decisions that seem small or inconsequential can make or break an analysis, and they're very easy to accidentally overlook. When data science is done reproducibly, it helps the original analyst and other reviewers find and correct errors, and draw the right conclusions from the data.

> [!IMPORTANT]
> **Issue https://github.com/var-v/automatic-garbanzo/issues/1**
> 
> A very basic data cleaning mistake, *not defining the unit of observation first*. Opened after reviewing the project. It did not affect anything else, and illustrates the points mentioned in the "About" section of the website:
> 
> https://var-v.github.io/automatic-garbanzo/about.html

## Overview
 
In criminology, the *deterrence effect* is the idea that increased patrol helps prevent crime. Using police transparency logs, this project asks:
 
1. Is there evidence of a deterrence effect in the data?
2. Is it possible to see how this deterrence effect changes over time, and how that relates to trends in crime?
 
The analysis plan is in [`preregistration_statement.txt`](preregistration_statement.txt).
 
## Analysis
 
The original plan did not work out. The project explains how and why that happened.
 
- **Stage 1** (`quarto_docs/analysis_stage01.qmd`): case study of the first analysis.
- **Stage 2** (`quarto_docs/analysis_stage02.qmd`): what went wrong.

See website for the explanation. Many items in the repo are listed on there, each with their own pages.
 
## Quick Start
 
**View the results:** visit the [project website](https://var-v.github.io/automatic-garbanzo).
 
**Run it in your browser:** click the Binder badge above. No installation needed. In JupyterLab, open `jupyter_nb_docs/run_all.ipynb` and run all cells.
 
**Run it locally:**
 
```bash
make env                             # create or update the conda environment
conda activate proj_03-environment
make all                             # unzip data, run tests, run notebooks, build site
```
 
Open `_site/index.html` to view the site locally.
 
Other commands:
 
```bash
make test    # run the function tests only
make clean   # remove generated outputs (raw data is left alone)
```
 
## Tested With
 
- Positron 2026.11.1
- R 4.5 · Python 3.12 · Quarto 1.11.9
- macOS (Apple Silicon)
 
Exact package versions are pinned in [`environment.yml`](environment.yml).
 
## Data
 
Source: Berkeley Police Department, published on [ArcGIS Online](https://www.arcgis.com/home/search.html?restrict=false&sortField=relevance&sortOrder=desc&searchTerm=owner%3A%22gis_apiservice_pd%22&mode=keyword#content) (owner: `gis_apiservice_pd`), downloaded December 13, 2026 at 3:42 PM PST.
 
| File | Contents |
|---|---|
| `callsforservice_pst.csv` | Calls for service, 2021–2026 |
| `bpd_cases_data.csv` | Reported cases, 2016–2026 |
| `use_of_force.csv` | Use of force incidents, 2021–2026 |
 

> [!NOTE]
> The raw CSVs are stored in `data/data.zip`, which is tracked by Git, so the original files can always be restored. `make data` checks the zip with `unzip -t`, unzips the CSVs into `data/raw/` (not tracked) without overwriting, and makes them read-only so they can't be changed by accident.
 
## Structure
 
```
proj_03/
├── data/
│   ├── data.zip                     # zipped raw CSVs
│   └── raw/                         # unzipped CSVs (not tracked, never edited)
├── output/
│   ├── data/                        # cleaned and intermediate data
│   └── figures/                     # saved plots for the report
├── scripts/
│   └── r/
│       ├── clean.R                  # to_week(), clean_block(), clean_calls(), clean_cases(), clean_force()
│       ├── aggregate.R              # count_by_block_week(), add_patrol_lags()
│       ├── plot.R                   # plot_weekly()
│       ├── analyze.R                # fit_main(), fit_placebo(), fit_by_year(), summarize_model()
│       └── test_functions.R         # tests for each function
├── quarto_docs/
│   ├── clean.qmd                    # 1. clean raw data
│   ├── aggregate.qmd                # 2. build block-week panel
│   ├── plot.qmd                     # 3. make figures
│   ├── analyze.qmd                  # 4. exploratory models
│   ├── analysis_stage01.qmd         # stage 1: case study
│   └── analysis_stage02.qmd         # stage 2: what went wrong
├── jupyter_nb_docs/
│   └── run_all.ipynb                # Binder notebook: runs the whole project
├── index.qmd                        # main report (website home page)
├── preregistration_statement.qmd    # analysis plan (website page)
├── preregistration_statement.txt    # analysis plan (original)
├── about.qmd                        # author contributions and reflections
├── ai-documentation.qmd             # AI usage log (website page)
├── ai-documentation.txt             # AI usage log (complete)
├── _quarto.yml                      # website configuration
├── Makefile                         # build commands
├── postBuild                        # Binder setup (unzips data)
├── environment.yml                  # conda environment (also used by Binder)
├── LICENSE                          # MIT (code), CC BY 4.0 (text and figures)
└── README.md
```
 
## License
 
Code: MIT. Text and figures: CC BY 4.0. The BPD data is not covered. See [`LICENSE`](LICENSE).
 
