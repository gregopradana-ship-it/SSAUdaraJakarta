# Jakarta Air Temperature: Singular Spectrum Analysis

**English** · [Bahasa Indonesia](docs/README.id.md)

An interactive dashboard that decomposes and forecasts Jakarta's monthly air temperature (July 2013 to June 2023) with Singular Spectrum Analysis (SSA). It walks through the four SSA stages one tab at a time, then shows the 12-month forecast and how accurate the method was on data it had not seen.

**[Open the dashboard](https://gregopradana-ship-it.github.io/SSAUdaraJakarta/)**

## Key findings

- **Two simple baselines beat SSA on the held-out months.** Trained on the first 96 months and tested on the last 24 (Jul 2021 to Jun 2023), SSA gives MAPE 3.33%, MAD 0.888 °C and MSE 1.251. Repeating the last 12 training months and averaging each calendar month both have lower errors. All three methods use months 1–96 only, and bias is actual minus forecast:

| Method | Bias (°C) | MAD (°C) | MAPE |
|---|---:|---:|---:|
| SSA | −0.824 | 0.888 | 3.33% |
| Repeat the last 12 months | −0.156 | 0.449 | 1.68% |
| Calendar-month mean | −0.111 | 0.357 | 1.34% |

- **Energy, not variance.** The first eigenvalue represents 99.95% of the energy of the **uncentered trajectory matrix**, which is mostly the temperature level of about 27 °C. Centering the training series reduces this share to 19.33%.

- **The groups separate cleanly.** The largest W-correlation between groups is about 0.05, so Trend, S1, S2 and S3 carry distinct signals.
- **Forecast for Jul 2023 to Jun 2024:** between 26.20 and 27.54 °C, with the peak in September 2023.
- **The forecast runs warm.** 21 of the 24 out-of-sample residuals are negative (mean −0.824 °C): the forecast tends to sit above the actual values.

## Data and method

| Item | Value |
| --- | --- |
| Data | Monthly air temperature, Jakarta, Jul 2013 to Jun 2023 (n = 120), `data/DataUdaraJakarta.csv` |
| In-sample / out-of-sample | 96 months / 24 months (Jul 2021 to Jun 2023) |
| Window length L / K | 48 / 49 |
| Grouping | Trend = component 1, S1 = 2–3, S2 = 4–5, S3 = 6–7; components 8–10 treated as noise |
| Forecast | 12 months (Jul 2023 to Jun 2024), recurrent forecasting with the Linear Recurrent Formula (LRF) on all 120 months |
| Accuracy measures | MAD, MSE, MAPE on the 24 out-of-sample months |

The analysis is computed in R with the [Rssa](https://cran.r-project.org/package=Rssa) package (`analysis/SSA.R`). Its results are embedded in `index.html`.

## How to read the dashboard

The page opens with a summary, then a tab bar for the SSA stages.

**Summary (top of the page)**
- The stripe band under the title: one stripe per month from Jul 2013 to Jun 2023, blue for the coolest months, sand for the middle, red for the warmest. Hover a stripe to read the month and its temperature.
- The figures row: **Observations**, **In-sample / out-of-sample**, **Window L / K**, **Out-of-sample MAPE**, **MAD (°C)**, **MSE**, **Trend energy (uncentered)**.
- **Actual, reconstruction, and 12-month forecast**: grey is the observed temperature, blue the SSA reconstruction, the dashed orange line the forecast.
- **Key findings**: the same points as above, computed from the embedded results.

**Tabs**

| Tab | What it shows |
| --- | --- |
| **1 Embedding** | **Actual data**, **Descriptive statistics and parameters**, and a corner of the **Trajectory (Hankel) matrix**. Highlighted cells show that every anti-diagonal holds the same value. |
| **2 SVD** | **Eigenvalue scree plot** (log scale with cumulative energy), **Eigenvalue table (48 components)**, **1D eigenvectors**, and **Paired 2D eigenvectors**. A pair that traces a circle or polygon is a periodic component. |
| **3 Grouping** | **W-correlation between groups**, **W-correlation of components 1–10** (darker blue = stronger correlation), and **Share of each group**. |
| **4 Diagonal averaging** | **Grouped components**, **Diagonal averaging vs actual**, **In-sample residuals**, and the **Full SSA results table** for all 120 months. |
| **Forecast** | **12-month forecast components**, the **Forecast** table, and the **LRF coefficients**. |
| **Accuracy** | **Actual vs forecast** for the 24 held-out months, **Out-of-sample residuals**, and **Monthly accuracy details** (residual and absolute percentage error per month). |

**Controls**
- The **sun / crescent** buttons (top right) switch between the white and the dark blue theme. The first visit follows the device setting.
- **ID / EN** (top right) switches the language. Both choices are remembered in the browser.
- **Show series** on each chart hides or shows individual lines or bars.
- **Component** (1D eigenvectors) and **Pair** (paired 2D eigenvectors) pick which eigenvectors to plot. The table under each chart follows the choice.
- Each tab has its own address (for example `#svd`), so a link can open a specific stage. Left and right arrow keys move between tabs.

## Run it locally

From the repository root:

```bash
python -m http.server 8000
```

Then open http://localhost:8000. Opening `index.html` directly also works because all results are inside the file. Chart.js and the Plus Jakarta Sans font load from a CDN, so the charts need an internet connection.

**Reproduce the analysis in R**

```r
install.packages("Rssa")
source("SSA.R")   # run from the repository root
```

`analysis/SSA.R` prints the eigenvalues, W-correlations, reconstruction, LRF coefficients, forecasts, and MAD / MSE / MAPE, and draws the actual, reconstruction and forecast plot.

## Repository structure

```
.
├── tests/check_site.py    # opens every page and tab in Chrome; runs on every push
├── index.html             # dashboard: HTML, CSS, JavaScript and the embedded results
├── SSA.R                  # SSA analysis in R (Rssa)
├── DataUdaraJakarta.csv   # monthly air temperature, Jul 2013 to Jun 2023
├── README.md              # English
├── README.id.md           # Bahasa Indonesia
├── CHANGELOG.md           # Change log (English)
└── CHANGELOG.id.md        # Change log (Bahasa Indonesia)
```

See [`docs/CHANGELOG.md`](docs/CHANGELOG.md) for the commit-by-commit change history.

The results live in a JavaScript object `D` inside `index.html`. Main fields: `x` (actual), `fit` (reconstruction), `fc` (forecast), `ev` (eigenvalues), `U` (eigenvectors), `lrr` (LRF coefficients), `wg` and `wi` (W-correlation matrices), `oos`, `oosf` and `res` (out-of-sample actual, forecast and residuals). To show new results, replace this object with new output from R. Each fit (96 or 120 months) stores coefficients a and matched observations x by group. The first forecast is Σg aᵍᵀxᵍ.

## Limitations

- The method was checked on one 24-month holdout window. The forecast sat above the actual values in that window, so the Jul 2023 to Jun 2024 forecast may also be on the high side.
- L = 48 was chosen as half of the in-sample length (L ≤ N/2). Other window lengths were not compared here.
- The dashboard needs an internet connection for Chart.js and the font.

## Technology

- HTML, CSS and JavaScript without a framework
- [Chart.js](https://www.chartjs.org/) 4.4.1
- R with [Rssa](https://cran.r-project.org/package=Rssa)
