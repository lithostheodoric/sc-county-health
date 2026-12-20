# SC County Health: notes for Claude Code

## Project
Portfolio project: do uninsured, rural (nonmetro) South Carolina counties have more
diagnosed depression, or might it be underdiagnosed? 46 SC counties, CDC PLACES 2025
(age-adjusted) + USDA Rural-Urban Continuum Codes 2023.

- Raw data in `data/raw/` is never edited.
- `data/processed/sc_health.db` (SQLite, git-ignored) has tables `places`, `rucc` and the
  view `county_wide` (defined in `sql/create_views.sql`): FIPS, County, RUCC 2023, Status
  (Metro = RUCC 1-3), Lack of Insurance, Depression, Self-Reported Mental Distress.
- Analysis notebook: `notebooks/explore_county_wide.ipynb` (reads the view via
  `sql/load_county_wide.sql`). Charts go in `figures/`.
- Windows, PowerShell, Python 3.14 venv at `.venv`. Packages in `requirements.txt`.

## Roadmap
3. Charts + stats in the notebook (ranked bars, scatter by Status, box plot, Welch t-test,
   OLS: depression ~ uninsured + Status, county map)
4. Move code to `src/county_health/` (load, analysis, plots), `scripts/build_db.py`,
   pytest tests, GitHub Actions CI with ruff
5. README with findings + resume bullets
6. Streamlit app (`app.py`), optional Power BI

## How to work with Stone
- Teach as we go: before writing a cell, explain the idea; explain the important lines;
  say what to look for in the output; give Stone one small change to make themselves.
- Move fast: Stone wants to finish and send their resume.
- Stone runs git commands themselves. Suggest small commits with clear messages.
- Describe findings at the county level, never about individuals (ecological fallacy).
