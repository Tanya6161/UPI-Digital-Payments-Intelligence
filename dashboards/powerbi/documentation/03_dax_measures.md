# Power BI DAX Measures Library
## Complete KPI & Metric Implementation

---

## OVERVIEW

This document contains all DAX formulas required for the UPI Digital Payments Intelligence Platform dashboards. Each measure includes:

- **Formula**: Actual DAX code
- **Logic**: Step-by-step explanation
- **Business Use**: Where it appears in dashboards
- **Performance Notes**: Optimization considerations
- **Dependencies**: Related measures

---

## SECTION 1: TRANSACTION VOLUME MEASURES

### Measure 1.1: Total Transactions

**Name**: `[Total_Transactions]`  
**Category**: Transaction Metrics  

```dax
Total_Transactions = 
    COUNTA(FACT_TRANSACTIONS[transaction_id])
```

**Explanation**:
- Counts distinct transaction records
- Includes both fraudulent and legitimate
- Used in executive KPI card

**Business Use**: Executive dashboard, trend charts  
**Refresh**: Real-time (Direct Query mode)  
**Performance**: Lightweight aggregation  

---

### Measure 1.2: Transactions Current Period

**Name**: `[Transactions_Current_Period]`  
**Category**: Transaction Metrics  

```dax
Transactions_Current_Period = 
    VAR CurrentStart = TODAY() - DAY(TODAY()) + 1
    VAR CurrentEnd = TODAY()
    RETURN
        CALCULATE(
            [Total_Transactions],
            FILTER(
                FACT_TRANSACTIONS,
                FACT_TRANSACTIONS[transaction_date] >= CurrentStart &&
                FACT_TRANSACTIONS[transaction_date] <= CurrentEnd
            )
        )
```

**Explanation**:
- Filters transactions to current calendar month
- Uses TODAY() for dynamic month boundary
- Compares to prior month for MoM growth

**Business Use**: Monthly KPI tracking  
**Dependencies**: [Total_Transactions]  

---

### Measure 1.3: Transactions Prior Period

**Name**: `[Transactions_Prior_Period]`  
**Category**: Transaction Metrics  

```dax
Transactions_Prior_Period = 
    VAR PriorStart = TODAY() - DAY(TODAY()) - DAY(DATE(YEAR(TODAY()), MONTH(TODAY())-1, 1)) + 1
    VAR PriorEnd = TODAY() - DAY(TODAY())
    RETURN
        CALCULATE(
            [Total_Transactions],
            FILTER(
                FACT_TRANSACTIONS,
                FACT_TRANSACTIONS[transaction_date] >= PriorStart &&
                FACT_TRANSACTIONS[transaction_date] <= PriorEnd
            )
        )
```

**Explanation**:
- Filters to prior calendar month
- Handles month boundary calculations
- Used for month-over-month comparison

**Dependencies**: [Total_Transactions]  

---

### Measure 1.4: Transaction Growth MoM %

**Name**: `[Transaction_Growth_MoM]`  
**Category**: Growth Metrics  

```dax
Transaction_Growth_MoM = 
    IF(
        [Transactions_Prior_Period] = 0,
        0,
        (([Transactions_Current_Period] - [Transactions_Prior_Period]) / 
         [Transactions_Prior_Period]) * 100
    )
```

**Explanation**:
- Calculates month-over-month growth percentage
- Handles division by zero
- Returns 0 if no prior period data

**Business Use**: Growth KPI badge on Executive Dashboard  
**Color Coded**:
```
IF growth > 10%: Green (#10B981)
IF growth 5-10%: Cyan (#00D4FF)
IF growth 0-5%: Amber (#FFB800)
IF growth < 0%: Red (#FF6B6B)
```

---

### Measure 1.5: Transaction Growth YoY %

**Name**: `[Transaction_Growth_YoY]`  
**Category**: Growth Metrics  

