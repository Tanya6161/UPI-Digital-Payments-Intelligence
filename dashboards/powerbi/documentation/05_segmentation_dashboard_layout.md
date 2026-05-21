# Customer Segmentation Analytics Dashboard
## Page 5 - Customer Insight & Growth Strategy

---

## DASHBOARD OBJECTIVE
Understand customer cohorts, predict churn risk, and drive retention/growth strategies. Answer: "What customer segments drive value? Which need retention? Where's growth potential?"

---

## TARGET AUDIENCE

- Chief Product Officer (Strategy, feature prioritization)
- Marketing Manager (Campaign targeting, personalization)
- Growth Lead (Expansion strategy, unit economics)
- Customer Success Team (Retention programs)

---

## PAGE LAYOUT

**Canvas**: 1920 × 1080  
**Refresh**: Weekly (Sunday 10:00 PM IST)  
**Data Source**: DIM_CUSTOMERS (segmentation clusters from ML model)  

---

## DESIGN THEME (GROWTH-FOCUSED)

```
Color Palette:
├── Segment 0 (Premium): #00D4FF (Cyan - High Value)
├── Segment 1 (Growth): #7C3AED (Purple - Rising)
├── Segment 2 (Churn-Risk): #FFB800 (Amber - At Risk)
├── Segment 3 (Mainstream): #10B981 (Green - Stable)
├── Background: #0F1419 (Navy)
└── Text: #FFFFFF (White)

Visual Style:
├── Segment icons for quick identification
├── Comparative bars (vs. platform average)
└── Trend indicators (growth trajectory)
```

---

## SECTION 1: SEGMENT OVERVIEW (Row 1)

**Grid**: Cols 1-12, Rows 1-1.5 | Height: 100px  

### 4-Segment Summary Cards

