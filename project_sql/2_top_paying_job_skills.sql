/*
Question: What skills are required for the top-paying data analyst jobs
- Use the top 10 jobs from first query
- add the specific skills required for these roles
*/
WITH top_paying_jobs AS(
    SELECT
        job_id,
        name AS company_name,
        job_title,
        salary_year_avg
    FROM
        job_postings_fact
    LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id -- To get company names
    WHERE
        job_location = 'Anywhere' AND 
        job_title_short = 'Data Analyst' AND
        salary_year_avg IS NOT NULL -- Can't do <> NULL, must be IS NOT NULL
    ORDER BY 
        salary_year_avg DESC
    LIMIT 10
)


-- For the joins, there are three tables associated with skill_id to skill name. A table will be job_postings_fact
-- and B will be skills_job_dim. Not doing left join because if a job doesn't have skills we don't need to include
-- that, so will use inner join.

SELECT 
    top_paying_jobs.*,
    skills
FROM top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
    salary_year_avg DESC
