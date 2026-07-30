WITH ranked_postings AS ( 
    SELECT 
        company_id, 
        job_id, 
        job_posted_date, 
        ROW_NUMBER() OVER(
            PARTITION BY job_id
            ORDER BY job_posted_date DESC
        )AS rank
    FROM 
        job_postings_fact
)
SELECT * FROM ranked_postings 
WHERE rank = 1;