```
SEGMENT 0: PREMIUM HIGH-VALUE
┌──────────────────────────┐
│ 💎 PREMIUM SEGMENT      │
│ Size: 125 customers      │
│ (24.8% of customer base) │
│ Avg Monthly Spend: ₹3,400│
│ CLV: ₹142,000 (3-yr)    │
│ Retention: 94.2%        │
│ Status: ✓ HEALTHY       │
└──────────────────────────┘

DAX:
- Segment_0_Count = CALCULATE([Total_Active_Customers], [segment] = 0)
- Segment_0_Pct = [Segment_0_Count] / [Total_Active_Customers]
- Segment_0_Spend = CALCULATE([Total_Revenue], [segment] = 0)
- Segment_0_Avg_Monthly = [Segment_0_Spend] / 12  // Divide by months in year
- Retention_Rate = 94.2%  // From ML model output

Color: 🔵 #00D4FF (Premium = Cyan)
Recommendation: "GROW" - High-value, loyal base
Strategy: Premium features, VIP support, early access to new features

---

SEGMENT 1: GROWTH POTENTIAL
┌──────────────────────────┐
│ 🚀 GROWTH SEGMENT       │
│ Size: 125 customers      │
│ (24.8% of customer base) │
│ Avg Monthly Spend: ₹3,054│
│ CLV: ₹98,000 (3-yr)     │
│ Retention: 78.3%        │
│ Status: ↑ IMPROVING     │
└──────────────────────────┘

Characteristics:
- Younger customers (avg age 28)
- Higher transaction frequency (4-5x/week)
- Consistent growth trajectory
- Responsive to promotions

Color: 🟣 #7C3AED (Growth = Purple)
Recommendation: "NURTURE" - High growth potential
Strategy: Gamification, referral programs, tier progression incentives

---

SEGMENT 2: CHURN-RISK
┌──────────────────────────┐
│ ⚠️ RETENTION FOCUS      │
│ Size: 112 customers      │
│ (22.2% of customer base) │
│ Avg Monthly Spend: ₹2,768│
│ CLV: ₹52,000 (3-yr)     │
│ Retention: 42.1%        │
│ Status: ↓ DECLINING     │
└──────────────────────────┘

Risk Indicators:
- Reduced engagement (3/month → 1/month trend)
- 60-day inactivity risk: 34% of segment
- Price sensitivity: Respond only to >30% discounts

Color: 🟠 #FFB800 (Churn-Risk = Amber)
Recommendation: "RESCUE" - Prevent churn
Strategy: Win-back campaigns, usage reminders, personalized offers, feedback surveys

---

SEGMENT 3: MAINSTREAM STABLE
┌──────────────────────────┐
│ 📊 MAINSTREAM BASE      │
│ Size: 138 customers      │
│ (27.4% of customer base) │
│ Avg Monthly Spend: ₹2,464│
│ CLV: ₹78,000 (3-yr)     │
│ Retention: 71.2%        │
│ Status: → STABLE        │
└──────────────────────────┘

Characteristics:
- Stable, reliable revenue source
- Consistent monthly spending
- Moderate frequency (2-3 txns/week)
- Baseline segment for platform

Color: 🟢 #10B981 (Mainstream = Green)
Recommendation: "MAINTAIN" - Steady cash cow
Strategy: Reliable service quality, occasional feature updates, standard support

---

KEY PLATFORM INSIGHTS:
├── Total Active Customers: 500 (500-600 clustered by ML model)
├── Total Segment Revenue: ₹14.5 Cr monthly
├── Weighted Avg CLV: ₹92,500 (across all segments)
├── Portfolio Risk: 22.2% churn-risk segment = ₹730Lk risk
└── Growth Opportunity: 24.8% premium segment + 24.8% growth = 49.6% high-value focus

Segment Migration:
┌─────────────────────────────┐
│ Quarterly Movement (Last 3mo)│
├─────────────────────────────┤
│ Segment 0 ← 3 from Seg 1    │ (Upgrade)
│ Segment 1 → 2 to Seg 0      │ (Uplift working)
│ Segment 2 → 5 to Seg 3      │ (Some recovery)
│ Segment 3 ← 1 from Seg 2    │ (Upgrade)
└─────────────────────────────┘
Inference: Segments are fluid; targeted interventions work
```

---

## SECTION 2: SEGMENT REVENUE COMPOSITION (Row 2)

**Grid**: Cols 1-6, Rows 2-3 | Height: 250px  
**Visual**: Stacked area chart (revenue by segment over 12 months)  

### Monthly Revenue Trend by Segment

```
Area Chart (Stacked):
X-Axis: Month (Jan 2025 - May 2026)
Y-Axis: Revenue (₹ Crores)
Areas: Color-coded by segment (Cyan, Purple, Amber, Green)

Stacking Order (Bottom to Top):
1. Segment 0 (Premium): Bottom layer = Foundation revenue
2. Segment 1 (Growth): Growing layer = Expansion engine
3. Segment 3 (Mainstream): Stable middle = Core business
4. Segment 2 (Churn-Risk): Top layer = At-risk revenue

Visual Insights:
├── Segment 0 revenue: ₹4.2 Cr/month (steady, premium customers sticky)
├── Segment 1 revenue: ₹3.8 Cr/month (growing, +8% quarter)
├── Segment 3 revenue: ₹3.4 Cr/month (stable, no growth but reliable)
└── Segment 2 revenue: ₹3.1 Cr/month (declining -12% quarter, churn impact)

Trend Lines & Annotations:
├── Segment 0: Flat trend (good - loyal premium base)
├── Segment 1: ↑ Slight uptrend (growth working)
├── Segment 3: → Flat trend (stagnant, needs growth initiatives)
└── Segment 2: ↓ Downtrend (churn accelerating, urgent action needed)

Data Labels:
May 2026 breakdown:
- Seg 0: ₹4.2 Cr (28.9%)
- Seg 1: ₹3.8 Cr (26.2%)
- Seg 3: ₹3.4 Cr (23.4%)
- Seg 2: ₹3.1 Cr (21.4%) ← Red flag

Embedded Recommendation:
"⚠️ Segment 2 revenue declining. If churn continues, expect -₹400Lk impact by Q3.
→ Activate retention campaign immediately."
```

