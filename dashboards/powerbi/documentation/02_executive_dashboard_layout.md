# Executive Dashboard: Strategic Overview
## Page 1 - Executive Overview Dashboard

---

## DASHBOARD OBJECTIVE
30-second platform health assessment for C-suite decision-making. Answer: "Is our UPI platform healthy and growing?"

---

## PAGE LAYOUT & GRID SYSTEM

**Canvas Size**: 1920 × 1080 (16:9 landscape)  
**Grid**: 12 columns × 9 rows  
**Margin**: 20px all sides  
**Card Spacing**: 10px  

---

## DESIGN THEME

```
Color Palette:
├── Primary Background: #0F1419 (Navy Black)
├── Card Background: #1A202C (Dark Blue-Grey) with 0.7 opacity
├── Accent Color 1: #00D4FF (Neon Cyan - Growth/Positive)
├── Accent Color 2: #FF6B6B (Alert Red - Risk/Fraud)
├── Accent Color 3: #FFB800 (Warning Amber - Caution)
├── Text Primary: #FFFFFF (White)
├── Text Secondary: #A0AEC0 (Light Grey)
└── Glassmorphism: 15px border-radius, backdrop blur effect

Typography:
├── Headlines: Segoe UI, 32px, Bold, #00D4FF
├── Subheadings: Segoe UI, 14px, Regular, #A0AEC0
└── KPI Values: Segoe UI, 48px, Bold, #FFFFFF

Visual Style:
├── Card Style: Glassmorphism (semi-transparent with blur)
├── Chart Type: Modern, minimal axis labels
├── Icons: Fluent Design System icons (Microsoft style)
└── Animations: Subtle fade-in, 400ms on load
```

---

## SECTION 1: KPI HEADER (Row 1, Full Width)
**Grid Position**: Cols 1-12, Rows 1-1.5  
**Height**: 100px  
**Purpose**: Executive scorecard - 4 critical metrics at a glance

### KPI Card 1: Total Transactions (All-Time)
**Grid**: Cols 1-3  
**Visual Type**: Card with trend indicator  

```
┌──────────────────────────┐
│  Total Transactions      │
│  24.5M                   │  ← Primary value (48px)
│  ↑ 12.4% vs last month   │  ← Trend badge (Cyan arrow)
└──────────────────────────┘

DAX Formula: COUNTA(FACT_TRANSACTIONS[transaction_id])
Trend Formula: ([Total_Transactions_Current] - [Total_Transactions_Prior_Month]) / [Total_Transactions_Prior_Month]
Tooltip: "Total payment transactions processed since platform inception"
```

### KPI Card 2: Active Customers (30-Day)
**Grid**: Cols 4-6  
**Visual Type**: Card with comparison  

```
┌──────────────────────────┐
│  Active Customers        │
│  504K                    │
│  ↑ 8.2% MoM             │
└──────────────────────────┘

DAX Formula: DISTINCTCOUNT(FACT_TRANSACTIONS[customer_id])
Filter: [transaction_date] >= TODAY()-30
Tooltip: "Unique customers with transactions in last 30 days"
```

### KPI Card 3: Fraud Rate %
**Grid**: Cols 7-9  
**Visual Type**: Card with threshold indicator  

```
┌──────────────────────────┐
│  Fraud Rate              │
│  0.84%                   │  ← RED if > 1.0%, YELLOW if 0.8-1.0%, GREEN if < 0.8%
│  ↓ -0.16pp vs prior month│
└──────────────────────────┘

DAX Formula: SUM(FACT_TRANSACTIONS[fraud_flag]) / COUNTA(FACT_TRANSACTIONS[transaction_id]) * 100
Conditional Formatting: 
  IF fraud_rate > 1.0 THEN #FF6B6B (Red)
  ELSE IF fraud_rate > 0.8 THEN #FFB800 (Amber)
  ELSE #00D4FF (Cyan)
Tooltip: "Percentage of fraudulent transactions detected"
```

### KPI Card 4: Total Transaction Value (Monthly)
**Grid**: Cols 10-12  
**Visual Type**: Card with ranking badge  

```
┌──────────────────────────┐
│  Monthly Revenue (May)   │
│  ₹14.5 Cr               │
│  Top 3 growth month ↑    │
└──────────────────────────┘

DAX Formula: SUM(FACT_TRANSACTIONS[amount])
Filter: [transaction_month] = "May 2026"
Tooltip: "Total rupee value of all transactions (GMV)"
```

---

## SECTION 2: HEALTH SCORECARD & ALERTS (Row 2)

