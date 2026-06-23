# Assumptions and Decisions Log

## Project Scope Decisions

### City Selection

**Decision:** Selected London and New York City.

**Reason:** These are two of the largest Airbnb markets with complete datasets and strong opportunities for cross-city comparison.

**Trade-off:** Less geographic coverage than analyzing multiple cities, but greater analytical depth.

---

### Data Storage

**Decision:** Used DuckDB as the analytical database.

**Reason:** Lightweight, serverless, easy integration with Python, and excellent performance for analytical workloads.

**Trade-off:** Not designed for multi-user production environments like PostgreSQL.

---

### Missing Value Handling

**Decision:** Imputed missing bedroom values and retained null review scores.

**Reason:** Bedrooms are required for derived metrics, while review score nulls may indicate listings without reviews and therefore contain meaningful information.

---

### Occupancy Estimation

**Decision:** Estimated occupancy using calendar availability data.

**Reason:** Actual booking data is not publicly available in the Inside Airbnb dataset.

**Trade-off:** Occupancy figures are estimates rather than confirmed booking rates.

---

### Dashboard Tool Selection

**Decision:** Used Microsoft Power BI.

**Reason:** Provides executive-level business intelligence visualizations and interactive analysis.

**Trade-off:** Dashboard requires Power BI Desktop to edit.

---

### Project Prioritization

**Decision:** Focused on Data Engineering, EDA, Statistical Analysis, and Business Intelligence.

**Reason:** These areas align most closely with the core requirements of the assessment and demonstrate end-to-end analytical capability.

**Trade-off:** Advanced machine learning, NLP, and cloud deployment sections were not implemented due to time constraints.
