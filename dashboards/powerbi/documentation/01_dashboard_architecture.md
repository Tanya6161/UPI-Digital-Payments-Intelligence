# UPI Digital Payments Intelligence Platform
## Power BI Dashboard Architecture

---

## 1. DASHBOARD ECOSYSTEM OVERVIEW

### Strategic Objective
Transform NeoBank India's raw transaction, fraud, and customer data into actionable business intelligence for C-suite decision-making and operational risk management.

### Business Context
- **Target Audience**: CFO, Chief Risk Officer, Head of Operations, Product Managers
- **Decision Scope**: UPI PSP platform launch readiness, fraud risk mitigation, customer lifetime value optimization
- **Reporting Cadence**: Daily (fraud), Weekly (operations), Monthly (strategic)
- **Data Latency**: Real-time transaction ingestion → 4-hour reporting lag

---

## 2. DASHBOARD TAXONOMY & GOVERNANCE

### Reporting Layer Architecture

```
┌─────────────────────────────────────────────────────────────┐
│           EXECUTIVE DASHBOARDS (C-Suite)                     │
│  • Executive Overview (KPI Scorecard)                        │
│  • Strategic Business Insights & Recommendations             │
└────────────────────┬────────────────────────────────────────┘
                     │
┌────────────────────┴────────────────────────────────────────┐
│       OPERATIONAL DASHBOARDS (Department Heads)              │
│  • UPI Transaction Intelligence (Ops Mgmt)                  │
│  • Fraud Detection Intelligence (Risk/Compliance)           │
│  • Customer Segmentation Analytics (Product/Marketing)      │
│  • Forecasting & Predictive Analytics (Finance)             │
└────────────────────┬────────────────────────────────────────┘
                     │
┌────────────────────┴────────────────────────────────────────┐
│    ANALYTICAL DASHBOARDS (Analyst/Engineer Community)        │
│  • Operational KPI Monitoring (Detailed Metrics)            │
│  • Data Quality & Model Performance Tracking                │
└─────────────────────────────────────────────────────────────┘
```

---

## 3. CORE DATA MODEL RELATIONSHIPS

### Star Schema Design

```
                         ┌──────────────────┐
                         │  DIM_CUSTOMERS   │
                         │  (Segmentation)  │
                         └────────┬─────────┘
                                  │
        ┌─────────────────────────┼─────────────────────────┐
        │                         │                         │
┌───────▼───────┐    ┌────────────▼────────────┐    ┌──────▼──────────┐
│ FACT_FRAUD    │    │ FACT_TRANSACTIONS      │    │ FACT_FORECAST   │
│ Detection     │    │ (Core Business Events) │    │ (Predictive)    │
│ Events        │    └────────────┬────────────┘    └──────┬──────────┘
└───────┬───────┘                 │                        │
        │          ┌──────────────┼──────────────┐         │
        │          │              │              │         │
   ┌────▼──────┐  │   ┌──────────▼─────────┐    │    ┌────▼──────┐
   │DIM_MERCHANT│  │   │  DIM_TIME         │    │    │DIM_FORECAST│
   │(Risk Mgmt) │  │   │  (Temporal)       │    │    │(Time)      │
   └────────────┘  │   └───────────────────┘    │    └────────────┘
                   │                            │
                   │   ┌──────────────┐         │
                   └───┤ DIM_CATEGORY │─────────┘
                       │ (Business)   │
                       └──────────────┘
```

### Table Relationships & Cardinality

| Fact Table | Dimension | Relationship | Cardinality | Join Key |
|---|---|---|---|---|
| FACT_TRANSACTIONS | DIM_CUSTOMERS | Active | Many-to-One | customer_id |
| FACT_TRANSACTIONS | DIM_MERCHANT | Active | Many-to-One | merchant_id |
| FACT_TRANSACTIONS | DIM_TIME | Active | Many-to-One | transaction_date |
| FACT_TRANSACTIONS | DIM_CATEGORY | Active | Many-to-One | category_id |
| FACT_FRAUD | DIM_CUSTOMERS | Active | Many-to-One | customer_id |
| FACT_FRAUD | DIM_MERCHANT | Active | Many-to-One | merchant_id |
| FACT_FRAUD | DIM_TIME | Active | Many-to-One | fraud_detection_date |
| DIM_CUSTOMERS | FACT_SEGMENTATION | Inactive | One-to-Many | customer_id |

---

## 4. DIMENSIONAL HIERARCHIES

### TIME Dimension Hierarchy
```
Year → Quarter → Month → Week → Day → Hour
```

### CUSTOMER Dimension Hierarchy
```
Segment Cluster → Customer Tier → Age Group → Gender → Geography
```

### MERCHANT Dimension Hierarchy
```
Risk Tier → Merchant Category → Sub-Category → Merchant Name
```

### CATEGORY Dimension Hierarchy
```
Business Segment → Category → Sub-Category
```