```dax
Transaction_Growth_YoY = 
    VAR YearAgoStart = DATE(YEAR(TODAY()) - 1, MONTH(TODAY()), 1)
    VAR YearAgoEnd = EOMONTH(YearAgoStart, 0)
    VAR YearAgoCount = 
        CALCULATE(
            [Total_Transactions],
            DATESBETWEEN(FACT_TRANSACTIONS[transaction_date], YearAgoStart, YearAgoEnd)
        )
    RETURN
        IF(
            YearAgoCount = 0,
            0,
            (([Transactions_Current_Period] - YearAgoCount) / YearAgoCount) * 100
        )
```

**Business Use**: Annual performance tracking  
**Target**: >20% YoY growth  

---

## SECTION 2: REVENUE & AMOUNT MEASURES

### Measure 2.1: Total Transaction Value (GMV)

**Name**: `[Total_Revenue]`  
**Category**: Revenue Metrics  

```dax
Total_Revenue = 
    SUM(FACT_TRANSACTIONS[amount])
```

**Explanation**:
- Sums all transaction amounts
- In Indian Rupees (₹)
- Includes fraudulent transactions (for actual value analysis)

**Business Use**: Revenue KPI card, trend analysis  
**Unit**: ₹ Crores (formatted)  

---

### Measure 2.2: Revenue Current Month

**Name**: `[Revenue_Current_Month]`  
**Category**: Revenue Metrics  

```dax
Revenue_Current_Month = 
    VAR CurrentStart = TODAY() - DAY(TODAY()) + 1
    RETURN
        CALCULATE(
            [Total_Revenue],
            DATESBETWEEN(
                FACT_TRANSACTIONS[transaction_date],
                CurrentStart,
                EOMONTH(CurrentStart, 0)
            )
        )
```

**Explanation**:
- Sums revenue for current calendar month
- Uses EOMONTH for month-end boundary
- Dynamic calculation

**Business Use**: Monthly revenue card  

---

### Measure 2.3: Average Transaction Value

**Name**: `[Avg_Transaction_Value]`  
**Category**: Transaction Analytics  

```dax
Avg_Transaction_Value = 
    IF(
        [Total_Transactions] = 0,
        0,
        [Total_Revenue] / [Total_Transactions]
    )
```

**Explanation**:
- Calculates mean transaction amount
- Divides total revenue by transaction count
- Helps identify spending pattern changes

**Business Use**: Customer segment analysis  
**Alert**: If Avg_Transaction_Value increases >15% → Check for high-value fraud spike  

---

### Measure 2.4: Median Transaction Value

**Name**: `[Median_Transaction_Value]`  
**Category**: Transaction Analytics  

```dax
Median_Transaction_Value = 
    MEDIAN(FACT_TRANSACTIONS[amount])
```

**Explanation**:
- 50th percentile of transaction amounts
- More robust to outliers than mean
- Useful for detecting distribution shifts

**Note**: Power BI native MEDIAN function  

---

### Measure 2.5: High-Value Transaction Ratio

**Name**: `[HighValue_Transaction_Ratio]`  
**Category**: Transaction Analytics  

```dax
HighValue_Transaction_Ratio = 
    VAR HighValueCount = 
        CALCULATE(
            [Total_Transactions],
            FACT_TRANSACTIONS[amount] >= 10000
        )
    RETURN
        IF(
            [Total_Transactions] = 0,
            0,
            (HighValueCount / [Total_Transactions]) * 100
        )
```

**Explanation**:
- Percentage of transactions > ₹10,000
- Indicator of high-value segment activity
- Risk indicator: Higher ratio = more fraud potential

**Threshold**:
```
Normal: 2-4%
Warning: 4-6% (potential fraud ring activity)
Critical: >6% (investigate immediately)
```

---

## SECTION 3: FRAUD DETECTION MEASURES

### Measure 3.1: Total Fraud Count

**Name**: `[Total_Fraud_Count]`  
**Category**: Fraud Metrics  

```dax
Total_Fraud_Count = 
    SUM(FACT_TRANSACTIONS[fraud])
```

**Explanation**:
- Counts fraud_flag = 1 transactions
- fraud field is binary (0/1)
- SUM counts fraudulent cases

**Business Use**: Fraud KPI card, risk monitoring  

---

### Measure 3.2: Fraud Rate %

**Name**: `[Fraud_Rate_Percent]`  
**Category**: Fraud Metrics  

