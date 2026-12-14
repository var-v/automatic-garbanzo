> 🚧 **Work in progress.** Some files and links below are still being set up.
 
<div align="center">
 
# 🚨 Project 3: Patrol and the Deterrence Effect 🚨
 
*Does increased police patrol prevent crime, and how does that change over time?*
 
STAT 159 · Fall 2026 · [Your Name]
 
[![Website](https://img.shields.io/badge/website-online-2ea44f)](https://[user].github.io/[repo])
[![Binder](https://mybinder.org/badge_logo.svg)](https://mybinder.org/v2/gh/[user]/[repo]/HEAD)
![R](https://img.shields.io/badge/R-276DC3?logo=r&logoColor=white)
![Quarto](https://img.shields.io/badge/Quarto-75AADB?logo=quarto&logoColor=white)
 
</div>
 
## Overview
 
In criminology, the *deterrence effect* is the idea that increased patrol helps prevent crime. Using police transparency logs, this project asks:
 
1. Is there evidence of a deterrence effect in the data?
2. How does this effect change over time, and how does that relate to trends in crime?
 
## Quick Start
 
**View the results:** visit the [project website](https://[user].github.io/[repo]).
 
**Run it in your browser:** click the Binder badge above. No installation needed.
 
**Run it locally:**
 
```bash
conda env create -f environment.yml
conda activate proj_03-environment
make data       # unzip data/data.zip into data/raw/
make test       # run the function tests
make all        # render the analysis and website
make publish    # publish the website to GitHub Pages
```
 
Run `make clean` to remove generated outputs.
 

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
 
The raw CSVs are stored in `data/data.zip` and unzipped into `data/raw/`, which is not tracked by Git.
 
> [!NOTE]
> Raw files are never edited by hand. All cleaning happens in code.
 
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
│   ├── r/
│   │   ├── clean.R                  # parse_datetime_clean(), load_and_clean()
│   │   ├── aggregate.R              # count_by_beat_week()
│   │   ├── analyze.R                # model and test functions
│   │   ├── plot.R                   # plot_trend()
│   │   └── test_functions.R         # tests for each function
│   └── python/                      # Python scripts 
├── quarto_docs/
│   ├── clean.qmd                    # 1. clean raw data
│   ├── aggregate.qmd                # 2. build block-week panel
│   ├── analyze.qmd                  # 3. fit models
│   ├── plot.qmd                     # 4. make figures
│   ├── analysis_stage01.qmd         # analysis notebook
│   └── test_functions.qmd           # run function tests    
├── jupyter_nb_docs/                 # Binder notebook
├── reports/                         # PDF export of the report
├── index.qmd                        # main report (website home page)
├── about.qmd                        # author contributions
├── _quarto.yml                      # website configuration
├── Makefile                         # build commands
├── postBuild                        # Binder setup (unzips data)
├── environment.yml                  # conda environment (also used by Binder)
├── preregistration_statement.txt    # analysis plan
├── ai-documentation.txt             # AI usage log
└── README.md
```
 
**Workflow:** `data.zip` → `data/raw/` → `analysis.qmd` (cleans, analyzes, saves to `output/`) → `index.qmd` (displays results, no computation).
 
## Notes
 
The analysis follows the plan in [`preregistration_statement.txt`](preregistration_statement.txt); any deviations are documented in the analysis documents. AI usage is documented in [`ai-documentation.txt`](ai-documentation.txt).
 