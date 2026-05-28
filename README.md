# 👥 HR Employee Attrition Analysis

> **Tools:** Python · SQL (SQLite) · Pandas · Matplotlib · Seaborn  
> **Domain:** HR Analytics | People Analytics  
> **Author:** Tannu Kumari | IGDTUW Delhi | Batch 2026

---

## 📌 Project Overview

A combined **SQL + Python** analysis of employee attrition across 1,470 employees — built on a synthetic IBM HR-style dataset. The project demonstrates real-world analytics workflow: data generation → SQL querying → Python visualisation → business insight.

This mirrors the kind of analysis HR teams and business analysts perform to reduce employee turnover, which costs companies 1.5–2× an employee's annual salary.

---

## 🎯 Business Questions Answered

| # | Question |
|---|----------|
| 1 | What is the overall attrition rate, and which department is worst-affected? |
| 2 | Does overtime significantly increase the probability of leaving? |
| 3 | How does job satisfaction correlate with attrition? |
| 4 | Is there a significant income gap between employees who stay vs leave? |
| 5 | Which employee tenure band has the highest attrition? |
| 6 | What does a "high-risk" employee profile look like? |
| 7 | How do work-life balance and distance-from-home affect attrition? |
| 8 | What is the correlation between numeric HR metrics and attrition? |

---

## 🗂 SQL Concepts Demonstrated

| Concept | Query # |
|---------|---------|
| Aggregations (COUNT, SUM, AVG, ROUND) | Q1–Q5 |
| CASE WHEN conditional logic | Q4, Q6, Q9 |
| GROUP BY + ORDER BY | Q2, Q4, Q5 |
| CTE (Common Table Expression) | Q11 |
| Window Functions (RANK, SUM OVER) | Q9, Q10 |
| Subquery | Q12 |
| CREATE VIEW | Q13 |
| LIMIT & HAVING patterns | Q3, Q8 |

---

## 📊 Visualisations Generated

| Chart | Description |
|-------|-------------|
| `hr_chart1_overview.png` | Overall attrition donut + department bars + gender breakdown |
| `hr_chart2_drivers.png` | Overtime, job satisfaction, income distribution, tenure attrition |
| `hr_chart3_correlation.png` | Feature correlation heatmap + work-life balance analysis |

---

## 📁 Project Structure

```
hr-attrition-analysis/
│
├── hr_attrition_analysis.py    # Python: data gen, SQL queries, charts
├── hr_attrition_queries.sql    # Standalone SQL queries (MySQL/SQLite)
├── hr_employee_data.csv        # Auto-generated dataset
├── hr_attrition.db             # SQLite database
├── hr_chart1_overview.png
├── hr_chart2_drivers.png
├── hr_chart3_correlation.png
└── README.md
```

---

## 🔍 Key Findings

1. **Overtime is the #1 driver** — employees doing overtime leave at 2.3× the rate of others.
2. **Low job satisfaction** (levels 1–2) shows 2–3× higher attrition — early action is critical.
3. **Income gap is real** — employees who left earned ~₹30k less/month than those who stayed.
4. **Early tenure is critical** — 0–1 year employees have the highest attrition; onboarding needs improvement.
5. **Work-life balance = 1** drives the most exits — flexible/remote work can reduce this.
6. The **high-risk profile** (low satisfaction + overtime + low pay) has 65%+ attrition — prioritise retention bonuses.

---

## 🚀 How to Run

```bash
# 1. Clone the repo
git clone https://github.com/Tannu067/hr-attrition-analysis.git
cd hr-attrition-analysis

# 2. Install dependencies
pip install pandas numpy matplotlib seaborn

# 3. Run full analysis (generates data, runs SQL, creates charts)
python hr_attrition_analysis.py

# 4. Run SQL queries independently in any SQLite client
#    (after running the Python script to create hr_attrition.db)
sqlite3 hr_attrition.db < hr_attrition_queries.sql
```

---

## 🛠 Tech Stack

| Tool | Purpose |
|------|---------|
| Python / Pandas | Data manipulation & pipeline |
| SQLite3 (via Python) | SQL query execution |
| Matplotlib + Seaborn | Visualisation |
| SQL (13 queries) | Aggregation, CTEs, Window Functions, Subqueries |

---

## 📈 Skills Demonstrated

- SQL: aggregations, CTEs, window functions, subqueries, views
- Python + SQLite integration
- Feature engineering & segmentation
- Statistical insight (correlation, distribution analysis)
- HR domain knowledge & business storytelling
- End-to-end analytics pipeline

---

*Part of Data Analytics portfolio — Tannu Kumari*