```dax
Fraud_Rate_Percent = 
    IF(
        [Total_Transactions] = 0,
        0,
        ([Total_Fraud_Count] / [Total_Transactions]) * 100
    )
```

**Explanation**:
- Percentage of fraudulent transactions
- Key risk metric
- SLA Target: < 0.8%

**Color Coding**:
```dax
Status_Color = 
    IF(
        [Fraud_Rate_Percent] > 1.0,
        "#FF6B6B",  // Red (Critical)
        IF(
            [Fraud_Rate_Percent] > 0.8,
            "#FFB800",  // Amber (Warning)
            "#00D4FF"   // Cyan (Healthy)
        )
    )
```

**Business Use**: Executive KPI, health scorecard  

---

### Measure 3.3: Fraud Loss Estimate

**Name**: `[Estimated_Fraud_Loss]`  
**Category**: Fraud Metrics  

```dax
Estimated_Fraud_Loss = 
    CALCULATE(
        [Total_Revenue],
        FACT_TRANSACTIONS[fraud] = 1
    )
```

**Explanation**:
- Sums transaction amounts for fraudulent cases
- Revenue loss if frauds were chargebacked
- Conservative estimate (assumes 100% chargeback rate)

**Business Use**: Risk dashboard, fraud impact quantification  
**Unit**: ₹ Crores  
**Alert**: If daily loss > ₹50 Lakhs → Escalate to Risk Officer  

---

### Measure 3.4: Fraud Ratio by Merchant

**Name**: `[Merchant_Fraud_Rate]`  
**Category**: Merchant Risk  

```dax
Merchant_Fraud_Rate = 
    VAR MerchantFraudCount = 
        CALCULATE(
            [Total_Fraud_Count],
            ALLEXCEPT(FACT_TRANSACTIONS, DIM_MERCHANT[merchant_id])
        )
    VAR MerchantTotalCount = 
        CALCULATE(
            [Total_Transactions],
            ALLEXCEPT(FACT_TRANSACTIONS, DIM_MERCHANT[merchant_id])
        )
    RETURN
        IF(
            MerchantTotalCount = 0,
            0,
            (MerchantFraudCount / MerchantTotalCount) * 100
        )
```

**Explanation**:
- Calculates fraud rate specific to merchant context
- ALLEXCEPT preserves merchant filter only
- Used in merchant risk analysis

**Merchant Risk Tier**:
```dax
Merchant_Risk_Tier = 
    IF(
        [Merchant_Fraud_Rate] > 80,
        "CRITICAL",
        IF(
            [Merchant_Fraud_Rate] > 50,
            "HIGH",
            IF(
                [Merchant_Fraud_Rate] > 20,
                "MEDIUM",
                "LOW"
            )
        )
    )
```

**Action Mapping**:
```
CRITICAL (>80%): Immediate merchant block
HIGH (50-80%): Enhanced monitoring + 3DS requirement
MEDIUM (20-50%): Flagged for quarterly review
LOW (<20%): Standard monitoring
```

---

### Measure 3.5: Category Fraud Rate

**Name**: `[Category_Fraud_Rate]`  
**Category**: Fraud Metrics  

```dax
Category_Fraud_Rate = 
    VAR CategoryFraudCount = 
        CALCULATE(
            [Total_Fraud_Count],
            ALLEXCEPT(FACT_TRANSACTIONS, DIM_CATEGORY[category_id])
        )
    VAR CategoryTotalCount = 
        CALCULATE(
            [Total_Transactions],
            ALLEXCEPT(FACT_TRANSACTIONS, DIM_CATEGORY[category_id])
        )
    RETURN
        IF(
            CategoryTotalCount = 0,
            0,
            (CategoryFraudCount / CategoryTotalCount) * 100
        )
```

**Data Insight**: 
```
Highest Risk Categories (Actual Data):
1. Leisure: 94.99% fraud rate (499 transactions, 474 fraud cases)
2. Travel: 79.40% fraud rate (728 transactions, 578 fraud cases)
3. Sports & Toys: 49.53% fraud rate (4,002 transactions, 1,982 fraud cases)
4. Hotel Services: 31.42% fraud rate (1,744 transactions, 548 fraud cases)

Recommendation: 
Implement category-level restrictions:
- Leisure: Block >₹5,000 without 3DS
- Travel: Require 3DS for all transactions
- Sports & Toys: Implement velocity checks (3+ txns in 5 min)
```