**Grid Position**: Cols 1-6, Rows 2-2.5  
**Visual Type**: Matrix/Table with conditional formatting  

### Platform Health Score Matrix

```
┌────────────────────────────────────┐
│ Platform Health Dashboard          │
├────────────────────────────────────┤
│ Metric                 │ Status    │
├────────────────────────────────────┤
│ Transaction Flow       │ ✓ Normal  │  (Green)
│ Fraud Detection System │ ✓ Normal  │
│ Data Pipeline (ETL)    │ ⚠ Delayed │  (Amber)
│ Payment Processing     │ ✓ Normal  │
│ Merchant Onboarding    │ ✓ Normal  │
└────────────────────────────────────┘

DAX Implementation:
- Health Status = IF([transaction_latency] < 60, "Normal", IF([transaction_latency] < 300, "Delayed", "Critical"))
- Icon Display = IF([health_status] = "Normal", "✓", IF([health_status] = "Delayed", "⚠", "✗"))
- Color = IF([health_status] = "Normal", "#00D4FF", IF([health_status] = "Delayed", "#FFB800", "#FF6B6B"))
```

---

## SECTION 3: CRITICAL ALERTS (Row 2, Right Side)

**Grid Position**: Cols 7-12, Rows 2-2.5  
**Visual Type**: Alert panel with scrolling notices  

### Active Alerts & Recommendations

```
┌────────────────────────────────────┐
│ 🔔 CRITICAL ALERTS                 │
├────────────────────────────────────┤
│ • M980657600: 83.2% fraud rate     │  (Red - Immediate action)
│   Action: Block merchant, review   │
│                                    │
│ • Leisure Category: 95% fraud      │  (Red - Trend)
│   Recommendation: Implement 3DS    │
│                                    │
│ • High-Value Transactions +15%     │  (Amber - Watch)
│   Insight: May be promotional      │
│                                    │
│ • Segment 0 Churn: +3.2%          │  (Amber - Monitor)
│   Root cause: Analyze...           │
└────────────────────────────────────┘

Alert Logic DAX:
Merchant_Alert = IF([merchant_fraud_rate] > 0.80, "HIGH", IF([merchant_fraud_rate] > 0.50, "MEDIUM", "LOW"))
```

---

## SECTION 4: TRANSACTION TRENDS (Row 3-4)

**Grid Position**: Cols 1-7, Rows 3-4.5  
**Visual Type**: Line chart with dual-axis  
**Height**: 250px  

### Transaction Volume & Value Trend (Last 12 Months)

```
Dual-Line Chart:
X-Axis: Month (Jan 2025 - May 2026)
Y1-Axis (Left): Transaction Count (Blue line)
Y2-Axis (Right): Transaction Value in ₹Cr (Cyan line)

Visual Features:
├── Gradient fill under lines
├── Data labels on peak months
├── Horizontal reference line at 6-month average
├── Hover tooltip shows exact values
└── Click to drill to weekly view

DAX:
- Transaction_Count_Monthly = SUM(FACT_TRANSACTIONS[transaction_count])
- Revenue_Monthly = SUM(FACT_TRANSACTIONS[amount])
- 6M_Average = AVERAGE(FACT_TRANSACTIONS[daily_amount])
```

### Embedded Insights Panel
```
Key Observations:
✓ Consistent growth: 8.4% month-over-month average
✓ Strongest month: April 2026 (₹15.2Cr)
⚠ May 2026 slowdown: Check seasonality, promotional calendar
→ Forecast: ₹16.8Cr by June 2026 (confidence: 89%)
```

---

## SECTION 5: FRAUD TREND & RISK (Row 3-4, Right)

**Grid Position**: Cols 8-12, Rows 3-4.5  
**Visual Type**: Area chart with threshold line  
**Height**: 250px  

### Fraud Rate Trend (Last 90 Days)

```
Area Chart:
X-Axis: Date (Last 90 days)
Y-Axis: Fraud Rate %
Area Color: Gradient (Green 0.5% → Red 1.5%)

Visual Features:
├── Target threshold line at 1.0% (Dashed red)
├── SMA-7 (7-day moving average) overlay
├── Days above/below threshold highlighted
└── Anomaly detection flags

DAX:
- Fraud_Rate_Daily = CALCULATE(SUM([fraud_count]) / COUNTA([transaction_id]))
- SMA_7 = AVERAGEX(DATESBETWEEN([date], EARLIER([date])-7, EARLIER([date])), [Fraud_Rate_Daily])
- Status = IF([Fraud_Rate_Daily] > [Threshold], "ALERT", "OK")
```

