# System Architecture

## Enterprise Analytics Flow

```text
DATA SOURCES
     ↓
RAW DATA LAYER
     ↓
BRONZE LAYER
     ↓
SILVER LAYER
     ↓
GOLD LAYER
     ↓
SQL ANALYTICS
     ↓
PYTHON ANALYTICS
     ↓
POWER BI DASHBOARDS
```

---

# Architecture Layers

## Bronze Layer
Stores raw ingested datasets.

## Silver Layer
Stores cleaned and standardized datasets.

## Gold Layer
Stores business-ready analytical models.

---

# Technology Stack

| Layer | Technology |
|---|---|
| Storage | PostgreSQL |
| ETL | Python |
| Analytics | SQL |
| Visualization | Power BI |
| ML | scikit-learn |
| Forecasting | Prophet |

---

# Core Components

1. Data Ingestion
2. Data Validation
3. Data Transformation
4. Analytical Modeling
5. Fraud Intelligence
6. Executive Reporting