---

## SECTION 3: CUSTOMER LIFETIME VALUE MATRIX (Row 2-3, Right)

**Grid**: Cols 7-12, Rows 2-3 | Height: 250px  
**Visual**: 2x2 Scatter plot (Value vs. Growth Rate)  

### Segment Positioning Matrix

```
                                   HIGH GROWTH
                                       ↑
            SEGMENT 1 (🟣)  SEGMENT 0 (🔵)
(Low Value,  •48K CLV        •142K CLV
 High Growth)•+8% growth     •Flat growth
             •125 customers   •125 customers
                              
                              │
    ←─────────────────────────┼─────────────────────→ HIGH VALUE
(Low Value,                   │
 Low Growth)  SEGMENT 2 (🟠) │ SEGMENT 3 (🟢)
             •52K CLV        │ •78K CLV
             •-12% growth    │ •Flat growth
             •112 customers  │ •138 customers
                                   
                                    LOW GROWTH
                                       ↓

QUADRANT ANALYSIS:

┌── SEGMENT 0: "CASH COWS" (High Value, Low Growth)
│   Strategy: DEFEND & GROW
│   ├─ Protect against churn (premium support, exclusive features)
│   ├─ Upsell adjacent services (higher limits, international)
│   ├─ Referral incentives (premium to premium)
│   └─ LTV improvement: +25% potential (₹142K → ₹177K)

├── SEGMENT 1: "RISING STARS" (Medium Value, High Growth)
│   Strategy: NURTURE & INVEST
│   ├─ Remove friction (faster onboarding, lower minimums)
│   ├─ Feature adoption programs
│   ├─ Community building (forums, events)
│   └─ LTV improvement: +40% potential (₹98K → ₹137K by moving to Seg 0)

├── SEGMENT 2: "PROBLEM CHILD" (Low Value, Negative Growth)
│   Strategy: RESCUE OR RELEASE
│   ├─ Win-back campaigns (personalized, incentivized)
│   ├─ Usage reminders + onboarding refresh
│   ├─ Churn exit surveys (understand why leaving)
│   └─ LTV improvement: +20% if 50% churn prevention (₹52K → ₹62K)

└── SEGMENT 3: "STEADY STATE" (Medium Value, No Growth)
    Strategy: ENGAGE & UPGRADE
    ├─ Segment 3 → Segment 1 pathway (promote growth features)
    ├─ Batch operations (higher volumes)
    ├─ Platform community features
    └─ LTV improvement: +15% (₹78K → ₹90K)

Bubble Chart Features:
├── Bubble size = Segment size (125, 125, 112, 138)
├── Bubble color = Segment color code
├── X-axis: CLV (₹0 - ₹150K range)
├── Y-axis: Growth Rate (-15% to +15% range)
└── Quadrant lines: At median values

Hover Tooltip:
- Segment name
- Customer count
- Current CLV
- Growth rate (YoY %)
- Primary metric (Retention %, Frequency, Avg spend)
- Recommended action

Action Buttons Below Chart:
[DETAILED SEGMENT ANALYSIS] → Drill to individual customer profiles
[EXPORT RETENTION PROGRAM] → Generate target list for campaigns
[VIEW MIGRATION RULES] → How customers move between segments
```

---

## SECTION 4: CUSTOMER ENGAGEMENT METRICS (Row 4)

**Grid**: Cols 1-12, Rows 4-4.5 | Height: 180px  
**Visual**: Grouped bar chart (Engagement comparison across segments)  

### Engagement Metrics Comparison

