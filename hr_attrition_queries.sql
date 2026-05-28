-- ================================================================
--   HR Employee Attrition Analysis — SQL Project
--   Author  : Tannu Kumari | IGDTUW Delhi | Batch 2026
--   Database: MySQL / SQLite compatible
--   Dataset : IBM HR Analytics (synthetic, 1,470 employees)
-- ================================================================


-- ────────────────────────────────────────────────────────────────
-- SECTION 1 : SCHEMA & SAMPLE DATA SETUP
-- ────────────────────────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS employees (
    emp_id              INT PRIMARY KEY,
    age                 INT,
    gender              VARCHAR(10),
    department          VARCHAR(30),
    job_role            VARCHAR(40),
    education_level     INT,          -- 1=Below College … 5=Doctor
    marital_status      VARCHAR(15),
    years_at_company    INT,
    years_in_role       INT,
    total_working_years INT,
    monthly_income      INT,          -- in ₹ (thousands)
    job_satisfaction    INT,          -- 1=Low … 4=Very High
    work_life_balance   INT,          -- 1–4
    environment_satisfaction INT,     -- 1–4
    overtime            VARCHAR(5),   -- 'Yes' / 'No'
    distance_from_home  INT,          -- km
    num_companies_worked INT,
    training_last_year  INT,
    performance_rating  INT,          -- 3=Excellent, 4=Outstanding
    attrition           VARCHAR(5)    -- 'Yes' / 'No'
);

-- Note: In the Python companion script (hr_attrition_analysis.py),
-- data is generated & loaded automatically into SQLite.
-- These queries run on that loaded table.


-- ────────────────────────────────────────────────────────────────
-- SECTION 2 : BASIC EXPLORATION
-- ────────────────────────────────────────────────────────────────

-- Q1: Total employees and overall attrition rate
SELECT
    COUNT(*)                                          AS total_employees,
    SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)  AS total_attrited,
    ROUND(
        SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    )                                                 AS attrition_rate_pct
FROM employees;


-- Q2: Employee count and attrition by department
SELECT
    department,
    COUNT(*)                                                     AS total,
    SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)          AS left_count,
    ROUND(
        SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    )                                                            AS attrition_pct
FROM employees
GROUP BY department
ORDER BY attrition_pct DESC;


-- Q3: Average monthly income by department and job role
SELECT
    department,
    job_role,
    ROUND(AVG(monthly_income), 0)  AS avg_income_k,
    COUNT(*)                        AS headcount
FROM employees
GROUP BY department, job_role
ORDER BY avg_income_k DESC
LIMIT 10;


-- ────────────────────────────────────────────────────────────────
-- SECTION 3 : ATTRITION DEEP-DIVE
-- ────────────────────────────────────────────────────────────────

-- Q4: Attrition by age group  (age buckets)
SELECT
    CASE
        WHEN age < 25               THEN '< 25'
        WHEN age BETWEEN 25 AND 34  THEN '25-34'
        WHEN age BETWEEN 35 AND 44  THEN '35-44'
        WHEN age BETWEEN 45 AND 54  THEN '45-54'
        ELSE '55+'
    END                                                          AS age_group,
    COUNT(*)                                                     AS total,
    SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)          AS attrited,
    ROUND(
        SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    )                                                            AS attrition_pct
FROM employees
GROUP BY age_group
ORDER BY attrition_pct DESC;


-- Q5: Does overtime correlate with attrition?
SELECT
    overtime,
    COUNT(*)                                                  AS total,
    SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)       AS attrited,
    ROUND(
        SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    )                                                         AS attrition_pct
FROM employees
GROUP BY overtime
ORDER BY attrition_pct DESC;


-- Q6: Attrition by job satisfaction level
SELECT
    CASE job_satisfaction
        WHEN 1 THEN '1 - Low'
        WHEN 2 THEN '2 - Medium'
        WHEN 3 THEN '3 - High'
        WHEN 4 THEN '4 - Very High'
    END                                                       AS satisfaction_level,
    COUNT(*)                                                  AS total,
    SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)       AS attrited,
    ROUND(
        SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    )                                                         AS attrition_pct