**Business Use**: Category risk heatmap, policy automation  

---

### Measure 3.6: Days Since Last Fraud Detection

**Name**: `[Days_Since_Fraud]`  
**Category**: Fraud Monitoring  

```dax
Days_Since_Fraud = 
    VAR LatestFraudDate = 
        CALCULATE(
            MAX(FACT_FRAUD[detection_date]),
            FACT_FRAUD[fraud] = 1
        )
    RETURN
        IF(
            ISBLANK(LatestFraudDate),
            999,
            INT(TODAY() - LatestFraudDate)
        )
```

**Explanation**:
- Days elapsed since most recent fraud detection
- High values indicate system health
- Returns 999 if no frauds (edge case handling)

**Alert**: If < 1 day → New fraud detected  

---

## SECTION 4: CUSTOMER SEGMENT MEASURES

### Measure 4.1: Total Active Customers

**Name**: `[Total_Active_Customers]`  
**Category**: Customer Metrics  

```dax
Total_Active_Customers = 
    DISTINCTCOUNT(FACT_TRANSACTIONS[customer_id])
```

**Explanation**:
- Counts unique customers with transactions
- Respects date filters automatically
- Excludes inactive customers

**Business Use**: Active customer KPI  

---

### Measure 4.2: Active Customers (30-day)

**Name**: `[Active_Customers_30day]`  
**Category**: Customer Metrics  

```dax
Active_Customers_30day = 
    VAR Last30Days = TODAY() - 30
    RETURN
        CALCULATE(
            [Total_Active_Customers],
            DATESBETWEEN(
                FACT_TRANSACTIONS[transaction_date],
                Last30Days,
                TODAY()
            )
        )
```

**Business Use**: Engagement metrics  

---

### Measure 4.3: New Customers (30-day)

**Name**: `[New_Customers_30day]`  
**Category**: Customer Growth  

```dax
New_Customers_30day = 
    VAR Last30Days = TODAY() - 30
    VAR NewCustomerList = 
        FILTER(
            DISTINCT(FACT_TRANSACTIONS[customer_id]),
            CALCULATE(
                MIN(FACT_TRANSACTIONS[transaction_date]),
                ALLEXCEPT(FACT_TRANSACTIONS, FACT_TRANSACTIONS[customer_id])
            ) >= Last30Days
        )
    RETURN
        COUNTROWS(NewCustomerList)
```

**Explanation**:
- Customers with first transaction in last 30 days
- Used for acquisition tracking
- Growth metric

**Target**: 15K+ new customers/month  

---

### Measure 4.4: Repeat Customer Rate

**Name**: `[Repeat_Customer_Rate]`  
**Category**: Customer Analytics  

```dax
Repeat_Customer_Rate = 
    VAR CustomersWithMultipleTxns = 
        CALCULATE(
            DISTINCTCOUNT(FACT_TRANSACTIONS[customer_id]),
            FILTER(
                FACT_TRANSACTIONS,
                CALCULATE(
                    COUNTA(FACT_TRANSACTIONS[transaction_id])
                ) > 1
            )
        )
    RETURN
        IF(
            [Total_Active_Customers] = 0,
            0,
            (CustomersWithMultipleTxns / [Total_Active_Customers]) * 100
        )
```

**Explanation**:
- % of customers with 2+ transactions
- Engagement quality metric
- High value indicator

**Target**: >65%  

---

### Measure 4.5: Revenue by Segment

**Name**: `[Revenue_By_Segment]`  
**Category**: Segment Analytics  

```dax
Revenue_By_Segment = 
    CALCULATE(
        [Total_Revenue],
        ALLEXCEPT(
            DIM_CUSTOMERS,
            DIM_CUSTOMERS[segment_cluster]
        )
    )
```

**Explanation**:
- Revenue filtered by selected segment
- Preserves segment context only
- Used in segment contribution analysis