```
Metrics Displayed (Horizontal bars):
┌──────────────────────────────────────────────────────────────┐
│ METRIC: Monthly Avg Transactions (Count)                    │
├──────────────────────────────────────────────────────────────┤
│ Platform Avg: 45 txns/customer/month                        │
│ Segment 0: ████████████░ 72 txns (+60% above avg)          │
│ Segment 1: █████████░░░░ 52 txns (+15% above avg)          │
│ Segment 3: ███████░░░░░░ 48 txns (+6% above avg)           │
│ Segment 2: █████░░░░░░░░ 32 txns (-29% below avg) ⚠️        │
│                                                              │
│ METRIC: Avg Transaction Value (₹)                          │
├──────────────────────────────────────────────────────────────┤
│ Platform Avg: ₹1,247                                        │
│ Segment 0: ░░░░░░░████░ ₹3,400 (+173% above avg)          │
│ Segment 1: ░░░░░████░░░ ₹3,054 (+145% above avg)          │
│ Segment 3: ░░░████░░░░░ ₹2,464 (+98% above avg)           │
│ Segment 2: ░░████░░░░░░ ₹2,768 (+122% above avg) 👍        │
│                                                              │
│ METRIC: Days Since Last Transaction (Recency)              │
├──────────────────────────────────────────────────────────────┤
│ Platform Avg: 8 days                                        │
│ Segment 0: ░ 3 days (Very active, ideal)                  │
│ Segment 1: ░░ 4 days (Highly engaged)                     │
│ Segment 3: ░░░ 7 days (Moderate engagement)               │
│ Segment 2: ░░░░░░░░░░ 18 days ⚠️ (Disengaged)             │
│                                                              │
│ METRIC: Retention Rate (12-month)                          │
├──────────────────────────────────────────────────────────────┤
│ Platform Avg: 71.4%                                        │
│ Segment 0: ████████████░ 94.2% ✓ (Excellent)              │
│ Segment 1: ██████████░░░░ 78.3% (Good)                    │
│ Segment 3: █████████░░░░░ 71.2% (Acceptable)              │
│ Segment 2: ████░░░░░░░░░ 42.1% ⚠️ (Critical churn)         │
│                                                              │
└──────────────────────────────────────────────────────────────┘

Color Coding:
├── Above platform avg: Green bar
├── Near platform avg: Gray bar
└── Below platform avg: Red bar ⚠️

Key Insight Boxes:
┌────────────────────────────────────────┐
│ 💡 KEY INSIGHTS:                       │
├────────────────────────────────────────┤
│ ✓ Segment 0: Premium customers        │
│   - Highest engagement (72 txns/mo)    │
│   - Lowest days-since-last (3 days)    │
│   - Highest retention (94.2%)          │
│   → Invest in growing this segment     │
│                                        │
│ ⚠️ Segment 2: At-risk segment          │
│   - Lowest engagement (32 txns/mo)     │
│   - Highest recency (18 days)          │
│   - Lowest retention (42.1%)           │
│   → Activate win-back campaign ASAP   │
│                                        │
│ 🚀 Segment 1: Growth trajectory        │
│   - Good engagement (52 txns/mo)       │
│   - High transaction value (₹3,054)    │
│   - Good retention (78.3%)             │
│   → Remove friction, expand features   │
│                                        │
└────────────────────────────────────────┘

Hover Tooltips:
├── Show segment definition
├── Compare to other segments
├── Trend (improving/declining)
└── Recommended interventions
```

---

## SECTION 5: CHURN RISK PREDICTIVE MODEL (Row 5)

**Grid**: Cols 1-6, Rows 5-5.5 | Height: 200px  
**Visual**: Risk gauge + customer risk distribution  

### Churn Prediction Model Output

