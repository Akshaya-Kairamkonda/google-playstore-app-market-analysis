# Google Play Store App Market Analysis

*Which app categories are crowded, and which ones actually get users?*

End-to-end analysis of 9,659 unique Google Play Store apps using **Python, MySQL, and Power BI**, comparing app supply, installs, and free vs paid performance across categories.

![Dashboard](dashboard_screenshot.png)

## Key Findings

1. **Crowded is not the same as popular.** Family has the most apps (1,875, about 19% of the market) but ranks only 4th in total installs (about 6.2bn). Game leads with about 13.5bn installs, followed by Communication (about 11.0bn).
2. **Communication apps get the most users per app.** Communication averages about 35M installs per app (315 apps), roughly 10x Family's average of about 3.3M. Ratings are similar across categories (about 4.0 to 4.3), so quality does not explain the gap.
3. **Free apps dominate.** Free apps are 92.2% of the market (8,904 apps) and paid apps are 7.8% (754 apps). The median free app has 100,000 installs versus 1,000 for the median paid app. Paid apps are rated slightly higher (median 4.4 vs 4.3), but this does not show that paid apps are better, since they have far fewer ratings.

![Apps vs installs](chart1_apps_vs_installs.png)

## Tools

| Tool | Used for |
|---|---|
| Python (pandas, NumPy, Matplotlib) | Data cleaning, EDA, charts |
| MySQL Workbench | Loading the cleaned data and answering the same questions in SQL |
| Power BI | Interactive dashboard with KPIs, charts, and slicers |

## Dataset

[Google Play Store Apps](https://www.kaggle.com/datasets/lava18/google-play-store-apps) by Lavanya Gupta (Kaggle). 10,841 rows and 13 columns in the raw file, with app updates from 2010 to August 2018.

## Data Cleaning (Python)

- Removed 1 malformed row where values had shifted into the wrong columns.
- Removed 483 exact duplicate rows.
- `Installs`: removed `+` and `,`, converted to integer.
- `Price`: removed `$`, converted to float.
- `Reviews`: converted to integer.
- `Size`: converted KB to MB, and set "Varies with device" to empty (1,228 apps) instead of 0.
- `Last Updated`: converted to a date.
- Kept one row per app name (the row with the most reviews), giving **9,659 unique apps**.
- Left 1,463 missing ratings empty instead of filling them with the mean, to avoid inventing data.

## SQL Analysis

The cleaned data was loaded into a MySQL table (`playstore_load.sql`), and the same questions were answered in SQL (`playstore_queries.sql`):

- Apps per category (`GROUP BY`, `ORDER BY`)
- Total installs per category (`SUM`)
- Installs per app, only for categories with 100+ apps (`HAVING`)
- Free vs paid comparison (`AVG`, `COUNT`)

The SQL results match the Python results exactly, which validated the analysis in two tools.

## Power BI Dashboard

`playstore_dashboard.pbix` contains:

- KPI cards: Total Apps, Total Installs, Average Rating
- Top 10 categories by number of apps
- Installs per app (categories with 100+ apps)
- Top 10 categories by total installs
- Free vs paid donut chart
- Slicers for Type and Category

## Limitations

- `Installs` are lower-bound ranges (for example "10,000+" is stored as 10,000), so install totals are approximate.
- Ratings are missing for 1,463 apps and were excluded from rating averages.
- The data is a snapshot that ends in August 2018, so it may not reflect today's market.

## Files

| File | Description |
|---|---|
| `playstore_clean.csv` | Cleaned dataset (9,659 apps) |
| `playstore_load.sql` | Creates and loads the MySQL table |
| `playstore_queries.sql` | SQL analysis queries |
| `playstore_dashboard.pbix` | Power BI dashboard |
| `dashboard_screenshot.png` | Dashboard preview |
| `chart1_apps_vs_installs.png` | Apps vs installs chart |
