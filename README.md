# SQL Campaign Analysis – Marketing Performance

**Author:** [Your Name]  
**Tools:** MySQL, SQL (JOINs, Aggregations, Window Functions)

---

## Project Overview

Analyzed 5 email marketing campaigns to identify which campaigns, regions, and customer segments drive the highest conversion rates.

**Key Question:** Which marketing campaigns perform best, and for which customers?

**Answer:** Retention Deal campaign achieved 75% conversion; East region converted at 83%.

---

## Dataset

| File | Rows | Description |
|------|------|-------------|
| `users.csv` | 20 | Customer information (region, plan type, join date) |
| `campaigns.csv` | 5 | Campaign details (offer type, offer value, send date) |
| `clicks.csv` | 25 | Click tracking (which user clicked which campaign, converted or not) |

### Database Schema

┌─────────────┐ ┌─────────────┐ ┌─────────────┐
│ users │ │ campaigns │ │ clicks │
├─────────────┤ ├─────────────┤ ├─────────────┤
│ user_id (PK)│ │campaign_id(PK) │ click_id(PK)│
│ email │ │campaign_name│ │ user_id (FK)│
│ region │ │ send_date │ │campaign_id(FK)
│ join_date │ │ offer_type │ │ click_date │
│ plan_type │ │ offer_value │ │ converted │
└─────────────┘ └─────────────┘ └─────────────┘


---

## Key Findings

| Metric | Result |
|--------|--------|
| Best campaign | Retention Deal – 75.00% conversion |
| Best region | East – 83.33% conversion |
| Best customer plan | Standard – 55.56% conversion |
| Data quality | 100% clean (no missing relationships) |
| Monthly trend | August spike at 75% (Retention Deal) |

### Campaign Performance Table

| Campaign | Conversion Rate |
|----------|-----------------|
| Retention Deal | 75.00% |
| Flash Sale | 50.00% |
| Referral Bonus | 40.00% |
| Summer Sale | 33.33% |
| Welcome Offer | 25.00% |

### Regional Performance Table

| Region | Conversion Rate |
|--------|-----------------|
| East | 83.33% |
| West | 42.86% |
| South | 33.33% |
| North | 16.67% |

---

## SQL Queries Included

| # | Query | Skills Demonstrated |
|---|-------|---------------------|
| 1 | Basic JOIN – click data with user/campaign info | INNER JOIN, LIMIT |
| 2 | Conversion rate by campaign | GROUP BY, COUNT, SUM, ROUND |
| 3 | Conversion rate by region | GROUP BY, aggregation |
| 4 | Conversion rate by plan type | GROUP BY, aggregation |
| 5 | Campaign performance ranking | RANK() window function |
| 6 | Data quality – users with no clicks | LEFT JOIN, IS NULL |
| 7 | Monthly conversion trends | DATE_FORMAT, GROUP BY |

---

## How to Reproduce

### Prerequisites

- MySQL installed (Version 8.0+)
- MySQL credentials (username/password)

### Steps

# 1. Create database and load data
mysql -u root -p campaign_analysis < setup_database.sql

# 2. Run analysis queries
mysql -u root -p campaign_analysis < queries.sql

# 3. Or run queries interactively
mysql -u root -p campaign_analysis
SOURCE queries.sql;

##Quick Test

After loading data, run this query to verify:

SELECT COUNT(*) FROM users;
-- Expected: 20

SELECT COUNT(*) FROM campaigns;
-- Expected: 5

SELECT COUNT(*) FROM clicks;
-- Expected: 25

##Repository Structure

project2-sql-campaign-analysis/
├── README.md                 # This file
├── report.md                 # Executive summary with recommendations
├── queries.sql               # All 7 SQL queries
├── data/
│   ├── users.csv             # Customer data (20 rows)
│   ├── campaigns.csv         # Campaign data (5 rows)
│   └── clicks.csv            # Click tracking (25 rows)
└── .gitignore                # Git ignore file

##Skills Demonstrated
Skill	How Shown
INNER JOIN	Combined clicks with users and campaigns
LEFT JOIN	Data quality check (users with no clicks)
GROUP BY	Conversion rates by segment
Aggregations	COUNT, SUM, ROUND
Window Function	RANK() to rank campaign performance
Date formatting	DATE_FORMAT for monthly trends
Data validation	NULL checking, orphaned records

##Business Recommendations

    Scale Retention Deal – Highest performing campaign (75% conversion)

    Target East region – 83% conversion vs 42% average elsewhere

    Focus on Standard plan customers – 56% conversion rate

    Investigate North region – Only 17% conversion (below average)

## Future Improvements

    Run A/B test on Retention Deal vs Flash Sale

    Personalize offers for East region

    Test higher offer values for Basic plan customers

    Add cost-per-conversion analysis

## Contact

**LinkedIn:** linkedin.com/in/vyastarchyk  
**GitHub:** github.com/vyastarchyk 

*Open to remote entry-level Data Analyst opportunities. Please connect on LinkedIn.*

##  License

This project is for portfolio purposes only. Synthetic data – no real customer information.