```
Gauge Chart (Left):
Center Value: 28.3% (Platform churn rate in next 90 days if no action)

Gauge Segments:
├── 0-10%: Green (Healthy)
├── 10-25%: Cyan (Acceptable)
├── 25-40%: Amber (Warning) ← Current: 28.3%
└── 40-100%: Red (Critical)

Threshold Lines:
├── Current Platform Rate (28.3%): Dashed red
├── Target Rate (20%): Dashed green
└── Acceptable Range: 15-25%

Model Details:
├── Algorithm: Logistic Regression
├── Features: 15 (recency, frequency, last txn amount, etc.)
├── Training Data: 6 months history
├── Accuracy: 87.2%
├── Precision: 82.1% (can trust positive predictions)

Risk Distribution Histogram (Right):
Shows customer distribution by churn risk score (0-100)

```
                  Churn Risk Score Distribution
Frequency│
        │     ╱╲
        │    ╱  ╲
        │   ╱    ╲
        │  ╱      ╲
        │ ╱  ║     ╲         ╱╲
        │╱   ║      ╲       ╱  ╲
        └────┼───────┴─────┴────┴──── Risk Score
           Low     Med     High   Crit
      (0-25)   (25-50) (50-75) (75-100)

Categories:
├── Low Risk (0-25): 220 customers, 44% → Green zone
├── Medium Risk (25-50): 175 customers, 35% → Yellow zone
├── High Risk (50-75): 85 customers, 17% → Orange zone ← Intervention needed
└── Critical Risk (75-100): 20 customers, 4% → Red zone ← Immediate action

Metric Card Below:
"Segment 2 has 48% of customers in High/Critical risk zones
→ Estimated 3-month churn impact: ₹380Lk revenue loss
→ Intervention ROI: 3.2x (if 60% prevention rate)"

Action Recommendation:
"58% of Segment 2 customers at risk. Win-back campaign expected to recover 40-50%."
```

---

## SECTION 6: SEGMENT TARGETING MATRIX (Row 5, Right)

**Grid**: Cols 7-12, Rows 5-5.5 | Height: 200px  
**Visual**: Action recommendation table  

### Customer Segment: Recommended Actions

```
┌──────────────────────────────────────────────────────────────┐
│ SEGMENT 0 (Premium)           │ SEGMENT 1 (Growth)           │
│━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┃━━━━━━━━━━━━━━━━━━━━━━━━━━━┃
│ Size: 125 customers           │ Size: 125 customers          │
│ Revenue: ₹4.2 Cr/month        │ Revenue: ₹3.8 Cr/month      │
│ At-Risk: 5.8% (critical low)  │ At-Risk: 21.7% (monitor)    │
│                               │                              │
│ ACTIONS:                      │ ACTIONS:                     │
│ ☑️ VIP Concierge Support      │ ☑️ Feature Adoption Program │
│ ☑️ Exclusive Early Access     │ ☑️ Referral Bonus (₹500)   │
│ ☑️ Higher Limits (no cap)     │ ☑️ Gamification Badges      │
│ ☑️ Quarterly Business Review  │ ☑️ Community Engagement     │
│ ☑️ International Expansion    │ ☑️ Tier Progression Path    │
│                               │                              │
│ SUCCESS METRICS:              │ SUCCESS METRICS:             │
│ • Retention: Target 97%       │ • Growth: Target +15% MoM   │
│ • NPS: Target >70             │ • Migration to Seg 0: 10%   │
│ • Revenue Growth: +5%/month   │ • NPS: Target >50           │
│ • Churn Prevention: Nil       │ • Retention: Target 85%     │
└──────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────┐
│ SEGMENT 2 (Churn-Risk)        │ SEGMENT 3 (Mainstream)       │
│━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┃━━━━━━━━━━━━━━━━━━━━━━━━━━━┃
│ Size: 112 customers           │ Size: 138 customers          │
│ Revenue: ₹3.1 Cr/month (↓)    │ Revenue: ₹3.4 Cr/month (→) │
│ At-Risk: 57.1% (URGENT)       │ At-Risk: 28.9% (moderate)   │
│                               │                              │
│ ACTIONS (WIN-BACK):           │ ACTIONS (NURTURE):          │
│ ☑️ Personalized Re-engagement │ ☑️ Feature Bundling         │
│ ☑️ Special Offer (30% off)    │ ☑️ Batch Operations Feature │
│ ☑️ Usage Reminders (SMS+Email)│ ☑️ Partner Integrations     │
│ ☑️ Churn Survey + Feedback    │ ☑️ Loyalty Rewards (0.5%)  │
│ ☑️ Segment 3 Upgrade Path     │ ☑️ Upgrade to Growth Track  │
│ ☑️ Root Cause Analysis        │                              │
│                               │                              │
│ SUCCESS METRICS:              │ SUCCESS METRICS:             │
│ • Churn Prevention: 50% goal  │ • Engagement: +20% MoM      │
│ • Win-back Rate: Target 35%   │ • Revenue Growth: +8% MoM   │
│ • Upgrade to Seg 3: 20%       │ • Migration to Seg 1: 15%   │
│ • Revenue Recovery: ₹150Lk    │ • Retention: Target 80%     │
│ • NPS: Improve from 35 → 45   │ • NPS: Target >55           │
└──────────────────────────────────────────────────────────────┘

