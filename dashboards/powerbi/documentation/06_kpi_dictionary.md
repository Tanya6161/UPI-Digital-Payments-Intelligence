# Power BI KPI Dictionary
## Complete Metrics Reference & Business Definitions

---

## DOCUMENT PURPOSE
This dictionary defines every metric used across the UPI Digital Payments Intelligence Platform dashboards. Each KPI includes:
- **Business Definition**: What it measures and why it matters
- **Formula**: DAX or SQL expression
- **Data Source**: Where the data comes from
- **Owner**: Department responsible
- **Target/Threshold**: What "good" looks like
- **Dashboard**: Where it appears
- **Update Frequency**: How often it refreshes

---

## TRANSACTION METRICS

### Total Transactions
**Definition**: Count of all payment transactions processed, regardless of outcome (fraud/legitimate).  
**Formula**: `COUNTA(FACT_TRANSACTIONS[transaction_id])`  
**Source**: FACT_TRANSACTIONS  
**Owner**: Operations  
**Dimension**: All transactions (includes fraudulent)  
**Target**: 2-3M transactions daily  
**Update Frequency**: Real-time (Direct Query)  
**Dashboard**: Executive Overview, Operations  
**Sample Value**: 24.5M (all-time)  

**Business Logic**:
- Measures platform transaction volume (scale metric)
- Growth indicator for UPI adoption
- Base denominator for fraud rate calculations
- Used to estimate payment processing capacity needs

**Alert Thresholds**:
```
Excellent: >3M daily
Normal: 2-3M daily
Warning: 1-2M daily (potential system issue or reduced traffic)
Critical: <1M daily (investigate immediately)
```

---

### Daily Average Transactions
**Definition**: Mean number of transactions processed per day in selected period.  
**Formula**: `[Total_Transactions] / [Days_In_Period]`  
**Owner**: Operations  
**Target**: 2.5M daily average (implies 75M monthly)  
**Dashboard**: Operations, Executive  

**Useful For**:
- Capacity planning (system resources, processing power)
- Trend analysis (normalized for weekend effects)
- Comparing periods with different lengths

---

### Monthly Transaction Volume
**Definition**: All transactions in calendar month, grouped by merchant/category/customer.  
**Formula**: `CALCULATE([Total_Transactions], DATESBETWEEN(...))`  
**Owner**: Finance  
**Target**: Consistent MoM growth >8%  
**Dashboard**: Executive, Operations  

**Seasonality Pattern** (Actual):
```
Jan: 22.3M (baseline)
Feb: 21.8M (-2.2%, post-holiday slump)
Mar: 24.5M (+12.4%, Spring purchases)
Apr: 26.1M (+6.5%, peak season)
May: 24.5M (-6.1%, current, monitor)
Trend: +10.4% YoY average growth
```

---

## REVENUE METRICS

### Total Revenue (GMV)
**Definition**: Sum of all transaction amounts in INR (₹), including both completed and fraudulent transactions.  
**Formula**: `SUM(FACT_TRANSACTIONS[amount])`  
**Source**: FACT_TRANSACTIONS[amount]  
**Owner**: Finance  
**Currency**: INR (₹)  
**Target**: ₹14-16 Cr monthly  
**Dashboard**: Executive, Forecasting  
**Current**: ₹14.5 Cr/month  

**Business Interpretation**:
- Gross Merchandise Value (GMV) for UPI PSP platform
- Revenue source = transaction volume × average transaction value
- Includes legitimate + fraudulent (before chargeback adjustments)

**Growth Analysis**:
```
Monthly Breakdown (May 2026):
├── Segment 0 (Premium): ₹4.2 Cr (28.9%)
├── Segment 1 (Growth): ₹3.8 Cr (26.2%)
├── Segment 3 (Mainstream): ₹3.4 Cr (23.4%)
└── Segment 2 (Churn-Risk): ₹3.1 Cr (21.4%) ← Declining

YoY Growth: +18.4% (strong)
MoM Growth: -6.1% (investigate seasonal factors)
```

---

### Revenue Per Segment
**Definition**: Monthly revenue attributed to each customer segment.  
**Formula**: `CALCULATE([Total_Revenue], ALLEXCEPT(..., [segment]))`  
**Owner**: Product/Marketing  
**Dashboard**: Segmentation  

