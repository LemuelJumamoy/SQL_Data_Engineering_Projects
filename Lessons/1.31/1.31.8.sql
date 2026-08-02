/*
Identify compensation outliers by comparing individual job postings against the average salary offered by the same company
This helps data engineers understand internal salary distributions and identify high-paying roles that deviate fromm a firm' standard offerings
*/

WITH company_sal_avg AS (
    SELECT
        company_id,
        ARRAY_AGG(salary_year_avg) AS array_sal_avg,
        AVG(salary_year_avg) AS avg_company_salary
    FROM job_postings_fact
    WHERE salary_year_avg IS NOT NULL
    GROUP BY company_id
),

unnested_company_sal_avg AS (
    SELECT
        company_id,
        avg_company_salary,
        UNNEST(array_sal_avg) AS unnested_sal_avg_per_company
    FROM company_sal_avg
)

SELECT
    company_id,
    unnested_sal_avg_per_company,
    avg_company_salary
FROM unnested_company_sal_avg
WHERE unnested_sal_avg_per_company > (avg_company_salary * 1.5);