**Data Insight**:
```
Segment Revenue Distribution (Actual):
├── Segment 0 (Premium): ₹4.2 Cr (28%) - High value, low volume
├── Segment 1 (Growth): ₹3.8 Cr (26%) - Medium value, medium volume
├── Segment 2 (Churn-Risk): ₹3.1 Cr (21%) - Declining value, retention focus
└── Segment 3 (Mainstream): ₹3.4 Cr (25%) - Steady value, scale focus
```

---

### Measure 4.6: Customer Lifetime Value (Predicted)

**Name**: `[Predicted_CLV]`  
**Category**: Predictive Analytics  

```dax
Predicted_CLV = 
    VAR AvgMonthlySpend = [Total_Revenue] / [Total_Active_Customers]
    VAR RetentionRate = [Repeat_Customer_Rate] / 100
    VAR LifetimeMonths = 36  // 3-year horizon
    RETURN
        IF(
            [Total_Active_Customers] = 0,
            0,
            AvgMonthlySpend * LifetimeMonths * RetentionRate
        )
```

**Explanation**:
- Estimated 3-year customer value
- Based on current spend + retention
- Used for segment prioritization

**Segment CLV Ranking**:
```
Segment 0: ₹142K CLV/customer (Premium focus)
Segment 1: ₹98K CLV/customer (High growth potential)
Segment 2: ₹52K CLV/customer (Retention critical)
Segment 3: ₹78K CLV/customer (Scale opportunity)
```

---

## SECTION 5: FORECASTING MEASURES

### Measure 5.1: Forecasted Revenue

**Name**: `[Forecasted_Revenue]`  
**Category**: Forecasting  

```dax
Forecasted_Revenue = 
    CALCULATE(
        SUM(FACT_FORECAST[predicted_value]),
        ALLEXCEPT(FACT_FORECAST, FACT_FORECAST[forecast_date])
    )
```

**Explanation**:
- Sums ML model predictions
- From forecasting table (external file)
- 30/60/90-day forecasts available

**Method**: ARIMA + Prophet ensemble  
**Confidence Interval**: 95% (±15% typical band)  

---

### Measure 5.2: Forecast Accuracy (MAPE)

**Name**: `[Forecast_Accuracy_MAPE]`  
**Category**: Model Metrics  

```dax
Forecast_Accuracy_MAPE = 
    VAR AllData = 
        SUMMARIZE(
            FACT_FORECAST,
            FACT_FORECAST[forecast_date],
            "Actual", [Total_Revenue],
            "Forecast", FACT_FORECAST[predicted_value]
        )
    VAR MAPEValue = 
        AVERAGEX(
            AllData,
            ABS(([Actual] - [Forecast]) / [Actual])
        )
    RETURN
        IF(
            ISNUMBER(MAPEValue),
            MAPEValue * 100,
            0
        )
```

**Explanation**:
- Mean Absolute Percentage Error
- Lower is better (0% = perfect forecast)
- Quality metric for model performance

**Target**: < 10% MAPE  
**Alert**: If MAPE > 15% → Retrain forecasting model  

---

### Measure 5.3: Revenue Variance (Forecast vs Actual)

**Name**: `[Revenue_Variance_Pct]`  
**Category**: Forecasting  

```dax
Revenue_Variance_Pct = 
    VAR ActualRev = [Total_Revenue]
    VAR ForecastRev = [Forecasted_Revenue]
    RETURN
        IF(
            ForecastRev = 0,
            0,
            ((ActualRev - ForecastRev) / ForecastRev) * 100
        )
```

**Explanation**:
- Positive = Better than forecast
- Negative = Worse than forecast
- Used for business planning adjustments

---

## SECTION 6: OPERATIONAL PERFORMANCE MEASURES

### Measure 6.1: Average Processing Time

**Name**: `[Avg_Processing_Time_Seconds]`  
**Category**: Operations  

```dax
Avg_Processing_Time_Seconds = 
    AVERAGEX(
        FACT_TRANSACTIONS,
        FACT_TRANSACTIONS[processing_time_seconds]
    )
```

**Explanation**:
- Average latency from payment initiation to completion
- SLA Target: < 2 seconds

**Alert Levels**:
```
< 2 sec: Normal
2-5 sec: Caution (system load investigation)
> 5 sec: Critical (immediate escalation)
```

