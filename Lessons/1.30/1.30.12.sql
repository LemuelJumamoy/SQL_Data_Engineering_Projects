WITH low_high_salaries AS(
    SELECT 
        job_id, 
        job_title_short, 
        salary_year_avg,
        MIN(salary_year_avg) OVER(PARTITION BY job_title_short) AS min_s,
        MAX(salary_year_avg) OVER(PARTITION BY job_title_short) AS max_s
    FROM 
        job_postings_fact
    WHERE 
        salary_year_avg IS NOT NULL
)

SELECT 
    *, 
    (salary_year_avg - min_s)/(max_s - min_s) AS normalized_salary_score
FROM 
    low_high_salaries
;