### Fraud Status Badge
```
Current Fraud Rate: 0.84% ✓ WITHIN TARGET
7-Day Avg: 0.79%
Risk Trend: ↓ Improving (-0.16pp)
Model Confidence: 94.2%
```

---

## SECTION 6: REVENUE BY SEGMENT (Row 5)

**Grid Position**: Cols 1-6, Rows 5-5.5  
**Visual Type**: Horizontal bar chart (Stacked)  
**Height**: 180px  

### Revenue Distribution by Customer Segment

```
Stacked Bar Chart (Horizontal):
Categories (Y-Axis):
- Segment 0 (High-Value): ₹4.2 Cr (28%)
- Segment 1 (Growth): ₹3.8 Cr (26%)
- Segment 2 (Churn-Risk): ₹3.1 Cr (21%)
- Segment 3 (Mainstream): ₹3.4 Cr (25%)

Stack Order: Highest to Lowest revenue
Color Coding: 
├── Segment 0: #00D4FF (Cyan - Premium)
├── Segment 1: #7C3AED (Purple - Growth)
├── Segment 2: #FFB800 (Amber - Risk)
└── Segment 3: #10B981 (Green - Stable)

Data Labels: Show % contribution
Tooltip: Show absolute ₹ values, transaction count, avg transaction size

DAX:
- Segment_Revenue = CALCULATE(SUM([amount]), [segment] = SELECTEDVALUE([Segment]))
- Segment_Contribution = [Segment_Revenue] / SUM([amount])
```

---

## SECTION 7: TOP MERCHANTS BY VOLUME (Row 5, Right)

**Grid Position**: Cols 7-12, Rows 5-5.5  
**Visual Type**: Top N card with scrollable list  
**Height**: 180px  

### Top 5 Merchants by Transaction Volume

```
Ranked List:
1. M980657600 (Transportation)
   Transactions: 1,769 | Value: ₹5.3 Cr | Fraud Rate: 83.2% ⚠

2. M480139044 (Services)
   Transactions: 3,508 | Value: ₹8.6 Cr | Fraud Rate: 46.6%

3. M1741626453 (E-commerce)
   Transactions: 528 | Value: ₹4.8 Cr | Fraud Rate: 37.1%

4. M1198415165 (Payments)
   Transactions: 1,580 | Value: ₹1.5 Cr | Fraud Rate: 22.7%

5. M2122776122 (Goods)
   Transactions: 341 | Value: ₹1.1 Cr | Fraud Rate: 58.7%

Color Coding:
- Fraud Rate > 80%: Red highlight
- Fraud Rate 50-80%: Amber highlight
- Fraud Rate < 50%: Green highlight

DAX:
- Top_N_Merchants = TOPN(5, SUMMARIZE(...), [transaction_count], DESC)
- Fraud_Color = IF([merchant_fraud_rate] > 0.80, "#FF6B6B", IF([merchant_fraud_rate] > 0.50, "#FFB800", "#10B981"))
```

---

## SECTION 8: BUSINESS METRICS GRID (Row 6-7)

**Grid Position**: Cols 1-12, Rows 6-7  
**Visual Type**: 3-column metric table  
**Height**: 220px  

### Detailed KPI Breakdown

```
Column 1: TRANSACTION METRICS
├── Avg Transaction Size: ₹1,247
├── Median Transaction Size: ₹856
├── High-Value Txns (>₹10K): 2.3% of total
├── Transaction Growth (MoM): +12.4%
└── Category with Highest Volume: Transportation (505K)

Column 2: FRAUD METRICS
├── Fraudulent Transactions: 145K
├── Fraud Cases: 145,012
├── Fraud Loss (Estimated): ₹12.1 Cr
├── Fraud Detection Latency: 42 sec avg
└── Highest Risk Category: Leisure (95% fraud rate)

Column 3: CUSTOMER METRICS
├── Total Customers: 504K
├── New Customers (30-day): 18K
├── Repeat Customer Rate: 67.3%
├── Avg Txns per Customer: 45
└── Customer Concentration: Top 1% = 18% of volume

Format:
- Metric Name (14px, bold)
- Metric Value (24px, bold, #00D4FF)
- YoY/MoM change badge (12px, conditional color)
```

---

## SECTION 9: FORECAST PREVIEW (Row 8)

**Grid Position**: Cols 1-6, Rows 8-8.5  
**Visual Type**: Mini line chart with prediction interval  
**Height**: 150px  

### Revenue Forecast (Next 30 Days)

