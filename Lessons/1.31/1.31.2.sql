SELECT 
    name AS company_name, 
    ARRAY_AGG(job_location) AS hiring_locations
FROM 
    job_postings_fact AS jpf INNER JOIN company_dim AS cd
        ON jpf.company_id = cd.company_id
GROUP BY 
    name;