Campaign Timeline:
Week 1 (NOW): Launch Segment 2 win-back campaign
Week 2: Activate Segment 3 growth feature rollout
Week 3: Premium customer loyalty event (Segment 0 retention)
Week 4: Growth segment referral program launch (Segment 1)

Expected Impact (90-day projection):
├── Segment 0: +₹20Lk revenue (premium upsell)
├── Segment 1: +₹45Lk revenue (growth acceleration)
├── Segment 2: -₹25Lk prevented loss (churn mitigation)
└── Segment 3: +₹35Lk revenue (upgrade migration)
TOTAL NET: +₹75Lk incremental revenue (5.2% portfolio growth)
```

---

## SECTION 7: SEGMENT MIGRATION FUNNEL (Row 6-7)

**Grid**: Cols 1-12, Rows 6-7.5 | Height: 280px  
**Visual**: Sankey diagram showing customer flow between segments  

### Quarterly Segment Migration (Actual Movement)

```
Movement Flow (3-Month Historical):

JAN-MAR COHORT (500 customers start)
                            ┌──→ Segment 0: 125 +3 (2.4%)
    START: 500             ─┼──→ Segment 1: 125 +2 (1.6%)
    │                      ─┼──→ Segment 2: 112 -5 (4.5% churn out)
    └─ COHORT ─────────────┤
         │                 └──→ Segment 3: 138 +1 (0.7%)
         │                   + 0 New customers
         └─ CHURN: 22 (4.4% absolute churn)

Segment-Level Changes:
Segment 0 (Premium):
├── Started: 122 customers
├── Inflow: +3 from Segment 1 (upgrade)
├── Outflow: -1 (unexpected churn, very rare)
├── Net Change: +2 customers (+1.6% growth)
└── Status: STABLE & HEALTHY

Segment 1 (Growth):
├── Started: 127 customers
├── Inflow: +2 from Segment 3 (natural upgrade)
├── Outflow: -3 to Segment 0 (successful upgrade)
├── Net Change: -1 customer (-0.8% decline)
└── Status: MIGRATION HUB (good - customers moving up)

Segment 2 (Churn-Risk):
├── Started: 117 customers
├── Inflow: 0 (no one enters this segment willingly)
├── Outflow: -5 to churn (4.3% quarterly churn)
├── Outflow: 0 to upgrade (stuck segment)
├── Net Change: -5 customers (-4.3% decline)
└── Status: CRITICAL - No upward mobility, only churn

Segment 3 (Mainstream):
├── Started: 137 customers
├── Inflow: 0 from churn recovery
├── Outflow: -2 to Segment 1 (upgrade)
├── Outflow: 0 to other segments
├── Net Change: +1 net (from new customers)
└── Status: STABLE - Low mobility, steady cash flow

