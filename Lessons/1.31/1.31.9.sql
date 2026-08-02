/*
Identify job postings that require significantly more skills than the typical role at a specific company. 
This can help highlight specialized or high-seniority positions. 
This compares the number of skills required for individual job postings against
company wide average to find roles with above average complexity
*/
WITH skill_counts_per_job AS (
    SELECT 
        jpf.job_id,
        jpf.company_id,
        ARRAY_AGG(sjd.skill_id) AS array_skill_id,
        ARRAY_LENGTH(ARRAY_AGG(sjd.skill_id)) AS count_skill_per_job
    FROM job_postings_fact AS jpf
    INNER JOIN skills_job_dim AS sjd
        ON jpf.job_id = sjd.job_id
    GROUP BY 
        jpf.job_id,
        jpf.company_id
),

skill_count_per_company AS (
    SELECT 
        scpj.company_id,
        AVG(scpj.count_skill_per_job) AS skill_count_avg
    FROM skill_counts_per_job AS scpj 
    GROUP BY scpj.company_id
) 

SELECT 
    scpj.job_id,
    scpj.company_id,
    scpj.count_skill_per_job,
    scpc.skill_count_avg AS skill_count_avg_per_company
FROM skill_count_per_company AS scpc
INNER JOIN skill_counts_per_job AS scpj
    ON scpc.company_id = scpj.company_id
WHERE scpj.count_skill_per_job > scpc.skill_count_avg
ORDER BY scpj.count_skill_per_job DESC
LIMIT 100;




DESCRIBE job_postings_fact;
DESCRIBE skills_job_dim;