FROM employees
GROUP BY job_satisfaction
ORDER BY job_satisfaction;


-- Q7: Attrition by years at company (tenure buckets)
SELECT
    CASE
        WHEN years_at_company <= 1   THEN '0-1 Year'
        WHEN years_at_company <= 3   THEN '2-3 Years'
        WHEN years_at_company <= 5   THEN '4-5 Years'
        WHEN years_at_company <= 10  THEN '6-10 Years'
        ELSE '10+ Years'
    END                                                       AS tenure_band,
    COUNT(*)                                                  AS total,
    SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)       AS attrited,
    ROUND(
        SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    )                                                         AS attrition_pct
FROM employees
GROUP BY tenure_band
ORDER BY attrition_pct DESC;


-- Q8: Income comparison — stayed vs left
SELECT
    attrition,
    ROUND(AVG(monthly_income), 0)       AS avg_income_k,
    ROUND(MIN(monthly_income), 0)       AS min_income_k,
    ROUND(MAX(monthly_income), 0)       AS max_income_k,
    COUNT(*)                            AS headcount
FROM employees
GROUP BY attrition;


-- ────────────────────────────────────────────────────────────────
-- SECTION 4 : ADVANCED / WINDOW FUNCTIONS
-- ────────────────────────────────────────────────────────────────

-- Q9: Rank departments by attrition rate (window function)
SELECT
    department,
    total_employees,
    attrited,
    attrition_pct,
    RANK() OVER (ORDER BY attrition_pct DESC) AS attrition_rank
FROM (
    SELECT
        department,
        COUNT(*)                                                          AS total_employees,
        SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)              AS attrited,
        ROUND(
            SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
        )                                                                 AS attrition_pct
    FROM employees
    GROUP BY department
) dept_summary;


-- Q10: Running cumulative attrition count ordered by years at company
SELECT
    years_at_company,
    COUNT(*)                                                          AS employees,
    SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)              AS attrited_this_year,
    SUM(SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END))
        OVER (ORDER BY years_at_company)                              AS cumulative_attrition
FROM employees
GROUP BY years_at_company
ORDER BY years_at_company;


-- Q11: CTE — High-risk employee profile
--       (low satisfaction + overtime + low income)
WITH high_risk AS (
    SELECT *
    FROM employees
    WHERE job_satisfaction <= 2
      AND overtime = 'Yes'
      AND monthly_income < 50
)
SELECT
    department,
    COUNT(*)                                                       AS high_risk_employees,
    SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)           AS already_attrited,
    ROUND(
        SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    )                                                              AS attrition_rate_pct
FROM high_risk
GROUP BY department
ORDER BY attrition_rate_pct DESC;


-- Q12: Subquery — employees earning below department average who left
SELECT
    e.emp_id, e.department, e.job_role,
    e.monthly_income, e.attrition
FROM employees e
WHERE e.monthly_income < (
    SELECT AVG(e2.monthly_income)
    FROM   employees e2
    WHERE  e2.department = e.department
)
AND e.attrition = 'Yes'
ORDER BY e.department, e.monthly_income;


-- ────────────────────────────────────────────────────────────────
-- SECTION 5 : SUMMARY REPORT VIEW
-- ────────────────────────────────────────────────────────────────

-- Q13: Create a summary view for reporting / dashboard use
CREATE VIEW IF NOT EXISTS vw_attrition_summary AS
SELECT
    department,
    job_role,
    gender,
    overtime,
    CASE
        WHEN age < 30 THEN 'Under 30'
        WHEN age < 40 THEN '30s'
        WHEN age < 50 THEN '40s'
        ELSE '50+'
    END                                                    AS age_band,
    COUNT(*)                                               AS total_employees,
    SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)   AS attrited,
    ROUND(AVG(monthly_income), 0)                          AS avg_income_k,
    ROUND(AVG(job_satisfaction), 2)                        AS avg_satisfaction,
    ROUND(AVG(work_life_balance), 2)                       AS avg_wlb
FROM employees
GROUP BY department, job_role, gender, overtime, age_band;

-- Usage:
SELECT * FROM vw_attrition_summary ORDER BY attrited DESC LIMIT 20;