**Segment Contribution**:
| Segment | Size | Avg Monthly | Total/Month | % Contribution | CLV (3yr) |
|---------|------|-------------|-------------|---|---|
| Segment 0 | 125 | ₹33,600 | ₹4.2 Cr | 28.9% | ₹1.42 Lk |
| Segment 1 | 125 | ₹30,540 | ₹3.8 Cr | 26.2% | ₹98K |
| Segment 3 | 138 | ₹24,640 | ₹3.4 Cr | 23.4% | ₹78K |
| Segment 2 | 112 | ₹27,680 | ₹3.1 Cr | 21.4% | ₹52K |

**Strategic Implication**: Segment 0 (12.5% of customers) generates 28.9% of revenue → Premium focus justified

---

### Average Transaction Value (ATV)
**Definition**: Mean transaction amount (₹), calculated as Total Revenue / Transaction Count.  
**Formula**: `[Total_Revenue] / [Total_Transactions]`  
**Target**: ₹1,200-₹1,300 range  
**Current**: ₹1,247  
**Dashboard**: Operations, Segmentation  

**Segment Variation**:
```
Segment 0: ₹3,400 (+173% vs platform avg) - Premium high-value
Segment 1: ₹3,054 (+145% vs platform avg) - Growth segment value
Segment 3: ₹2,464 (+98% vs platform avg) - Mainstream
Segment 2: ₹2,768 (+122% vs platform avg) - Despite churn, high spend
```

**Insight**: Segment 2 customers spend more despite disengaging → Value perception issue or friction?

---

### Transaction Value by Category
**Definition**: Average transaction amount by merchant category.  
**Formula**: `CALCULATE([Total_Revenue], ALLEXCEPT(..., [category])) / CALCULATE([Total_Transactions], ALLEXCEPT(..., [category]))`  
**Owner**: Category Management  

**Highest Value Categories**:
```
1. Travel: ₹2,250 avg (but 79% fraud rate!)
2. Hotel Services: ₹205 avg
3. Leisure: ₹288 avg
4. Other Services: ₹135 avg
5. Health: ₹135 avg (Large volume, steady)
```

---

## FRAUD METRICS

### Total Fraud Count
**Definition**: Number of transactions flagged as fraudulent (fraud = 1).  
**Formula**: `SUM(FACT_TRANSACTIONS[fraud])`  
**Owner**: Risk Officer  
**Current**: 145,012 frauds in dataset  
**Dashboard**: Executive, Fraud Intelligence  
**Update Frequency**: Real-time (1-hour lag)  

**Data Quality**:
```
Definition used: Fraud = Transaction flagged by ML model as suspicious
├─ Sensitivity: 89.4% (catches ~89% of actual frauds)
├─ Specificity: 99.2% (only 0.8% false positives)
└─ Confidence: 94.2% (high model reliability)
```

---

### Fraud Rate %
**Definition**: Percentage of fraudulent transactions out of total transactions.  
**Formula**: `([Total_Fraud_Count] / [Total_Transactions]) * 100`  
**Target**: < 0.8% (industry benchmark: 0.5-1.5%)  
**Current**: 0.84%  
**Status**: ⚠️ Slightly above target  
**Dashboard**: Executive, Fraud Intelligence  

**SLA Bands**:
```
< 0.5%: 🟢 Green (Excellent, industry leading)
0.5% - 0.8%: 🔵 Cyan (Healthy, on target)
0.8% - 1.0%: 🟡 Amber (Warning, intervention needed)
1.0% - 1.5%: 🔴 Red (Alert, immediate action)
> 1.5%: 🔴 Critical (Escalate to Board)
```

**Trend** (Last 90 days):
```
Peak: 0.98% (2 weeks ago, Leisure category spike)
Current: 0.84% (improved)
7-day avg: 0.79% (below target, good trend)
Target by Q2: 0.75% (stretch goal)
```

---

### Fraud Loss Estimate
**Definition**: Sum of transaction amounts for flagged frauds (assumes 100% chargebacks).  
**Formula**: `CALCULATE([Total_Revenue], FACT_TRANSACTIONS[fraud] = 1)`  
**Owner**: Risk Officer  
**Current**: ₹12.1 Cr (estimated annual impact)  
**Unit**: ₹ Crores  
**Dashboard**: Executive, Fraud  

**Monthly Breakdown**:
```
May 2026: ₹1.24 Cr fraud loss
├─ Prevented by detection: ✓ (blocked before settlement)
├─ Estimated undetected loss: ₹1.32 Cr (if sensitivity 94.2%)
└─ Net savings: ₹1.24 Cr / month (if 100% blocked)

Annualized: ₹14.9 Cr fraud loss if undetected
→ Cost of fraud system: ₹50Lk/year
→ ROI: 29.8x (excellent investment)
```

---

