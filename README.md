# Airbnb Market Intelligence (London & New York)

## Project Overview

Airbnb Market Intelligence is a technical assessment project for a Data Engineer Intern role. The project performs end-to-end data engineering and analytics on Inside Airbnb datasets for London and New York City, covering data ingestion, profiling, cleaning, feature engineering, star-schema modeling in DuckDB, exploratory data analysis (EDA), statistical testing, and an interactive Power BI dashboard for business insights.

## Objectives

- Data ingestion and storage of raw Inside Airbnb files for London and New York City.
- Data profiling and systematic cleaning including price normalization and missing-value handling.
- Feature engineering and occupancy/revenue estimation using calendar and listings data.
- Design and implement a star schema in DuckDB for analytical queries.
- Perform EDA and cross-city comparisons (London vs New York City).
- Conduct statistical hypothesis testing (e.g., Mann–Whitney U) to validate observed differences.
- Deliver an interactive Power BI dashboard that surfaces actionable insights for stakeholders.

## Dataset

Data source: Inside Airbnb (publicly available snapshots).

Files used (per city):
- `listings.csv.gz` — property metadata, room type, price, host info.
- `calendar.csv.gz` — daily availability and price calendar used to estimate occupancy.
- `reviews.csv.gz` — guest reviews used for sentiment and review-derived features.

Cities analyzed: London and New York City.

## Tech Stack

- Python (pandas, numpy, matplotlib, seaborn, scipy)
- DuckDB for analytical storage and star-schema modeling
- SQL for transformations and queries
- Power BI for interactive dashboarding
- Jupyter Notebooks for analysis, profiling, and documentation

## Project Architecture

Pipeline stages:

Data Ingestion → Profiling → Cleaning → Feature Engineering → Star Schema (DuckDB) → EDA → Statistical Analysis → Power BI Dashboard

Each stage is implemented in notebooks and lightweight scripts that build on DuckDB tables for reproducible analytics.

## Key Features & Highlights

- Robust data cleaning and price normalization across currencies and formats.
- Occupancy estimation derived from `calendar.csv.gz` to infer booking rates.
- Revenue estimation combining prices, room type, and estimated occupancy.
- Star schema design implemented in DuckDB for performant aggregations and joins.
- Hypothesis testing using non-parametric methods (Mann–Whitney U test) where distributions are non-normal.
- Cross-city comparison of pricing, occupancy, and revenue metrics (London vs NYC).
- Interactive Power BI dashboard summarizing KPIs and enabling drill-downs by neighborhood, room type, and host.

## Key Insights (summary)

- NYC shows higher median prices while London typically exhibits higher estimated occupancy.
- Entire-home listings generate the highest revenue per listing across both cities.
- Occupancy rate is the primary driver of revenue — small occupancy gains produce large revenue increases.
- Host concentration follows a power-law: a small share of hosts manage a disproportionate share of listings and revenue.

## Project Structure

Repository layout:

```
.
├─ README.md
├─ requirements.txt
├─ airbnb_analytics.duckdb
├─ notebooks/
│  ├─ 01_data_profiling.ipynb
│  ├─ 02_data_cleaning.ipynb
│  ├─ 03_data_modeling.ipynb
│  ├─ 04_EDA.ipynb
│  ├─ 05_statistical_analysis.ipynb
├─ data/
│  ├─ raw/                # raw downloads per city (listings, calendar, reviews)
│  └─ processed/          # cleaned CSVs and master datasets
├─ scripts/
│  └─ load_to_duckdb.py   # ingestion script
├─ sql/                   # SQL helpers and DDL for star schema
├─ dashboard/             # Power BI files and assets
└─ reports/
   └─ data_quality_report.md
```

## Assumptions & Engineering Decisions

A detailed assumptions and decision log is included in `ASSUMPTIONS_AND_DECISIONS.md`.

This document explains:
- Data handling choices
- Missing value strategies
- Occupancy estimation method
- Tool selection trade-offs
- Scope prioritization decisions

## How to Run the Project

1. Create and activate a Python virtual environment.

2. Install dependencies:

```bash
pip install -r requirements.txt
```

3. Prepare raw data: place each city's `listings.csv.gz`, `calendar.csv.gz`, and `reviews.csv.gz` under `data/raw/<city>/`.

4. Run the notebooks in order or execute the scripts:

- Open and run `notebooks/01_data_profiling.ipynb` to inspect raw data and generate a profiling summary.
- Run `notebooks/02_data_cleaning.ipynb` to create cleaned CSVs under `data/processed/`.
- Run `scripts/load_to_duckdb.py` or `notebooks/03_data_modeling.ipynb` to build the star schema in `airbnb_analytics.duckdb`.
- Run `notebooks/04_EDA.ipynb` and `notebooks/05_statistical_analysis.ipynb` to reproduce analyses and hypothesis tests.

5. Open the Power BI report in `dashboard/` to explore the interactive visualizations.

## Results Summary

This project implements an end-to-end analytics pipeline from raw Inside Airbnb downloads to a curated DuckDB star schema and an interactive Power BI dashboard. Analyses include occupancy and revenue estimation, cross-city comparisons (London vs NYC), and hypothesis testing to validate business-relevant differences.

## Future Improvements

- Add machine learning models for dynamic price prediction and demand forecasting.
- Perform NLP on `reviews.csv.gz` to quantify sentiment and extract host/performance signals.
- Deploy the pipeline to cloud infrastructure with incremental/streaming ingestion for near real-time analytics.
- Add automated tests, CI/CD, and data-quality monitoring with alerts.

## Author

Tharushi Navodya

- Email: tharumk007@gmail.com
- LinkedIn: https://www.linkedin.com/in/tharushi-navodya-514a8427a

---

For technical questions or to request a demo, contact the author.
