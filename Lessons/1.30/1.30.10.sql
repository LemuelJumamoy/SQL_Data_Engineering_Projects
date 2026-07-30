SELECT 
    job_title_short, 
    job_posted_date,
    salary_year_avg, 
    LEAD(salary_year_avg) OVER(
        PARTITION BY job_title_short
        ORDER BY job_posted_date
    ) AS lead_salary_year_avg,
    CASE 
        WHEN salary_year_avg < lead_salary_year_avg THEN 'Increasing'
        WHEN salary_year_avg > lead_salary_year_avg THEN 'Decreasing'
        ELSE 'stable'
    END AS trend_direction
FROM data_jobs.job_postings_fact
WHERE salary_year_avg IS NOT NULL;



WITH salary_trends AS (
    SELECT 
        job_title_short, 
        salary_year_avg, 
        LEAD(salary_year_avg) OVER (
            PARTITION BY job_title_short ORDER BY job_posted_date) AS next_salary 
    FROM 
        job_postings_fact 
    WHERE salary_year_avg IS NOT NULL
        )
SELECT 
    *, 
    CASE 
        WHEN salary_year_avg > next_salary THEN 'Decreasing'
        WHEN salary_year_avg < next_salary THEN 'Increasing'
        ELSE 'Stable' 
    END AS trend_direction 
FROM 
salary_trends;