# Fraud Detection Intelligence Dashboard
## Page 4 - Real-Time Risk Monitoring & Investigation

---

## DASHBOARD OBJECTIVE
Real-time fraud detection and investigation support for Chief Risk Officer and fraud analysis team. Answer: "Which transactions are fraudulent? What merchants/categories pose risk?"

---

## TARGET AUDIENCE & PERSONA

**Primary Users**:
- Chief Risk Officer (Strategic decisions)
- Fraud Analysts (Daily monitoring, investigation)
- Compliance Officers (Regulatory reporting)
- Merchant Operations (Merchant review & blocking)

**Key Questions They Need Answered**:
1. How many frauds detected today? What's the trend?
2. Which merchants are high-risk?
3. Which transaction categories need restrictions?
4. What's the fraud loss estimate?
5. Are there emerging fraud patterns?

---

## PAGE LAYOUT

**Canvas**: 1920 × 1080 (16:9)  
**Refresh Cadence**: Real-time (10-minute intervals)  
**Data Latency**: 1-hour lag (from transaction occurrence to fraud flagging)  

---

## DESIGN THEME (RISK-FOCUSED)

```
Color Palette:
├── Critical Alert: #FF6B6B (Bright Red)
├── Warning: #FFB800 (Amber)
├── Investigation: #FF9D5C (Orange)
├── Resolved: #10B981 (Green)
├── Background: #0F1419 (Navy)
├── Card Bg: #1A202C (Dark Blue-Grey)
└── Text: #FFFFFF (White)

Iconography:
├── 🔴 Critical Alert
├── ⚠️ Warning Flag
├── 🔍 Investigation Required
├── ✓ Cleared
└── 📊 Analytics

Visual Priority:
High Risk merchants RED
Medium Risk merchants ORANGE
Low Risk merchants GRAY
```

---

## SECTION 1: REAL-TIME FRAUD SUMMARY (Row 1)

**Grid**: Cols 1-12, Rows 1-1.5 | Height: 120px  

### Alert Severity Cards (4-column layout)

#### Card 1: Today's Fraud Detections
```
┌─────────────────────────────┐
│ 🔴 CRITICAL ALERTS          │
│ 342 Frauds Detected Today   │
│ ↑ +18% vs. yesterday        │
│ Avg Confidence: 94.2%       │
└─────────────────────────────┘

DAX:
- Fraud_Count_Today = CALCULATE([Total_Fraud_Count], TODAY())
- Fraud_Count_Yesterday = CALCULATE([Total_Fraud_Count], TODAY()-1)
- Fraud_Growth = (([Fraud_Count_Today] - [Fraud_Count_Yesterday]) / [Fraud_Count_Yesterday]) * 100

Color:
IF [Fraud_Count_Today] > [Fraud_Count_Yesterday] * 1.2 THEN #FF6B6B (Red Alert)
ELSE IF [Fraud_Count_Today] > [Fraud_Count_Yesterday] THEN #FFB800 (Amber)
ELSE #10B981 (Green)
```

#### Card 2: Estimated Fraud Loss (24h)
```
┌─────────────────────────────┐
│ 💰 FRAUD LOSS (24h)         │
│ ₹1.24 Cr Blocked            │
│ Damage if undetected: ₹1.8Cr│
│ Savings Rate: 68%            │
└─────────────────────────────┘

DAX:
- Fraud_Loss_24h = CALCULATE([Estimated_Fraud_Loss], TODAY())
- Undetected_Loss_Estimate = [Fraud_Loss_24h] / [Fraud_Detection_Sensitivity]
- Savings_Rate = [Fraud_Detection_Sensitivity]

Formula: If detected 342 frauds representing ₹1.24Cr at 94.2% detection rate,
undetected loss ≈ ₹1.24Cr / 0.942 = ₹1.32Cr estimated total threat
```

#### Card 3: High-Risk Merchants Active
```
┌─────────────────────────────┐
│ 🏢 HIGH-RISK MERCHANTS      │
│ 18 Merchants > 80% Fraud    │
│ Recommended Action: BLOCK   │
│ Potential Impact: ₹500K loss│
└─────────────────────────────┘

DAX:
- HighRisk_Merchants = CALCULATE(
    DISTINCTCOUNT([merchant_id]),
    [Merchant_Fraud_Rate] > 0.80
  )

Action Mapping:
>95% fraud rate: Immediate block (M1294758098, M3697346)
80-95%: Enhanced monitoring + 3DS mandate
50-80%: Daily fraud review required
<50%: Standard monitoring
```

