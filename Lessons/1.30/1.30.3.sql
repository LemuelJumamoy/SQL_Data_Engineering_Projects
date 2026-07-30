SELECT 
    skill_id,
    job_id,  
    COUNT(job_id) OVER(
        PARTITION BY skill_id
    ) AS global_skill_count
FROM data_jobs.skills_job_dim ;

-- COUNT(job_id) within the partioned skill (0,1,2,3,4)