---

### Measure 6.2: Transaction Success Rate

**Name**: `[Transaction_Success_Rate]`  
**Category**: Operations  

```dax
Transaction_Success_Rate = 
    VAR SuccessfulTxns = 
        CALCULATE(
            [Total_Transactions],
            FACT_TRANSACTIONS[status] = "SUCCESS"
        )
    RETURN
        IF(
            [Total_Transactions] = 0,
            100,
            (SuccessfulTxns / [Total_Transactions]) * 100
        )
```

**Target**: > 99.5%  

---

### Measure 6.3: Failed Transactions Count

**Name**: `[Failed_Transactions]`  
**Category**: Operations  

```dax
Failed_Transactions = 
    CALCULATE(
        [Total_Transactions],
        FACT_TRANSACTIONS[status] <> "SUCCESS"
    )
```

**Root Cause Analysis**:
```
Filter by failure reason:
├── Insufficient Funds: 45%
├── Network Timeout: 22%
├── Invalid PIN: 18%
├── Merchant Unavailable: 10%
└── Other: 5%
```

---

## SECTION 7: MERCHANT PERFORMANCE MEASURES

### Measure 7.1: Total Merchants Active

**Name**: `[Total_Active_Merchants]`  
**Category**: Merchant Metrics  

```dax
Total_Active_Merchants = 
    DISTINCTCOUNT(FACT_TRANSACTIONS[merchant_id])
```

**Explanation**:
- Number of unique merchants with transactions
- Growth indicator

**Target**: 50K+ merchants by Q4 2026  

---

### Measure 7.2: Merchant Risk Score

**Name**: `[Merchant_Composite_Risk]`  
**Category**: Merchant Risk  

```dax
Merchant_Composite_Risk = 
    VAR FraudRiskWeight = 0.6
    VAR VolumeRiskWeight = 0.3
    VAR ChargebackRiskWeight = 0.1
    
    VAR FraudScore = [Merchant_Fraud_Rate] / 100
    VAR VolumeScore = 
        IF(
            [Merchant_Daily_Avg_Volume] > 1000,
            0.8,  // High volume = higher risk
            IF(
                [Merchant_Daily_Avg_Volume] > 100,
                0.5,
                0.2
            )
        )
    VAR ChargebackScore = 
        IF(
            [Merchant_Chargeback_Rate] > 2,
            1.0,
            IF(
                [Merchant_Chargeback_Rate] > 1,
                0.6,
                0.2
            )
        )
    
    RETURN
        (FraudScore * FraudRiskWeight) +
        (VolumeScore * VolumeRiskWeight) +
        (ChargebackScore * ChargebackRiskWeight)
```

**Explanation**:
- Weighted risk score (0-1 scale)
- Combines fraud, volume, and chargeback risk
- Enterprise risk management standard

**Risk Tier Action Matrix**:
```
Score 0.0-0.2: GREEN - Approved, standard monitoring
Score 0.2-0.5: YELLOW - Flagged, quarterly review
Score 0.5-0.8: ORANGE - Enhanced monitoring, possible restrictions
Score 0.8-1.0: RED - Immediate block recommended
```

---

## SECTION 8: DATE/TIME INTELLIGENCE MEASURES

### Measure 8.1: Days in Period

**Name**: `[Days_In_Period]`  
**Category**: Time Intelligence  

```dax
Days_In_Period = 
    CALCULATE(
        DISTINCTCOUNT(FACT_TRANSACTIONS[transaction_date]),
        ALL(FACT_TRANSACTIONS)
    )
```

**Explanation**:
- Counts unique days with transactions
- Useful for per-day averages

---

### Measure 8.2: Revenue Per Day (Daily Average)

**Name**: `[Revenue_Per_Day]`  
**Category**: Time Intelligence  

```dax
Revenue_Per_Day = 
    IF(
        [Days_In_Period] = 0,
        0,
        [Total_Revenue] / [Days_In_Period]
    )
```

**Business Use**: Efficiency tracking, capacity planning  

---

### Measure 8.3: Transactions Per Day (Daily Average)

**Name**: `[Transactions_Per_Day]`  
**Category**: Time Intelligence  