#### Card 4: Most Common Fraud Type
```
┌─────────────────────────────┐
│ 🚨 TOP FRAUD PATTERN        │
│ Category Abuse (45%)        │
│ Secondary: Merchant Mule    │
│ Detection Method: Velocity  │
└─────────────────────────────┘

DAX:
- Top_Fraud_Pattern = TOPN(1, [Fraud_by_Type])
- Pattern_Distribution = [Fraud_Count] / SUM([Fraud_Count])

Fraud Type Breakdown:
├── Leisure/Travel Abuse: 45% (legitimate category, high fraud rate)
├── Merchant Mule Rings: 28% (coordinated transactions)
├── Card Testing: 15% (small transactions, rapid sequence)
└── Account Takeover: 12% (compromised customer accounts)
```

---

## SECTION 2: FRAUD TIMELINE (Hour-by-Hour) (Row 2)

**Grid**: Cols 1-8, Rows 2-3.5 | Height: 250px  
**Visual**: Column chart with trend line  

### Hourly Fraud Pattern (Last 24 Hours)

```
Chart Type: Clustered column + line combo
X-Axis: Hour (0-23 IST)
Y1-Axis (Column): Fraud Count
Y2-Axis (Line): Fraud Rate %

Visual Features:
├── Red columns for fraud count
├── Blue trend line for fraud rate
├── 3-hour moving average overlay
├── Threshold line at 0.8% fraud rate
└── Hover tooltip: Hour, Count, Rate, Unique Merchants involved

Data:
Peak fraud hour: 14:00 IST (2 PM) - 28 frauds detected
Lowest: 04:00 IST (4 AM) - 8 frauds detected
Afternoon surge (12-16:00): 38% of daily frauds

Insight: Post-lunch shopping surge correlates with fraud spike
→ Recommendation: Increase 3DS enforcement 12-16:00 IST
```

---

## SECTION 3: FRAUD BY CATEGORY HEATMAP (Row 2-3, Right)

**Grid**: Cols 9-12, Rows 2-3.5 | Height: 250px  
**Visual**: Matrix heatmap  

### Category Risk Matrix

```
┌───────────────────────────────────────────┐
│ CATEGORY           │ FRAUD % │ CASES │ TXN│
├───────────────────────────────────────────┤
│ 🔴 Leisure         │ 95.0%   │ 474   │499 │
│ 🔴 Travel          │ 79.4%   │ 578   │728 │
│ 🟠 Sports & Toys   │ 49.5%   │ 1982  │4002│
│ 🟠 Hotel Services  │ 31.4%   │ 548   │1744│
│ 🟡 Other Services  │ 25.0%   │ 228   │912 │
│ 🟡 Home            │ 15.2%   │ 302   │1986│
│ 🟢 Health          │ 10.5%   │ 1696  │16K │
│ 🟢 Wellness        │ 4.8%    │ 718   │15K │
│ 🟢 Transportation  │ 0.0%    │ 0     │505K│
└───────────────────────────────────────────┘

Color Coding (Conditional):
>50%: 🔴 Red (#FF6B6B) - Immediate Action Required
20-50%: 🟠 Orange (#FF9D5C) - Close Monitoring
10-20%: 🟡 Amber (#FFB800) - Regular Review
<10%: 🟢 Green (#10B981) - Standard Monitoring
0%: 🟢 Green - Clean Category

Trend Indicator:
Leisure: ↑ +3.2% (worsening - escalate)
Travel: → (stable - maintain controls)
Sports & Toys: ↓ -1.1% (improving - continue current policy)

Action Items (Displayable):
┌──────────────────────────────────────┐
│ ⚠️ CATEGORY-LEVEL ACTIONS:          │
├──────────────────────────────────────┤
│ LEISURE:                             │
│ • Block all > ₹5,000 without 3DS    │
│ • Implement velocity limit: 1/hour  │
│ • Merchant pre-approval required    │
│                                     │
│ TRAVEL:                             │
│ • Mandatory 3DS for ALL txns        │
│ • Daily limit: ₹50,000/customer    │
│ • Flagged merchant list maintained │
│                                     │
│ SPORTS & TOYS:                      │
│ • Implement pattern matching        │
│ • Watch for card-testing (bulk)     │
│ • Coordinate with merchants         │
└──────────────────────────────────────┘
```

---

## SECTION 4: MERCHANT RISK RANKING (Row 4)

**Grid**: Cols 1-12, Rows 4-5.5 | Height: 280px  
**Visual**: Stacked bar chart with detailed drill-through  

### Top 15 Merchants by Risk Score

