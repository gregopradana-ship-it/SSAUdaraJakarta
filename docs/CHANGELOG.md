# Changelog

**English** · [Bahasa Indonesia](CHANGELOG.id.md)

Commit-by-commit change history and modified files in this repository (newest first).

Status legend: `A` Added · `M` Modified · `D` Deleted · `R` Renamed

## Contents

- [2027-01-01: Check the site on every push](#2027-01-01-check-the-site-on-every-push)
- [`7fc5209` (2026-12-29): Redraw only the chart that changed](#7fc5209-2026-12-29-redraw-only-the-chart-that-changed)
- [`35f96e4` (2026-12-16): Manage files location](#35f96e4-2026-12-16-manage-files-location)
- [`308827b` (2026-12-12): Match SSA recurrences to their training periods](#308827b-2026-12-12-match-ssa-recurrences-to-their-training-periods)
- [`60ff873` · 2026-12-08 — Fix load jump and Chart.js fallback, add warming stripes, cursor and favicon](#60ff873-2026-12-08-fix-load-jump-and-chartjs-fallback-add-warming-stripes-cursor-and-favicon)
- [`5d4d6ef` · 2026-12-07 — Combine language and theme controls in frosted pill and overhaul changelogs](#5d4d6ef-2026-12-07-combine-language-and-theme-controls-in-frosted-pill-and-overhaul-changelogs)
- [`b5869c1` · 2026-12-06 — Add bilingual per-commit changelogs and link from READMEs](#b5869c1-2026-12-06-add-bilingual-per-commit-changelogs-and-link-from-readmes)
- [`0b5454b` · 2026-11-30 — Fix Season1 typo and double comma in SSA R script and translate comments](#0b5454b-2026-11-30-fix-season1-typo-and-double-comma-in-ssa-r-script-and-translate-comments)
- [`9f6a466` · 2026-11-27 — Redesign SSA dashboard with stage tabs, light and dark blue themes, and bilingual support](#9f6a466-2026-11-27-redesign-ssa-dashboard-with-stage-tabs-light-and-dark-blue-themes-and-bilingual-support)
- [`9710f61` · 2026-11-06 — Update README structure and opening guide](#9710f61-2026-11-06-update-readme-structure-and-opening-guide)
- [`05eff1a` · 2026-11-06 — Upload Jakarta air temperature CSV and R analysis script](#05eff1a-2026-11-06-upload-jakarta-air-temperature-csv-and-r-analysis-script)
- [`0fcca71` · 2026-11-06 — Create initial README](#0fcca71-2026-11-06-create-initial-readme)
- [`1cb4ee7` · 2026-11-06 — Upload initial interactive HTML dashboard](#1cb4ee7-2026-11-06-upload-initial-interactive-html-dashboard)

---

## 2027-01-01: Check the site on every push

GitHub now opens the site on every push and pull request and marks the commit when something is broken.

### What changed

- **Site check (`tests/check_site.py`):** opens the pages at desktop and phone width and clicks every tab. It stops on script errors, missing files, dead links inside the site, empty pages and sideways scrolling.
- **Workflow (`.github/workflows/check.yml`):** runs the check. Publishing itself is unchanged.

### Changed files (6)

- `A` `.github/workflows/check.yml` — run the checks on every push and pull request
- `M` `README.md` — list the site check
- `M` `docs/CHANGELOG.id.md` — this entry, and the hash of the previous one
- `M` `docs/CHANGELOG.md` — this entry, and the hash of the previous one
- `M` `docs/README.id.md` — list the site check
- `A` `tests/check_site.py` — open pages and tabs in Chrome and report what is broken

---

## `7fc5209` (2026-12-29): Redraw only the chart that changed

Choosing one eigenvector pair or one LRF option destroyed and rebuilt all 12 charts.

### What changed

- **Component, pair and LRF choices (`index.html`):** each choice redraws only its own chart and table. The other charts keep their hidden series.
- **Charts per tab (`index.html`):** charts are drawn when their tab opens. A new language or theme redraws the open tab first, and the others follow when they are opened. Opening a tab resizes only its own charts.

### Changed files (3)

- `M` `index.html` — draw charts by id and by tab
- `M` `docs/CHANGELOG.id.md` — this entry in Indonesian, and the hash of the previous one
- `M` `docs/CHANGELOG.md` — this entry, and the hash of the previous one

---

## `35f96e4` (2026-12-16): Manage files location

Organized repository root files into `docs/` (`README.id.md`, changelogs), `data/` (`DataUdaraJakarta.csv`), `analysis/` (`SSA.R`), and `assets/` (`favicon.svg`), updating `index.html`, `analysis/SSA.R` data path resolution, and README links.

### Changed files (8)

- `M` `README.md` — Updated relative links and repository structure
- `R` `SSA.R` -> `analysis/SSA.R` — Moved from `SSA.R` to `analysis/SSA.R`
- `R` `favicon.svg` -> `assets/favicon.svg` — Moved from `favicon.svg` to `assets/favicon.svg`
- `R` `DataUdaraJakarta.csv` -> `data/DataUdaraJakarta.csv` — Moved from `DataUdaraJakarta.csv` to `data/DataUdaraJakarta.csv`
- `R` `CHANGELOG.id.md` -> `docs/CHANGELOG.id.md` — Moved from `CHANGELOG.id.md` to `docs/CHANGELOG.id.md`
- `R` `CHANGELOG.md` -> `docs/CHANGELOG.md` — Moved from `CHANGELOG.md` to `docs/CHANGELOG.md`
- `R` `README.id.md` -> `docs/README.id.md` — Moved from `README.id.md` to `docs/README.id.md`
- `M` `index.html` — Updated asset, script, or document paths to the new locations

---

## `308827b` (2026-12-12): Match SSA recurrences to their training periods

Each group uses its own reconstructed history. The forecast comparison uses a common 24-month holdout.

### What changed

- **Method (`SSA.R`)** Calculate four group contributions for both fits and verify their sum against Rssa.
- **Interpretation (`README.md`)** Compare bias and absolute errors and explain uncentered energy.
- **Accuracy wording (`README.md`, `index.html`)** No longer calls the SSA accuracy good. The first key finding and the dashboard summary state that both baselines have lower errors.

### Changed files (6)

- `M` `CHANGELOG.id.md` — Record this revision and link the preceding commit.
- `M` `CHANGELOG.md` — Record this revision and link the preceding commit.
- `M` `README.id.md` — Compare bias and absolute errors and explain uncentered energy.
- `M` `README.md` — Compare bias and absolute errors and explain uncentered energy.
- `M` `SSA.R` — Calculate four group contributions for both fits and verify their sum against Rssa.
- `M` `index.html` — Show matched coefficients and histories by period and group.

## `60ff873` (2026-12-08): Fix load jump and Chart.js fallback, add warming stripes, cursor and favicon

Fixed two bugs that hid content (the page jumped to the tab bar on load, and a failed Chart.js download blanked the whole page), added a warming-stripes band built from the 120 monthly temperatures, and gave the page its own cursor and favicon.

### What changed

- **Load jump (`index.html`):** the initial tab call wrote `#embedding` into the URL, and Chrome scrolled to that fragment when loading finished; the first call no longer touches the URL.
- **Chart.js fallback (`index.html`):** without Chart.js the script stopped at `Chart is not defined`; KPIs, tables and findings now render and each chart box explains that the chart could not load.
- **Warming stripes (`index.html`):** one stripe per month under the title on a diverging blue, sand, red scale; hovering a stripe shows the month and °C.
- **Keyboard (`index.html`):** Esc closes open dropdown menus and returns focus to their summary; Home and End jump to the first and last tab.
- **Custom cursor (`index.html`):** SVG data-URI cursor with a hover variant for links and buttons; text fields keep the text cursor and touch screens never show it.
- **Favicon (`favicon.svg`):** new stripes icon; the page previously had none (404).
- **Docs (`README.md`, `README.id.md`):** the summary section describes the stripe band.

### Changed files (6)

- `M` `CHANGELOG.md` — Backfilled the previous commit hash and added this entry
- `M` `CHANGELOG.id.md` — Backfilled the previous commit hash and added this entry (Indonesian)
- `A` `favicon.svg` — Warming-stripes favicon
- `M` `index.html` — Load-jump fix, Chart.js fallback, stripes, Esc and Home/End keys, cursor, favicon link
- `M` `README.id.md` — Describes the stripe band
- `M` `README.md` — Describes the stripe band

---

## `5d4d6ef` (2026-12-07): Combine language and theme controls in frosted pill and overhaul changelogs

Unified the `ID / EN` language switcher and circular animated moon/sun theme toggle inside a frosted `.control-pill` in `index.html`, and overhauled both changelogs with clickable navigation and annotated file lists.

### What changed

- **Unified frosted control pill (`index.html`):** Replaced the separate rectangular `.lang` groups inside `.tools` with a rounded frosted `.control-pill` containing `.seg` (`ID` / `EN` buttons) and a circular `.theme-btn` with rotating moon/sun SVG icons, ripple animation, light/dark blue theme styling, and `prefers-reduced-motion` support.
- **Bilingual changelog overhaul (`CHANGELOG.md`, `CHANGELOG.id.md`):** Added clickable Table of Contents navigation, narrative commit summaries, `What changed` / `Ringkasan perubahan` breakdowns, and concise explanations for every changed file.

### Changed files (3)

- `M` `CHANGELOG.id.md` — Overhauled Indonesian changelog with Table of Contents, narrative summaries, and per-file annotations
- `M` `CHANGELOG.md` — Overhauled English changelog with Table of Contents, narrative summaries, and per-file annotations
- `M` `index.html` — Combined `ID / EN` switcher and animated circular moon/sun theme toggle inside `.control-pill`

---

## `b5869c1` (2026-12-06): Add bilingual per-commit changelogs and link from READMEs

Created `CHANGELOG.md` and `CHANGELOG.id.md` documenting the six prior commits and linked them from both README files.

### What changed

- **Bilingual changelogs (`CHANGELOG.md`, `CHANGELOG.id.md`):** Recorded the repository's commit history chronologically with status-tagged file lists in English and Indonesian.
- **README integration (`README.md`, `README.id.md`):** Added changelog links and repository tree entries to both READMEs.

### Changed files (4)

- `A` `CHANGELOG.id.md` — Created initial per-commit Indonesian changelog
- `A` `CHANGELOG.md` — Created initial per-commit English changelog
- `M` `README.id.md` — Linked `CHANGELOG.id.md` from Indonesian README
- `M` `README.md` — Linked `CHANGELOG.md` from English README

---

## `0b5454b` (2026-11-30): Fix Season1 typo and double comma in SSA R script and translate comments

Fixed a `Season1` variable typo and a double comma syntax error in `SSA.R`, and translated the script's internal comments from Indonesian to English.

### Changed files (1)

- `M` `SSA.R` — Corrected `Season1` typo, removed double comma, and translated comments to English

---

## `9f6a466` (2026-11-27): Redesign SSA dashboard with stage tabs, light and dark blue themes, and bilingual support

Redesigned `index.html` into a stage-by-stage interactive Singular Spectrum Analysis dashboard with light and dark blue themes and an `ID / EN` language switcher, while updating `README.md` and adding `README.id.md`.

### What changed

- **Stage-based interactive dashboard (`index.html`):** Built six stage tabs (1 Embedding, 2 SVD, 3 Grouping, 4 Diagonal averaging, Forecast, Accuracy) with Chart.js visualizations, 1D/2D eigenvector selectors, hash routing, keyboard navigation, light/dark blue themes, and `ID / EN` translation.
- **Bilingual documentation (`README.md`, `README.id.md`):** Updated `README.md` with key findings, dashboard reading guide, and R reproduction steps, and added `README.id.md`.

### Changed files (3)

- `A` `README.id.md` — Created full Indonesian documentation covering SSA findings, stage tabs, and R reproduction
- `M` `README.md` — Updated English README with key findings, stage-by-stage dashboard guide, and Indonesian link
- `M` `index.html` — Redesigned dashboard around six SSA stage tabs, light/dark blue themes, and `ID / EN` toggle

---

## `9710f61` (2026-11-06): Update README structure and opening guide

Simplified `README.md` to focus on how to open and read the embedded HTML SSA dashboard.

### Changed files (1)

- `M` `README.md` — Streamlined README instructions for opening and reading the HTML dashboard

---

## `05eff1a` (2026-11-06): Upload Jakarta air temperature CSV and R analysis script

Uploaded the 120-month Jakarta air temperature dataset (`DataUdaraJakarta.csv`, July 2013 – June 2023) and the R Singular Spectrum Analysis script (`SSA.R`) built with `Rssa`.

### What changed

- **Monthly temperature dataset (`DataUdaraJakarta.csv`):** Added 120 monthly air temperature observations for Jakarta spanning July 2013 to June 2023.
- **R SSA pipeline (`SSA.R`):** Added the `Rssa` script performing embedding (`L = 48`), SVD, component grouping (`Trend`, `Season1`–`Season3`), diagonal averaging, LRF forecasting, and out-of-sample MAD/MSE/MAPE evaluation.

### Changed files (2)

- `A` `DataUdaraJakarta.csv` — Added 120-month Jakarta air temperature CSV dataset (Jul 2013 – Jun 2023)
- `A` `SSA.R` — Added R script running `Rssa` decomposition, reconstruction, and 12-month LRF forecasting

---

## `0fcca71` (2026-11-06): Create initial README

Created the initial `README.md` introducing the Jakarta air temperature Singular Spectrum Analysis forecasting project.

### Changed files (1)

- `A` `README.md` — Created initial project README

---

## `1cb4ee7` (2026-11-06): Upload initial interactive HTML dashboard

Uploaded the initial `index.html` dashboard displaying the Jakarta air temperature SSA results.

### Changed files (1)

- `A` `index.html` — Uploaded initial interactive HTML dashboard