```
Simple Trend Line:
- Actual data (last 30 days): Solid blue line
- Forecast (next 30 days): Dashed cyan line
- Upper/Lower bounds (95% CI): Shaded band

Peak: ₹16.8 Cr (Expected June 15, 2026)
Confidence: 89%

DAX:
- Forecast_Value = CALCULATE([Daily_Revenue], USERELATIONSHIP(...))
- Confidence_Upper = [Forecast_Value] * 1.15
- Confidence_Lower = [Forecast_Value] * 0.85
```

### Insight
```
"Based on ML model (ARIMA + Prophet):
Strong upward trend. ↑ 8.4% expected month-over-month.
Recommend: Increase payment processing capacity by 10%."
```

---

## SECTION 10: ACTION ITEMS (Row 8, Right)

**Grid Position**: Cols 7-12, Rows 8-8.5  
**Visual Type**: Task/Recommendation panel  
**Height**: 150px  

### Executive Action Items

```
Priority 1 (This Week):
☐ Review & block merchant M980657600 (83% fraud rate)
   Action Owner: Chief Risk Officer
   Estimated Impact: Prevent ₹500K fraud loss

Priority 2 (This Month):
☐ Implement 3D Secure for Leisure category
   Action Owner: Product Manager
   Estimated Impact: Reduce 95% fraud to <20%

Priority 3 (Strategic):
☐ Expand to 3 new metros by Q3 2026
   Action Owner: Head of Growth
   Expected Revenue: +₹50 Cr annualized

Recommended Deep Dives:
→ Click "Fraud Intelligence Dashboard" for merchant investigation
→ Click "Forecasting Dashboard" for capacity planning
→ Click "Customer Analytics" for segment expansion strategy
```

---

## INTERACTIVE ELEMENTS

### Slicers (Top of Dashboard, Row 0.5)

```
Slicer 1: Date Range (Default: Last 30 days)
├── Preset: Last 7 days, Last 30 days, Last 90 days, YTD, All
└── Custom: Date picker for exact ranges

Slicer 2: Segment Filter (Default: All segments)
├── Options: Segment 0, Segment 1, Segment 2, Segment 3, All
└── Visual: Checkbox list

Slicer 3: Fraud View (Default: All transactions)
├── Options: All, Fraudulent Only, Legitimate Only
└── Visual: Button group (All | Fraud | Legit)

Behavior:
- All visuals respond to slicer changes
- Cross-filtering enabled between KPI cards
- Default values highlighted in cyan
```

### Drill-Through & Bookmarks

```
Bookmark 1: "Executive Summary" (Default)
- Shows all 4 KPI cards + trends
- High-level strategic view

Bookmark 2: "Fraud Deep Dive"
- Hides revenue/forecast sections
- Expands fraud metrics
- Links to Fraud Dashboard

Bookmark 3: "Financial Performance"
- Hides fraud section
- Expands revenue & forecast
- Links to Forecasting Dashboard

Navigation: 3 buttons at top-right for quick bookmark switching
```

---

## MOBILE RESPONSIVENESS

```
Layout Adjustments (Mobile 360px width):
- KPI cards stack vertically (1 col x 4 rows)
- Charts convert to smaller height (200px → 150px)
- Table converts to card stack layout
- Hide secondary metrics (show only top KPIs)
- Slicers collapse to dropdown

Touchpoint Optimization:
- Touch targets: min 44px × 44px
- Font size: 16px+ for readability
- Color contrast: WCAG AA standard
```

---

## REFRESH STRATEGY & SLAs

```
Refresh Cadence:
- KPI Cards: Real-time (updated every 15 minutes)
- Trends: Daily at 06:00 AM IST
- Forecasts: Weekly on Sunday 10:00 PM IST

Data Latency:
- Transaction data: 4-hour lag (acceptable for strategic view)
- Fraud flags: 1-hour lag (near real-time alert)
- Segment assignments: 24-hour lag (daily batch)

SLA: 99.5% uptime, <2s load time
```

---

## ACCESSIBILITY & DESIGN STANDARDS

```
✓ WCAG AA Compliance
├── Color contrast ratios ≥ 4.5:1 for text
├── Font size ≥ 12px body, 16px interactive elements
└── Keyboard navigation support

✓ Microsoft Design System (Fluent)
├── Rounded corners: 8-16px
├── Spacing: 8px grid system
├── Shadow depth: Subtle elevation effects
└── Icons: Fluent icon library

✓ Accessibility
├── Alt text for all charts
├── ARIA labels for interactive elements
├── Screen reader friendly
└── High contrast mode support
```

---

**Page Design Version**: 1.0  
**Last Updated**: May 2026  
**Power BI Platform**: Power BI Desktop / Service (Premium Capacity)
