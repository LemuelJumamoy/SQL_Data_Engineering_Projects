WITH job_skill_counts AS (
    SELECT 
        jpf.job_id,
        jpf.job_title_short,
        ARRAY_LENGTH(ARRAY_AGG(skill_id))AS num_skills
    
    FROM job_postings_fact AS jpf INNER JOIN skills_job_dim AS sjd
        ON jpf.job_id = sjd.job_id 
    GROUP BY 
        jpf.job_id,
        jpf.job_title_short
    HAVING job_title_short IN('Data Engineer', 'Data Analyst')
)
SELECT 
    job_title_short, 
    AVG(num_skills)
FROM
    job_skill_counts
GROUP BY    
    job_title_short
;

select [1];