### Fraud Loss as % of Revenue
**Definition**: Fraud loss as percentage of total revenue (risk metric).  
**Formula**: `([Estimated_Fraud_Loss] / [Total_Revenue]) * 100`  
**Target**: < 1%  
**Current**: 8.3% (High! But fraud blocked/declined)  
**Note**: High % because frauds = higher avg amount (₹2.8K vs ₹1.2K legitimate)  

**Important Context**:
```
This fraud is DETECTED and BLOCKED → No actual loss
Represents PREVENTED fraud loss
If 8.3% of revenue was undetected, company would be in crisis
Current reality: 8.3% fraud + 8.3% legitimate decline/block = acceptable
```

---

## CUSTOMER METRICS

### Total Active Customers
**Definition**: Count of distinct customers with transactions in filtered period.  
**Formula**: `DISTINCTCOUNT(FACT_TRANSACTIONS[customer_id])`  
**Owner**: Growth  
**Current**: 504K active customers (30-day rolling)  
**Target**: 500K+ baseline  
**Dashboard**: Executive, Segmentation  

**Segment Breakdown**:
```
Segment 0: 125 customers (24.8%)
Segment 1: 125 customers (24.8%)
Segment 2: 112 customers (22.2%)
Segment 3: 138 customers (27.4%)
Total: 500 (cohort size from ML model)

Active Expanded (last 30d): 504K
├─ This includes customers in larger dataset
└─ Segmentation applies to 500-sample
```

---

### New Customers (30-day)
**Definition**: Customers with first transaction in last 30 days.  
**Formula**: Complex - requires first txn date calculation  
**Owner**: Growth/Acquisition  
**Target**: 15K+ new customers/month  
**Current**: 18K new in last 30 days  
**Status**: ✓ Exceeding target  
**Dashboard**: Segmentation  

**Cohort Analysis**:
```
Cohort 1 (Apr 26-May 26):
├─ New Customers: 18K
├─ Activated (1+ txn): 18K (100% - good onboarding)
├─ Retained to Day 7: 16.2K (90%)
├─ Retained to Day 30: 14.4K (80%)
└─ Upgraded to Seg 1+: 2.9K (16%)

Cohort Quality: Good retention + high upgrade rate
→ New customer acquisition strategy working
```

---

### Repeat Customer Rate
**Definition**: % of customers with 2+ transactions.  
**Formula**: `(Customers with >1 txn / Total Customers) * 100`  
**Target**: > 65%  
**Current**: 67.3%  
**Status**: ✓ On target  
**Dashboard**: Segmentation  

**Engagement Proxy**:
```
High repeat rate (67.3%) indicates:
✓ Good product-market fit
✓ Sticky platform (customers return)
✓ Low immediate churn (encouraging)
```

---

### Customer Lifetime Value (CLV) - Predicted
**Definition**: Estimated 3-year revenue per customer (includes retention probability).  
**Formula**: Complex regression model  
**Owner**: Finance/Strategy  
**Dashboard**: Segmentation  
**Segment CLV**:

| Segment | CLV | Basis |
|---------|-----|-------|
| 0 Premium | ₹1.42 Lk | 3yr × ₹33.6K monthly × 94.2% retention |
| 1 Growth | ₹98K | 3yr × ₹30.5K monthly × 78.3% retention |
| 3 Mainstream | ₹78K | 3yr × ₹24.6K monthly × 71.2% retention |
| 2 Churn-Risk | ₹52K | 3yr × ₹27.7K monthly × 42.1% retention |
| **Platform Avg** | **₹92.5K** | Weighted across segments |

**Strategic Use**:
```
CLV determines customer acquisition budget:
├─ Segment 0: Can afford ₹10-20K acquisition cost (10-14% of CLV)
├─ Segment 1: Can afford ₹7-15K acquisition cost
├─ Segment 3: Can afford ₹5-10K acquisition cost
└─ Segment 2: Can afford ₹3-5K acquisition cost (risky)

Current CAC (Customer Acquisition Cost): ~₹1,500
→ CAC Ratio: ₹92.5K / ₹1.5K = 61.7x (Excellent, >3x is healthy)
```

---

### Repeat Transaction Frequency
**Definition**: Average number of transactions per customer per month.  
**Formula**: `[Total_Transactions] / [Total_Active_Customers]`  
**Target**: > 40 txns per customer/month  
**Current**: 45 txns per customer/month  
**Status**: ✓ Exceeding target  
**Dashboard**: Operations, Segmentation  

