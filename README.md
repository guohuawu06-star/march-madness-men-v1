# March Madness Men v1 (Baseline Elo)

## What this project is (plain English)

This project predicts NCAA men’s basketball game outcomes using a **baseline Elo rating model** built from **public Kaggle data**.

Think of it as a **simple, explainable starting point**:

- each team gets a rating (Elo)
- stronger teams tend to have higher ratings
- the model uses those ratings to estimate game win probabilities

This is **Version 1 (v1)**, focused on building a clean baseline before adding more advanced features.

---

## Why this project matters

Many data projects produce CSV files that are hard to inspect unless someone is comfortable with code.

This project already includes a **local Shiny MVP (simple web app)** so people can:

- open results in a browser-like interface
- browse team ratings
- view holdout predictions
- check exported files

In short: **it makes model outputs easier to explore**, even for people who do not use R.

---

## Current status (v1)

- **Model type:** Baseline Elo (free Kaggle data only)
- **Data window used:** 2022–2025 seasons
- **Holdout season:** 2025
- **Holdout games:** 5641
- **Mean logloss:** 0.5767

---

## What is already working

- ✅ A local Shiny MVP runs successfully and reads files from `outputs/`
- ✅ Team Elo ratings can be displayed in a table
- ✅ Holdout predictions can be displayed in a table
- ✅ The app checks whether required files exist
- ✅ `summary.txt` can be previewed (if present)

---

## Project structure (current)

- `app.R` — main Shiny app (current MVP entry point)
- `app_mvp_working.R` — backup copy of a known working MVP version
- `README.md` — project overview and usage notes
- `.gitignore` — ignores local/temp files for cleaner version control
- `data/` — source and intermediate data files
- `kaggle_tmp/` — temporary Kaggle files/cache (local use)
- `outputs/` — exported results (predictions, summaries, ratings)
- `outputs.zip` — archived outputs backup

---

## Outputs (current)

- `outputs/summary.txt` — experiment summary and holdout metrics
- `outputs/team_elo_final.csv` — final team Elo ratings
- `outputs/game_predictions_holdout.csv` — holdout predictions with probabilities

---

## Quick start (2 minutes)

1. Open the project folder in **RStudio**
2. Install Shiny once (first time only):
   ```r
   install.packages("shiny")
   ```
3. Open `app.R`
4. Click **Run App**

---

## Run the demo locally (Shiny MVP)

### What you need

- **R**
- **RStudio** (recommended)
- this project folder on your computer

### Before running

Make sure the `outputs/` folder contains:

- `team_elo_final.csv`
- `game_predictions_holdout.csv`

Optional but recommended:

- `summary.txt` (used in the summary preview tab)

### First-time setup (install Shiny)

In the R console, run:

```r
install.packages("shiny")
```

### Run the app

- Open `app.R`
- Click **Run App** in RStudio

If it starts correctly, you should see a local app window (or browser tab) with:

- **Current Evaluation**
- **File Check**
- **Team Elo** table
- **Holdout Predictions** table
- **Outputs Folder Files**
- **Summary.txt Preview** (if available)

---

## What this MVP shows

- current evaluation summary (hard-coded demo metrics)
- Team Elo ratings table
- holdout predictions table
- files detected in `outputs/`
- optional `summary.txt` preview

---

## Troubleshooting (common issues)

### 1) “could not find function `shinyApp`”
Shiny is not loaded yet. In R console, run:

```r
install.packages("shiny")   # first time only
library(shiny)
```

Then run the app again.

### 2) “Error sourcing .../app.R”
This usually means there is a syntax error in `app.R` (missing comma, bracket, or quote).

Fix by:
- replacing the entire `app.R` with the latest working version
- saving the file
- clicking **Run App** again

### 3) App opens but tables are empty / file check is FALSE
Make sure these files exist under `outputs/`:

- `outputs/team_elo_final.csv`
- `outputs/game_predictions_holdout.csv`

### 4) README preview looks broken (all text in one line)
This is usually a Markdown formatting issue (missing blank lines or broken code fences).

Make sure:
- headings start with `#`, `##`, `###`
- lists have one item per line
- code blocks are wrapped correctly with triple backticks

---

## Next step

Build a more user-friendly Shiny interface with:

- team search / filtering
- better table browsing
- basic charts / visual summaries
- cleaner layout for community demos

---

## Planned improvements

- clean project structure and remove redundant files
- add reproducible R scripts and documentation
- build interactive team/game explorer
- improve feature engineering and evaluation
- deploy a public web version (e.g., shinyapps.io)

---

## Notes

This repository currently focuses on a **baseline + local demo workflow**.

The goal is to make the project easy to understand, easy to run, and easy to extend.