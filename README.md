# Cohort Retention Analysis

SQL-based cohort analysis of user retention across acquisition channels (organic vs. promotional), built as a final project for a Data Analytics course.

---

## Project Overview

This project analyzes how user activity changes over time depending on the acquisition channel. The goal was to identify whether users acquired through promotional campaigns behave differently from organically acquired users — and what that means for long-term retention.

**Key question:** Do promo users retain at the same rate as organic users after the first months?

---

## Dataset

Two raw tables were used:

- `cohort_users_raw` — user signups with dates and a `promo_signup_flag` (0 = organic, 1 = promo)
- `cohort_events_raw` — user activity events with timestamps, event types, and revenue

**Data period:** January 2025 – June 2025  
**Total cohorts:** 6 monthly cohorts (January – June 2025)

---

## Methodology

### Data Cleaning
- Signup and event timestamps were stored in inconsistent formats (`.`, `/`, `-` separators; 2-digit and 4-digit years)
- Both date formats were normalized using `REPLACE`, `SPLIT_PART`, and `TO_DATE` with conditional logic
- Test events (`event_type = 'test_event'`) were excluded from the analysis

### Cohort Logic
- Users were grouped by their **signup month** (cohort month)
- For each user, a **month offset** was calculated — the number of months between signup and each subsequent activity month
- Retention rate = active users in month N / cohort size in month 0

### Segmentation
- Results are split by `promo_signup_flag` to compare organic vs. promo cohorts side by side

---

## Key Findings

| Channel | Retention trend |
|---|---|
| Organic (0) | Gradual, stable decline over 5 months |
| Promo (1) | Sharp drop after month 1-2 |

- Organic cohorts retained ~75% of users in month 1, declining to ~40% by month 5
- Promo cohorts dropped from ~60% in month 1 to under 10% by month 3 in some cohorts
- Promotions are effective for **rapid user acquisition** but result in lower long-term engagement
- Organic channels generate **more stable, higher-quality** user behavior over time

---

## Conclusion

The cohort analysis reveals a consistent decline in user activity over time across all groups. At the same time, user behavior varies by acquisition channel: organic cohorts show a more gradual retention drop-off, which may indicate higher product engagement. In contrast, users acquired through promotional campaigns show a sharper decline in activity after the first few months, which may point to situational interest or lower traffic quality. Thus, promotions are an effective tool for rapid user acquisition, but organic channels provide more stable long-term product engagement.

---

## Files

| File | Description |
|---|---|
| `cohort_analysis.sql` | Main SQL query — data cleaning, cohort logic, aggregation |
| `Final_project.xlsx` | Pivot tables and retention rate dashboard |

---

## Tools Used

- **SQL** (PostgreSQL / BigQuery syntax)
- **Microsoft Excel** — pivot tables, cohort matrix, retention visualization

---

## Skills Demonstrated

- Complex date parsing and data normalization in SQL
- Cohort analysis with `DATE_TRUNC` and `AGE` functions
- Segmentation and comparative analysis
- Data storytelling and insight communication