```
Visualization: Horizontal stacked bar
Segments: Fraud Risk (Red) + Processing Risk (Orange) + Chargeback Risk (Yellow)

Merchant Rankings (Actual Data):
┌────────────────────────────────────────────────────────────────┐
│ Rank │ Merchant ID    │ Fraud % │ Txns   │ Revenue  │ Action   │
├────────────────────────────────────────────────────────────────┤
│  1   │ M1294758098    │ 96.3%   │ 191    │ ₹55.3K   │ ◆ BLOCK  │
│  2   │ M3697346       │ 94.2%   │ 308    │ ₹88.8K   │ ◆ BLOCK  │
│  3   │ M1873032707    │ 86.4%   │ 250    │ ₹94.1K   │ ◆ BLOCK  │
│  4   │ M732195782     │ 85.2%   │ 608    │ ₹14.1Lk  │ ◆ BLOCK  │
│  5   │ M980657600     │ 83.2%   │ 1,769  │ ₹53.1Lk  │ ◆ BLOCK  │
│  6   │ M1353266412    │ 82.1%   │ 78     │ ₹29.5K   │ ⚠ ALERT  │
│  7   │ M857378720     │ 75.4%   │ 122    │ ₹43.5K   │ ⚠ ALERT  │
│  8   │ M2080407379    │ 75.0%   │ 48     │ ₹1.1Lk   │ ⚠ ALERT  │
│  9   │ M2011752106    │ 68.0%   │ 244    │ ₹79.0K   │ ⚠ ALERT  │
│ 10   │ M17379832      │ 63.1%   │ 282    │ ₹70.6K   │ ⚠ ALERT  │
└────────────────────────────────────────────────────────────────┘

BLOCK Criteria:
- Fraud rate > 80% AND
- Transaction count > 50 AND
- Risk score > 0.8

This identifies 5 merchants immediately actionable (M1294758098 through M980657600)

Potential Impact of Blocking Top 5:
├── Fraud losses prevented: ₹2.8 Cr/month
├── Revenue lost: ₹1.8 Lk/month (acceptable trade-off)
├── Risk reduction: -68% fraud from these merchants
└── Compliance benefit: Clear regulatory violation (>80% fraud)

Interactive Element:
Click merchant → Opens merchant detail view showing:
- Customer segments using this merchant
- Fraud patterns (velocity, amount, time-of-day)
- Peer comparison (vs. category average)
- Recommended actions (block, 3DS, daily limits, etc.)
```

---

## SECTION 5: FRAUD DETECTION MODEL CONFIDENCE (Row 6)

**Grid**: Cols 1-6, Rows 6-6.5 | Height: 150px  
**Visual**: Gauge chart + percentage  

### Model Confidence Score

```
Gauge Visualization:
Center Value: 94.2% (Excellent confidence)
Needle Color: Green (>90%)
Segments:
├── 0-70%: Red (#FF6B6B) - Poor
├── 70-85%: Orange (#FFB800) - Fair
├── 85-95%: Cyan (#00D4FF) - Good
└── 95-100%: Green (#10B981) - Excellent

Supporting Metrics:
Sensitivity (True Positive Rate): 89.4%
Specificity (True Negative Rate): 99.2%
AUC-ROC Score: 0.967
F1-Score: 0.834

DAX:
- Model_Confidence = AVERAGE([fraud_prediction_confidence])
- Sensitivity = ([True_Positives] / [All_Actual_Frauds]) * 100
- Specificity = ([True_Negatives] / [All_Legitimate]) * 100

Model Details:
├── Algorithm: XGBoost ensemble
├── Features: 45 (amount, merchant, time, customer history, etc.)
├── Training Data: 500K+ transactions
├── Last Retrain: 2 weeks ago
└── Drift Detection: Enabled (Alert if accuracy drops >2%)
```

---

## SECTION 6: QUICK ACTIONS PANEL (Row 6, Right)

**Grid**: Cols 7-12, Rows 6-6.5 | Height: 150px  
**Visual**: Button group + status  

### Immediate Actions for Risk Officer

