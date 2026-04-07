# SQL Campaign Analysis – Executive Summary

**Author:** Vya Starchyk 
**Date:** 4.1.2026 
**Tools:** MySQL, SQL (JOINs, Aggregations, Window Functions)

---

## Business Problem

Marketing team ran 5 email campaigns in Q2-Q3 2024. Need to identify:
- Which campaigns drive highest conversions
- Which regions and customer segments respond best
- Monthly performance trends

---

## Data Overview

| Table | Rows | Description |
|-------|------|-------------|
| users | 20 | Customer information (region, plan type) |
| campaigns | 5 | Campaign details (offer type, value) |
| clicks | 25 | Click and conversion tracking |

---

## Results

### Campaign Performance

| Campaign | Clicks | Conversions | Conversion Rate |
|----------|--------|-------------|-----------------|
| Retention Deal | 4 | 3 | **75.00%** |
| Flash Sale | 6 | 3 | 50.00% |
| Referral Bonus | 5 | 2 | 40.00% |
| Summer Sale | 6 | 2 | 33.33% |
| Welcome Offer | 4 | 1 | 25.00% |

**Key finding:** Retention Deal outperforms all other campaigns by 25+ percentage points.

---

### Regional Performance

| Region | Clicks | Conversions | Conversion Rate |
|--------|--------|-------------|-----------------|
| East | 6 | 5 | **83.33%** |
| West | 7 | 3 | 42.86% |
| South | 6 | 2 | 33.33% |
| North | 6 | 1 | 16.67% |

**Key finding:** East region converts at 5x the rate of North region.

---

### Customer Plan Performance

| Plan Type | Clicks | Conversions | Conversion Rate |
|-----------|--------|-------------|-----------------|
| Standard | 9 | 5 | **55.56%** |
| Premium | 5 | 2 | 40.00% |
| Basic | 11 | 4 | 36.36% |

**Key finding:** Standard plan customers are most responsive to campaigns.

---

### Monthly Trends

| Month | Clicks | Conversions | Conversion Rate |
|-------|--------|-------------|-----------------|
| June 2024 | 12 | 5 | 41.67% |
| July 2024 | 9 | 3 | 33.33% |
| August 2024 | 4 | 3 | **75.00%** |

**Key finding:** August spike driven by Retention Deal campaign.

---

### Data Quality Check

| Check | Result |
|-------|--------|
| Users with no clicks | 0 rows |
| Orphaned clicks | 0 rows |
| Missing relationships | None |

**Conclusion:** Data is clean and reliable.

---

## Business Recommendations

| Priority | Recommendation | Rationale |
|----------|----------------|-----------|
| 1 | Scale Retention Deal campaign | 75% conversion rate |
| 2 | Target East region customers | 83% conversion rate |
| 3 | Focus on Standard plan users | 56% conversion rate |
| 4 | Investigate North region | Only 17% conversion |

---

## SQL Skills Demonstrated

| Skill | Query Used |
|-------|-----------|
| INNER JOIN | Combine clicks with users and campaigns |
| LEFT JOIN | Find users with no clicks (data quality) |
| GROUP BY | Calculate conversion rates by segment |
| Aggregations | COUNT, SUM, ROUND |
| Window Function | RANK() to rank campaign performance |
| Date Formatting | DATE_FORMAT for monthly trends |

---

## How to Reproduce

# 1. Create database and load data
mysql -u root -p < setup_database.sql

# 2. Run analysis queries
mysql -u root -p campaign_analysis < queries.sql

##Next Steps

    Run A/B test on Retention Deal vs Flash Sale

    Personalize offers for East region

    Test higher offer values for Basic plan customers

    Investigate North region low engagement

## Contact

**LinkedIn:** linkedin.com/in/vyastarchyk  
**GitHub:** github.com/vyastarchyk 

*Open to remote entry-level Data Analyst opportunities. Please connect on LinkedIn.*