Sankey Diagram Visualization:
```
              Q2 Start        Q3 Start
              (Jan)           (Apr)

    Seg 0 ──┐                ┌─→ Seg 0 (125)
            │  ╱╲ +3         │
    Seg 1 ──┼─╱  ╲───────────┼─→ Seg 1 (124)
   (127)    │     ╲     -1   │
            │      ╲─→ Seg 2 ┼─→ Seg 2 (112) ↓ Churn -5
    Seg 2 ──┤            +0  │
   (117)    │                │
            │  -5 (Churn)    │
    Seg 3 ──┴─────────────→ CHURN (22 total)
            ↓
           NEW: +22

Key Flow Statistics:
├── Upward Flow (Upgrade): 5 customers (1% total upgrade rate)
├── Downward Flow (Churn): 5 customers (1% visible churn)
├── Lateral Flow (Same Segment): 490 customers (98%)
├── New Entry: 0 new customers added to segments

Problem Areas:
⚠️ Segment 2: NO upward flow (no path to improve)
   → Why? Engagement too low to be eligible for upgrades
   → Fix: Create explicit recovery path (incentivized re-engagement)

⚠️ New Customers: Added to Segment 3 (mainstream, not Growth)
   → Why? Default classification
   → Optimize: Segment new customers better, recognize high-potential new users

Success Areas:
✓ Segment 0-1 Flow: Good upward mobility
✓ Churn mostly contained (4.4% is acceptable)
✓ Most customers sticky (98% stay in same segment quarterly)

Quarterly Target (Q3):
├── Increase Seg 0: +5% growth (125 → 131)
├── Stabilize Seg 1: Maintain 125, improve retention
├── Recover Seg 2: -2% net churn (target 110 from 112, better than current 4.3%)
└── Grow Seg 3: +8% from new customer acquisition (138 → 149)

Migration Mechanics (How to improve):
1. Identify blockers to upgrade (engagement, feature adoption)
2. Create explicit upgrade programs (special offers, feature unlocks)
3. Automate segment reassessment (monthly vs. quarterly)
4. Remove friction from Segment 2 → Segment 3 recovery path
```

---

## SECTION 8: SEGMENT DEEP DIVE DETAIL TABLE (Row 8-9)

**Grid**: Cols 1-12, Rows 8-9.5 | Height: 280px  
**Visual**: Drill-through interactive table  

### Top Customers by Segment + Churn Risk