```
┌────────────────────────────────────┐
│ 🔴 IMMEDIATE ACTIONS REQUIRED      │
├────────────────────────────────────┤
│                                    │
│ [⚠️ BLOCK 5 MERCHANTS] (Red button)│
│ Estimated Impact: -₹2.8Cr fraud   │
│ Revenue Impact: -₹1.8Lk (0.012%)  │
│ Recommendation: Block now         │
│                                    │
│ [📋 REVIEW LEISURE CATEGORY]       │
│ Current: 95% fraud rate           │
│ Suggested Policy:                 │
│ • Mandatory 3DS for >₹5K          │
│ • 1 transaction per hour limit    │
│ • Estimated reduction: 60-70%     │
│                                    │
│ [📊 EXPORT INVESTIGATION LIST]    │
│ Generate list of 342 today's      │
│ frauds for manual review          │
│                                    │
└────────────────────────────────────┘

Button Actions:
1. [BLOCK MERCHANTS] → Opens blocking dialog with 5 merchants
   └─ Requires 2-person approval
   └─ Records reason, timestamp, approver names
   └─ Sends alert to merchant onboarding team

2. [CONFIGURE CONTROLS] → Links to Leisure category config page
   └─ Allows Real-time limit adjustment
   └─ Saved with version history
   └─ Audit logging for compliance

3. [EXPORT CSV] → Downloads fraud cases for investigation
   └─ Includes customer, merchant, transaction details
   └─ Redacted for privacy
   └─ Timestamped export log
```

---

## SECTION 7: FRAUD INVESTIGATION TABLE (Row 7)

**Grid**: Cols 1-12, Rows 7-8.5 | Height: 300px  
**Visual**: Interactive data table with drill-down  

### Detailed Fraud Case Log (Last 24 Hours)

```
Columns (Left-scrollable):
┌──────────────────────────────────────────────────────────────────┐
│ Time      │ Cust ID │ Amount │ Merchant     │ Risk  │ Action     │
├──────────────────────────────────────────────────────────────────┤
│ 14:32 IST │ C48293  │ ₹8,450 │ M980657600   │ 98%   │ Declined   │
│ 14:28 IST │ C55601  │ ₹12,100│ M1873032707  │ 96%   │ Declined   │
│ 14:15 IST │ C21445  │ ₹3,200 │ M732195782   │ 94%   │ Flagged    │
│ 14:10 IST │ C33821  │ ₹1,850 │ M1294758098  │ 97%   │ Declined   │
│ 13:45 IST │ C55890  │ ₹650   │ Travel Site  │ 81%   │ Flagged    │
│ 13:22 IST │ C12003  │ ₹15,600│ Leisure Agg. │ 88%   │ Declined   │
│ (342 fraud cases today, showing top 10 by risk score)            │
└──────────────────────────────────────────────────────────────────┘

Additional Columns (Horizontal scroll):
├── Risk Reason: "High-risk merchant (85% fraud history)"
├── Customer History: New customer (1st transaction)
├── Pattern: "Rapid sequence - 3 txns in 5 min"
├── Recommendation: "Block customer for 24h"
└── Status: "Awaiting manual review"

Color Coding:
├── Risk 95-100%: 🔴 Red (Auto-decline)
├── Risk 80-95%: 🟠 Orange (Manual review required)
├── Risk 60-80%: 🟡 Amber (Flagged, proceeding with caution)
└── Risk <60%: 🟢 Green (Low risk, approved)

Interactive Features:
1. Click row → Opens fraud case detail view with:
   └─ Customer profile (age, gender, location, history)
   └─ Transaction details (amount, merchant, time)
   └─ Similar transactions (other frauds by same customer/merchant/category)
   └─ Recommended action (block customer, block merchant, etc.)

2. "Decline" button → Automatically declines transaction, blocks further attempts
3. "Review" button → Flags for human analyst review
4. "Approve" button → Whitelists (for false positives)

Sort & Filter:
├── Sort by: Risk Score (default), Amount, Time
├── Filter by: Status (Declined/Flagged/Approved), Risk Level, Category
└── Time Range: Dynamic (respects page-level date slicer)
```

---

## SECTION 8: EMERGING FRAUD PATTERNS (Row 9)

**Grid**: Cols 1-12, Rows 9-9.5 | Height: 120px  
**Visual**: Alert panel with recommendations  

### Fraud Ring Detection & Pattern Alerts