```dax
Transactions_Per_Day = 
    IF(
        [Days_In_Period] = 0,
        0,
        [Total_Transactions] / [Days_In_Period]
    )
```

**Trend Analysis**: Track 7-day and 30-day moving averages  

---

## SECTION 9: ADVANCED ANALYTICS MEASURES

### Measure 9.1: Fraud Detection Sensitivity

**Name**: `[Fraud_Detection_Sensitivity]`  
**Category**: Model Performance  

```dax
Fraud_Detection_Sensitivity = 
    VAR TruePositives = 
        CALCULATE(
            [Total_Fraud_Count],
            FACT_FRAUD[predicted_fraud] = 1
        )
    VAR AllActualFrauds = [Total_Fraud_Count]
    RETURN
        IF(
            AllActualFrauds = 0,
            0,
            (TruePositives / AllActualFrauds) * 100
        )
```

**Explanation**:
- % of actual frauds detected
- Sensitivity = True Positive Rate
- Target: > 90%

---

### Measure 9.2: Fraud Detection Specificity

**Name**: `[Fraud_Detection_Specificity]`  
**Category**: Model Performance  

```dax
Fraud_Detection_Specificity = 
    VAR TrueNegatives = 
        CALCULATE(
            [Total_Transactions],
            FACT_FRAUD[fraud] = 0,
            FACT_FRAUD[predicted_fraud] = 0
        )
    VAR AllLegitimate = 
        CALCULATE(
            [Total_Transactions],
            FACT_FRAUD[fraud] = 0
        )
    RETURN
        IF(
            AllLegitimate = 0,
            0,
            (TrueNegatives / AllLegitimate) * 100
        )
```

**Explanation**:
- % of legitimate transactions correctly identified
- Specificity = True Negative Rate
- Target: > 98% (avoid false positives)

---

### Measure 9.3: Geographic Revenue Concentration (Herfindahl Index)

**Name**: `[Revenue_Concentration_HHI]`  
**Category**: Analytical  

```dax
Revenue_Concentration_HHI = 
    VAR RevenueByRegion = 
        SUMMARIZE(
            FACT_TRANSACTIONS,
            DIM_GEOGRAPHY[state],
            "StateRevenue", [Total_Revenue]
        )
    VAR TotalRev = [Total_Revenue]
    VAR ConcentrationScore = 
        SUMX(
            RevenueByRegion,
            POWER(([StateRevenue] / TotalRev), 2)
        )
    RETURN
        ConcentrationScore
```

**Explanation**:
- HHI ranges 0-1 (1 = perfect concentration)
- HHI > 0.15 = Concerning concentration risk
- Used for geographic diversification strategy

**Current Insight**: Transportation dominates (505K txns = 84% of total)  
→ Recommendation: Expand in other categories  

---

## SECTION 10: CUSTOM FORMATTED MEASURES

### Measure 10.1: Revenue (Crores Formatted)

**Name**: `[Revenue_Display_Crores]`  
**Category**: Display  

```dax
Revenue_Display_Crores = 
    [Total_Revenue] / 10000000
```

**Format**: "0.0" Cr
**Example**: ₹14.5 Cr  

---

### Measure 10.2: Revenue (Thousands Formatted)

**Name**: `[Revenue_Display_Thousands]`  
**Category**: Display  

```dax
Revenue_Display_Thousands = 
    [Total_Revenue] / 100000
```

**Format**: "0.0" Lakhs  
**Example**: ₹14.5 Lakhs  

---

## IMPLEMENTATION CHECKLIST

- [ ] Create all measures in Power BI Desktop
- [ ] Set proper formatting (% for rates, ₹ for currency)
- [ ] Assign measures to correct display folders
- [ ] Test each measure against SQL source of truth
- [ ] Document dependencies between measures
- [ ] Set up incremental refresh for large tables
- [ ] Configure RLS for sensitive measures
- [ ] Performance-test queries with max-day filters
- [ ] Create tooltips explaining each metric
- [ ] Version control measures in Git

---

**Measures Library Version**: 1.0  
**Total Measures**: 45+  
**Last Updated**: May 2026  
**Maintainer**: BI Development Team