```
Display: 4 tabs (one per segment), showing top 10 customers

TAB 1: SEGMENT 0 (Premium Customers)
┌────────────────────────────────────────────────────────────┐
│ Rank │ Cust ID │ Monthly Spend │ Frequency │ Risk   │ Act  │
├────────────────────────────────────────────────────────────┤
│  1   │ C48291  │ ₹8,450        │ 87 txns   │ 2.1%   │ ✓    │
│  2   │ C55690  │ ₹7,920        │ 82 txns   │ 3.2%   │ ✓    │
│  3   │ C21445  │ ₹7,680        │ 75 txns   │ 1.8%   │ ✓    │
│  4   │ C33821  │ ₹7,240        │ 68 txns   │ 5.1%   │ ⚠️   │ ← At risk!
│  5   │ C12003  │ ₹6,890        │ 64 txns   │ 1.5%   │ ✓    │
│  ... │ ...     │ ...           │ ...       │ ...    │ ...  │
│ 125  │ C99234  │ ₹2,340        │ 22 txns   │ 24.3%  │ ⚠️⚠️ │
└────────────────────────────────────────────────────────────┘

TAB 2: SEGMENT 1 (Growth Customers)
├─ Sorted by: Monthly Spend (DESC)
└─ Top action: Feature adoption program

TAB 3: SEGMENT 2 (Churn-Risk Customers) ← High Priority
┌────────────────────────────────────────────────────────────┐
│ Rank │ Cust ID │ Monthly Spend │ Last Txn  │ Risk  │ Action │
├────────────────────────────────────────────────────────────┤
│  1   │ C44522  │ ₹3,100 (was) │ 28d ago   │ 87%   │ WIN-BACK
│  2   │ C33944  │ ₹2,890 (was) │ 35d ago   │ 92%   │ WIN-BACK
│  3   │ C77810  │ ₹2,450 (was) │ 22d ago   │ 73%   │ ENGAGE
│  ... │ ...     │ ...          │ ...       │ ...   │ ...
│ 112  │ C55612  │ ₹800  (was)  │ 118d ago  │ 98%   │ LOST
└────────────────────────────────────────────────────────────┘

TAB 4: SEGMENT 3 (Mainstream Customers)
├─ Sorted by: Growth Potential
└─ Top action: Upgrade incentive program

Interactive Features:
1. Click customer → Opens profile view:
   ├─ Full transaction history
   ├─ Reason for segment classification
   ├─ Feature adoption score
   ├─ Sentiment analysis (from surveys, support interactions)
   └─ Recommended action (specific to customer + segment)

2. Export buttons:
   ├─ [Export Segment 2 for Win-Back Campaign] → CSV of 112 customers
   ├─ [Export Segment 0 for VIP Program] → CSV of 125 customers
   └─ [Export Upgrade Candidates] → Top 30 from Seg 1,3 ready for Seg 0 jump

3. Bulk Actions:
   ├─ [Add to Win-Back Campaign] (Segment 2)
   ├─ [Trigger Feature Demo] (Segment 1/3)
   └─ [Schedule Retention Call] (Risk > 50%)

4. Sort/Filter:
   ├─ Sort by: Spend, Frequency, Recency, Churn Risk
   └─ Filter by: Risk band, Spend bucket, Activity level
```

---

## SLICER CONFIGURATION (Row 0)

```
Slicer 1: Segment Filter (Default: All)
├─ Options: Seg 0, Seg 1, Seg 2, Seg 3, All
└─ Visual: Colored buttons (matching segment colors)

Slicer 2: Date Range (Default: Last 90 days)
├─ Presets: 30d, 90d, 6m, 1y
└─ Custom date picker

Slicer 3: Churn Risk Level (Default: All)
├─ Options: Low, Medium, High, Critical, All
└─ Visual: Radio buttons

Behavior:
- All visuals update based on selected segment
- Cross-filtering enabled
- One segment selected = focused view
- All segments selected = portfolio view
```

---

## RECOMMENDED ACTIONS SUMMARY

```
IMMEDIATE (This Week):
☑️ Launch Segment 2 Win-Back Campaign
   └─ 112 customers, estimated ₹150K recovery if 50% reactivation
☑️ VIP Check-in Call with Segment 0 at-risk (C33821)
   └─ 1 customer, ₹7.2K/month recurring, 5.1% churn risk

SHORT-TERM (This Month):
☑️ Segment 3 → Segment 1 Upgrade Program
   └─ Target 20 customers, expected ₹45K incremental revenue
☑️ Segment 1 Referral Program Launch
   └─ Leverage high engagement (52 txns/mo) for growth

STRATEGIC (This Quarter):
☑️ Root Cause Analysis: Why Segment 2 customers churn
   └─ Surveys, support ticket analysis, feature adoption gaps
☑️ Predictive Model Refinement: Improve churn prediction to 90% accuracy
   └─ Add behavioral features, transaction anomalies

Expected 90-Day Impact:
├── Revenue growth: +₹75 Lk (+5.2% portfolio)
├── Churn reduction: -50% in Segment 2
├── Segment 0 growth: +5 customers (net upward mobility)
└── Customer satisfaction: NPS improvement across all segments
```

---

**Page Design Version**: 1.0  
**Audience**: Product, Marketing, Growth, Customer Success  
**Refresh**: Weekly (Sunday 10:00 PM IST)  
**Last Updated**: May 2026