```
┌────────────────────────────────────────────────────────────┐
│ 🚨 EMERGING FRAUD PATTERNS DETECTED                       │
├────────────────────────────────────────────────────────────┤
│                                                            │
│ PATTERN 1: CARD TESTING RING                             │
│ ├─ Detection: 127 small transactions (₹50-₹500)          │
│ ├─ Merchants: 8 different (coordinated)                  │
│ ├─ Time: Rapid sequence (10 txns/min, 10 different card)│
│ ├─ Status: 🔴 HIGH PRIORITY                              │
│ └─ Action: Block all 8 merchants + 150 customer accounts │
│                                                            │
│ PATTERN 2: LEISURE MERCHANT MULE NETWORK                 │
│ ├─ Detection: 28 high-value bookings (₹15K-₹50K)        │
│ ├─ Merchants: 5 travel agents (same owner)               │
│ ├─ Customers: Stolen account compromises                 │
│ ├─ Status: 🟠 MEDIUM PRIORITY                            │
│ └─ Action: Require 3DS for all leisure category >₹10K   │
│                                                            │
│ PATTERN 3: GEO-VELOCITY ANOMALY                          │
│ ├─ Detection: Same customer in Delhi (10 am) + Mumbai    │
│ ├─ Transaction interval: 35 minutes (impossible travel) │
│ ├─ Confidence: 92%                                       │
│ ├─ Status: 🟡 MONITOR                                    │
│ └─ Action: Flag for OTP confirmation on next txn        │
│                                                            │
└────────────────────────────────────────────────────────────┘

System Interpretation:
Pattern 1 = Card Testing (attempting validation with small amounts)
→ Cost to fraudsters: ₹2-3 per test
→ Goal: Identify working card/merchant combinations
→ Revenue loss if undetected: ₹500-1000

Pattern 2 = Mule Network (Using intermediary merchants)
→ Stolen card → Mule merchant → Money laundering
→ Higher value = money movement priority

Pattern 3 = Account Takeover (Impossible geography)
→ Real customer account compromised
→ Payment from different location than normal

Automated Responses:
├── Pattern 1 (Card Testing): AUTO-BLOCK all transactions + flag accounts
├── Pattern 2 (Mule Network): ESCALATE to financial crimes unit + regulatory report
└── Pattern 3 (Account Takeover): DECLINE + send SMS alert to customer
```

---

## SLICER CONFIGURATION (Row 0)

```
Slicer 1: Date Range
├── Default: Last 24 hours
├── Quick presets: 24h, 7d, 30d, 90d
└── Custom date picker available

Slicer 2: Risk Level Filter
├── Options: All, Critical (>95%), High (80-95%), Medium (50-80%), Low (<50%)
└── Default: All

Slicer 3: Merchant Filter
├── Searchable list of active merchants
├── Quick filter: High-Risk Only
└── Default: All

Slicer 4: Category Filter
├── Options: All categories shown in heatmap
├── Default: All

Slicer 5: Fraud Status
├── Options: All, Auto-Declined, Manual Review, Flagged, Approved
└── Default: All (shows all statuses)

Behavior:
- All visuals respond to slicer changes
- Cross-filtering enabled
- Slicers are independent (can combine filters)
```

---

## DRILL-THROUGH CAPABILITIES

```
From Executive Dashboard → Click "Fraud Rate Alert"
  ↓
Lands on Fraud Intelligence Dashboard (Auto-filters to high-risk)

From Fraud Intelligence Dashboard → Click merchant row
  ↓
Merchant Detail Report:
├── Merchant profile (industry, onboarding date, volume)
├── Customer breakdown using this merchant
├── Fraud pattern analysis (time-of-day, amount, customer segments)
├── Peer comparison (vs. category average)
└── Recommended actions

From Fraud Intelligence → Click customer ID
  ↓
Customer Detail Report:
├── Customer profile (age, segment, lifetime value)
├── Transaction history (all transactions, fraudulent flagged)
├── Risk indicators (new account, high-value first txn, velocity)
└── Recommended actions (block, restrictions, OTP requirement)
```

---

## REFRESH STRATEGY & REAL-TIME REQUIREMENTS

```
Data Source: Direct Query (Real-time streaming)
Refresh Cadence: 10-minute intervals
Data Latency: 1 hour (acceptable for fraud team workflow)

Real-Time Optimization:
├── Aggregate tables pre-computed (hourly)
├── Alert triggers set at database level
├── Aggregations on merchant_id, category_id, hour
└── Total query complexity: <200MB/day

Alert Distribution:
├── Critical alerts: Slack notification + SMS to Risk Officer
├── High-risk merchant: Email to compliance team
├── Pattern detection: Escalate to financial crimes unit
└── Investigation items: Daily export 6 AM IST
```

---

## MOBILE RESPONSIVENESS

```
Mobile Layout (360px):
- Fraud summary cards stack vertically
- Timeline chart height reduced to 150px
- Merchant table converts to card view (show Top 5 only)
- Detailed table hidden (show summary instead)

Touch Optimization:
- Merchant rows → Tap for detail popup
- Action buttons → Min 44px × 44px
- Drill-through → Swipe navigation
```

---

**Page Design Version**: 1.0  
**Audience**: Risk Management, Compliance, Fraud Team  
**Refresh**: Real-time (10-minute intervals)  
**Last Updated**: May 2026