---

## 5. DASHBOARD PAGE SPECIFICATIONS

### Page 1: Executive Overview (CEO/CFO Dashboard)
- **Refresh Cadence**: Daily 06:00 AM IST
- **Audience**: C-Suite executives, Board members
- **Goal**: 30-second health check of payment platform
- **Primary KPIs**: Total Revenue, Transaction Growth, Fraud Rate, Customer Health Score

### Page 2: UPI Transaction Intelligence (Operations)
- **Refresh Cadence**: Real-time (15-min intervals)
- **Audience**: Head of Operations, Transaction processing team
- **Goal**: Operational efficiency monitoring and anomaly detection
- **Primary KPIs**: Transaction Volume, Avg Processing Time, Geographic Distribution, Category Performance

### Page 3: Forecasting & Predictive Analytics (Finance)
- **Refresh Cadence**: Weekly (Monday 08:00 AM IST)
- **Audience**: Finance director, business planning team
- **Goal**: Revenue forecasting and capacity planning
- **Primary KPIs**: Revenue Forecast, Forecast Accuracy, Trend Analysis, Seasonality Patterns

### Page 4: Fraud Detection Intelligence (Risk/Compliance)
- **Refresh Cadence**: Real-time (10-min intervals)
- **Audience**: Chief Risk Officer, Fraud analysts, Compliance team
- **Goal**: Real-time fraud monitoring and investigation support
- **Primary KPIs**: Fraud Rate, High-Risk Merchants, Flagged Transactions, Model Confidence

### Page 5: Customer Segmentation Analytics (Product/Marketing)
- **Refresh Cadence**: Weekly (Sunday 10:00 PM IST)
- **Audience**: Chief Product Officer, Marketing Manager, Growth team
- **Goal**: Customer cohort analysis and targeting strategy
- **Primary KPIs**: Segment Size, LTV by Segment, Churn Risk, Engagement Score

### Page 6: Operational KPI Monitoring (Analytics Team)
- **Refresh Cadence**: Daily (12:00 AM & 12:00 PM IST)
- **Audience**: Data analysts, business intelligence team
- **Goal**: Detailed metric tracking and data quality monitoring
- **Primary KPIs**: All operational metrics, Data freshness, ETL status

### Page 7: Strategic Business Insights & Recommendations (Executive Summary)
- **Refresh Cadence**: Weekly (Monday 09:00 AM IST)
- **Audience**: Executive team, Strategic planning committee
- **Goal**: Actionable insights and strategic recommendations
- **Primary KPIs**: Growth drivers, Risk indicators, Opportunities

---

## 6. DATA QUALITY & GOVERNANCE FRAMEWORK

### Fact Table Completeness
```
FACT_TRANSACTIONS
├── Expected Daily Volume: 2-3M records
├── SLA Completeness: 99.5%
├── Quality Checks:
│   ├── NULL value ratio < 0.1%
│   ├── Transaction amount range validation (₹1-₹100,000)
│   └── Customer-Merchant pair validation

FACT_FRAUD
├── Expected Daily Volume: 5K-10K flagged records
├── SLA Completeness: 99.8%
├── Quality Checks:
│   ├── Fraud score range (0-1)
│   ├── Detection latency < 60 seconds
│   └── Model confidence validation
```

### Dimension Table SCD Type
- **DIM_CUSTOMERS**: Type 2 (Historical tracking of segment changes)
- **DIM_MERCHANT**: Type 2 (Risk tier changes tracked)
- **DIM_TIME**: Type 1 (Static reference, never changes)
- **DIM_CATEGORY**: Type 1 (Static business categories)

---

## 7. SECURITY & ROW-LEVEL SECURITY (RLS)

### RLS Implementation Strategy

```
Role-Based Access Control:
├── CEO/CFO
│   └── View: All dashboards, all data
├── Chief Risk Officer
│   └── View: Fraud dashboards, merchant risk only
├── Head of Operations
│   └── View: Transaction, KPI, operational data
├── Regional Managers
│   └── View: Only assigned region data (RLS filter on geography)
└── Team Leads
    └── View: Team-assigned merchants and transactions
```

### Sensitive Data Handling
- **Customer PII**: Masked in reports (first 4 digits of customer ID only)
- **Merchant Details**: Only merchant risk scores visible (actual name restricted to Risk team)
- **Transaction Amounts**: Aggregated only (never row-level detail)
- **Geographic Data**: Pincode-level granularity max

---

## 8. PERFORMANCE OPTIMIZATION STRATEGY

### Direct Query vs Import Mode Selection

| Data Source | Size | Update Frequency | Mode | Justification |
|---|---|---|---|---|
| FACT_TRANSACTIONS | 2-3M daily | Real-time | Direct Query | Massive volume, real-time requirement |
| FACT_FRAUD | 5-10K daily | Real-time | Direct Query | High velocity, low latency requirement |
| DIM_CUSTOMERS | 500K | Daily | Import + Refresh | Moderate size, daily updates sufficient |
| DIM_MERCHANT | 50K | Weekly | Import | Small, stable dimension |
| FACT_SEGMENTATION | 500K | Weekly | Import | Customer clusters stable weekly |

