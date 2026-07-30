SELECT  
    job_id, 
    job_title_short, 
    salary_year_avg, 
    avg_salary, 
    salary_year_avg - avg_salary AS deviation
FROM 
    ( 
    SELECT
        job_id, 
        job_title_short, 
        salary_year_avg,
        AVG(salary_year_avg) OVER(PARTITION BY job_title_short ORDER BY salary_year_avg DESC) AS avg_salary 
    FROM job_postings_fact 
    WHERE salary_year_avg IS NOT NULL)
    ORDER BY job_title_short, avg_salary DESC;