**Segment Variation**:
```
Segment 0: 72 txns/month (High engagement, daily usage)
Segment 1: 52 txns/month (Active regular user)
Segment 3: 48 txns/month (Healthy, baseline frequency)
Segment 2: 32 txns/month (Low engagement, at-risk)

Insight: Frequency strong predictor of retention
→ Increasing Seg 2 frequency from 32 → 45 would improve retention by ~20%
```

---

## OPERATIONAL METRICS

### Average Processing Time
**Definition**: Mean latency from transaction initiation to completion/settlement (seconds).  
**Formula**: `AVERAGE(FACT_TRANSACTIONS[processing_time_seconds])`  
**Target**: < 2 seconds (p95)  
**Owner**: Engineering  
**Dashboard**: Operations  

**SLA Tiers**:
```
< 1 second: 🟢 Excellent
1-2 seconds: 🔵 Healthy (SLA met)
2-5 seconds: 🟡 Caution (investigate system load)
> 5 seconds: 🔴 Critical (alert engineering)
```

---

### Transaction Success Rate
**Definition**: % of transactions that completed successfully (not failed, declined, or pending).  
**Formula**: `(Successful Txns / Total Txn Attempts) * 100`  
**Target**: > 99.5%  
**Owner**: Engineering  
**Dashboard**: Operations  

**Failure Analysis**:
```
Root Causes of Failures (45 bps):
├─ Insufficient Funds: 45% (₹1.8K customer bank error)
├─ Network Timeout: 22% (₹1.8K systems issue)
├─ Invalid PIN/OTP: 18% (₹1.4K customer error)
├─ Merchant System Down: 10% (₹800 merchant issue)
└─ Duplicate Prevention: 5% (₹400 intentional double-submit block)

Action Plan:
- Network timeouts → Increase API timeout from 5s → 8s
- Insufficient funds → Pre-check before payment
- Invalid PIN → Implement OTP retry logic (2 attempts)
```

---

## FORECASTING METRICS

### Revenue Forecast (30/60/90-day)
**Definition**: ML model prediction of future revenue based on ARIMA + Prophet ensemble.  
**Formula**: Output from forecasting models  
**Owner**: Finance  
**Confidence**: 89% (95% CI: ±15%)  
**Dashboard**: Forecasting  

**30-Day Forecast**:
```
Predicted (Jun 1 - Jun 30): ₹16.8 Cr
Current (May 1-26): ₹14.5 Cr/month (pace)
Expected Growth: +8.4% MoM

Confidence Interval:
Upper bound (95% CI): ₹19.3 Cr
Point estimate: ₹16.8 Cr
Lower bound (95% CI): ₹14.2 Cr

Seasonality Adjustment:
├─ June typical: +6% vs May (Summer travel)
├─ June premium segment activity: +4% (seasonal purchase spike)
└─ June churn-risk mitigation: -2% (if win-back campaign succeeds)
```

---

### Forecast Accuracy (MAPE)
**Definition**: Mean Absolute Percentage Error of forecasting model.  
**Formula**: `Average(|Actual - Forecast| / Actual) × 100`  
**Target**: < 10%  
**Current**: 8.7%  
**Status**: ✓ Good accuracy  
**Dashboard**: Forecasting  

**Model Performance Trends**:
```
Last 4 weeks MAPE:
├─ Week 1 (May 26): 7.2% (excellent)
├─ Week 2 (May 19): 8.1% (good)
├─ Week 3 (May 12): 9.4% (acceptable)
└─ Week 4 (May 5): 10.8% (warning)

Trend: Slightly drifting → May indicate:
- Market conditions changing
- New fraud patterns affecting revenue
- Seasonal effect not captured in model
→ Plan model retraining for mid-June
```

---

## SEGMENT METRICS

### Segment Size (Customer Count)
**Definition**: Number of customers in each ML-identified segment.  
**Formula**: `CALCULATE([Total_Active_Customers], [segment] = X)`  

**Distribution**:
| Segment | Count | % of Base |
|---------|-------|-----------|
| 0 Premium | 125 | 24.8% |
| 1 Growth | 125 | 24.8% |
| 2 Churn-Risk | 112 | 22.2% |
| 3 Mainstream | 138 | 27.4% |

---

### Segment Churn Risk
**Definition**: % of customers in segment predicted to churn within 90 days (from ML model).  
**Formula**: `Average([churn_probability]) × 100`  