### Aggregation Strategy
```
Create Pre-Aggregated Tables in Data Warehouse:
├── agg_fraud_by_merchant_daily (50K rows)
├── agg_transactions_by_category_hourly (500 rows)
├── agg_customer_segment_metrics_daily (4 clusters)
└── agg_forecast_confidence_daily (30 days)

Result: 80% dashboard query time reduction
```

### Query Optimization Techniques
1. **Aggregation Tables**: Pre-compute merchant fraud rates daily
2. **Indexed Columns**: Index on (customer_id, transaction_date), (merchant_id, fraud_flag)
3. **Materialized Views**: fraud_summary_v, merchant_risk_summary_v
4. **Partitioning**: Partition FACT_TRANSACTIONS by transaction_date (monthly)
5. **Compression**: Enable column-level compression for large fact tables

---

## 9. DASHBOARD INTERACTIVITY & NAVIGATION

### Cross-Dashboard Navigation Strategy

```
Executive Overview
    ├─> Click "High Risk Merchants" → Fraud Intelligence Dashboard
    ├─> Click "Segment Performance" → Segmentation Analytics Dashboard
    ├─> Click "Revenue Trend" → Forecasting Dashboard
    └─> Click "Transaction Volume" → Operations Dashboard

Fraud Intelligence Dashboard
    ├─> Drill through merchant → Merchant Risk Detail (Separate Report)
    ├─> Click date → Transaction-level investigation view
    └─> Anomaly detection → Recommend review list
```

### Slicer Strategy (Context Filters)

| Dashboard | Required Slicers | Optional Slicers | Default Filter |
|---|---|---|---|
| Executive | Date Range, Segment | Region | Last 30 days, All segments |
| Operations | Date Range, Category | Merchant | Last 7 days, All categories |
| Fraud | Date Range, Risk Level | Merchant, Customer | Last 24 hours, High risk only |
| Forecasting | Forecast Period, Model | - | Next 90 days |
| Segmentation | Segment, Date Range | - | All segments, Last 6 months |

---

## 10. BUSINESS METRICS HIERARCHY (WHAT TO MEASURE)

### Tier 1 Metrics (Executive View)
- **Total Transaction Volume**: All payments processed
- **Total Transaction Value**: Gross merchandise value
- **Fraud Rate %**: (Fraudulent / Total) × 100
- **Customer Count**: Active unique customers

### Tier 2 Metrics (Departmental)
- **MoM Growth %**: Month-over-month transaction growth
- **Category Performance**: Top/bottom categories by fraud and volume
- **Segment Contribution**: Revenue by customer segment
- **Forecast Accuracy**: MAPE of revenue forecast

### Tier 3 Metrics (Detailed Analytics)
- **Merchant Risk Score**: Fraud propensity by merchant
- **Customer Lifetime Value**: Predicted CLV by segment
- **Churn Risk**: Propensity to stop using platform
- **High-Value Transaction Ratio**: Txns > ₹10,000 as % of total

---

## 11. DEPLOYMENT CHECKLIST

### Pre-Launch Validation
- [ ] All DAX measures validated against SQL source truth
- [ ] RLS policies tested with sample users
- [ ] Performance benchmarks meet <2s query response time
- [ ] Mobile responsiveness verified on iOS/Android
- [ ] Data freshness SLAs documented
- [ ] Disaster recovery plan documented
- [ ] User training materials prepared
- [ ] Stakeholder sign-off obtained

### Post-Launch Support
- [ ] Monitor report usage patterns (which pages used most)
- [ ] Track query performance metrics weekly
- [ ] Collect stakeholder feedback monthly
- [ ] Plan quarterly updates based on new business requirements

---

## 12. EXPECTED IMPACT & SUCCESS METRICS

### Business Outcomes
| Metric | Target | Timeline |
|---|---|---|
| Fraud Detection Time | <5 minutes (vs. 2+ hours manual) | 30 days |
| Decision Velocity | 70% of decisions data-driven | 90 days |
| Risk Mitigation | 30% reduction in fraud loss | 180 days |
| Operational Efficiency | 50% reduction in manual reporting | 60 days |

### Technical Outcomes
| Metric | Target | Rationale |
|---|---|---|
| Dashboard Load Time | <2 seconds p95 | Executive experience |
| Data Freshness | <1 hour lag | Operational relevance |
| System Uptime | 99.5% | Business continuity |
| User Adoption | 85% of stakeholders | Utility validation |

---

**Document Version**: 1.0  
**Last Updated**: May 2026  
**Next Review**: August 2026  
**Owner**: Business Intelligence Team
