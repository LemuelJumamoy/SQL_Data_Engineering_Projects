/*
Identify the organizations that demonstrate the highest variety in technical requriements.
Do this by counting the unique skills associated with their job posting(jobId). 
This helps companies understad the most diverse technology stacks or varied role requreiemnts
- COunt unique skills tied to job postings
- for each job posting see how many unique skills are required
*/

WITH company_distinct_skills AS (
    SELECT
        jpf.company_id, 
        ARRAY_AGG(DISTINCT sjd.skill_id) AS distinct_skills,
        ARRAY_LENGTH(ARRAY_AGG(DISTINCT sjd.skill_id)) AS distinct_skills_count

    FROM 
        job_postings_fact AS jpf INNER JOIN skills_job_dim AS sjd
            ON jpf.job_id = sjd.job_id
    GROUP BY 
        jpf.company_id
)
, company_unique_skill_ranking AS (
    SELECT
        cd.name AS company_name,
        cds.distinct_skills_count,
        DENSE_RANK() OVER(
            ORDER BY distinct_skills_count DESC
        ) AS unique_skill_rank
    FROM company_distinct_skills AS cds INNER JOIN company_dim AS cd
        ON cds.company_id = cd.company_id
)

SELECT 
    *,
FROM 
    company_unique_skill_ranking 
WHERE 
    unique_skill_rank <= 10 ;



describe company_dim;