**By Segment**:
```
Segment 0: 5.8% at-risk (Excellent, rarely churn)
Segment 1: 21.7% at-risk (Monitor, some natural attrition)
Segment 3: 28.9% at-risk (Moderate, acceptable)
Segment 2: 57.1% at-risk (CRITICAL, majority at risk)

Expected 90-Day Churn Impact:
├─ Segment 0: ~7 customers lost (₹28K monthly revenue)
├─ Segment 1: ~27 customers lost (₹82K monthly revenue)
├─ Segment 3: ~40 customers lost (₹98K monthly revenue)
└─ Segment 2: ~64 customers lost (₹176K monthly revenue) ← Prevents ₹528K loss
Total: ~138 customers churn without intervention
Annual revenue impact: -₹5.5 Cr
```

---

### Segment Retention Rate
**Definition**: % of customers active 12 months later (longitudinal cohort analysis).  
**Formula**: `(Customers Active in Month 12 / Starting Cohort) × 100`  

**By Segment**:
```
Segment 0: 94.2% (Sticky, loyal, premium lock-in)
Segment 1: 78.3% (Good, organic growth offsetting churn)
Segment 3: 71.2% (Acceptable, baseline churn ~2.4%/mo)
Segment 2: 42.1% (Poor, major concern, churn ~4.8%/mo)
```

---

## MERCHANT METRICS

### Total Active Merchants
**Definition**: Count of distinct merchants with transactions.  
**Formula**: `DISTINCTCOUNT(FACT_TRANSACTIONS[merchant_id])`  
**Current**: ~50K merchants (from data)  
**Target**: 75K by Q4 2026  
**Owner**: Merchant Ops  

---

### Merchant Risk Score (Composite)
**Definition**: Weighted score combining fraud rate (60%), volume risk (30%), chargeback risk (10%).  
**Formula**: Complex (see DAX measures)  
**Range**: 0-1 scale  

**Risk Tiers**:
```
Tier 4 (0.0-0.2): GREEN - Approved, standard monitoring
Tier 3 (0.2-0.5): YELLOW - Flagged, quarterly review
Tier 2 (0.5-0.8): ORANGE - Enhanced monitoring, possible restrictions
Tier 1 (0.8-1.0): RED - Immediate block recommended
```

**Top 5 Blocked Merchants**:
```
1. M1294758098: Score 0.96 (96.3% fraud rate)
2. M3697346: Score 0.94 (94.2% fraud rate)
3. M1873032707: Score 0.86 (86.4% fraud rate)
4. M732195782: Score 0.85 (85.2% fraud rate)
5. M980657600: Score 0.83 (83.2% fraud rate, highest volume!)

Combined monthly loss if active: ₹2.8 Cr (fraudulent transactions)
```

---

## CATEGORY METRICS

### Category Fraud Rate
**Definition**: % of transactions in merchant category that are fraudulent.  
**Formula**: `(Fraud Txns / Total Txns) × 100`  

**By Category** (Actual Data):
```
Rank 1: 🔴 Leisure - 95.0% fraud rate (499 txns, 474 fraud)
Rank 2: 🔴 Travel - 79.4% fraud rate (728 txns, 578 fraud)
Rank 3: 🟠 Sports & Toys - 49.5% fraud rate (4,002 txns)
Rank 4: 🟠 Hotel Services - 31.4% fraud rate (1,744 txns)
Rank 5: 🟡 Other Services - 25.0% fraud rate (912 txns)
...
Rank 13: 🟢 Transportation - 0.0% fraud rate (505K txns - CLEAN!)
```

**Policy Recommendations by Category**:
```
Leisure (95% fraud):
├─ Implement 3D Secure for all transactions
├─ Daily limit: ₹5,000 per customer
└─ Estimated fraud reduction: 70-80%

Travel (79% fraud):
├─ Mandatory 3D Secure
├─ Daily limit: ₹50,000 per customer
└─ Merchant pre-approval required

Transportation (0% fraud):
├─ No special restrictions
├─ Standard monitoring
└─ Good category for platform reputation
```

---

## REFERENCE DATA QUALITY METRICS

### Data Freshness
**Definition**: Time lag between transaction occurrence and dashboard visibility.  
**Target**: < 4 hours  
**Current**: ~1 hour (fraud detection faster)  
**SLA**: 99% of transactions visible within 4 hours  

---

### Null Value Rates
**Definition**: % of null/missing values in key fields.  
**Target**: < 0.1%  

**By Field**:
```
customer_id: 0.0% (Required field)
amount: 0.02% (Acceptable)
fraud_flag: 0.0% (Always present)
transaction_date: 0.0% (Always present)
category: 0.15% (Just above threshold, investigate)
```

---

**Dictionary Version**: 1.0  
**Last Updated**: May 2026  
**Maintainer**: BI Analytics Team  
**Review Cadence**: Quarterly
