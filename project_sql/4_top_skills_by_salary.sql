/*
Question: What are the top skills based on salary?
- Remote jobs
- Look at the average salary associated with each skill for Data Analyst positions
*/

SELECT 
    skills,
    ROUND(AVG(salary_year_avg), 0) AS avg_salary -- ROUND used to clean up decimals
    
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE 
    job_title_short = 'Data Analyst' AND
    salary_year_avg IS NOT NULL AND 
    job_work_from_home = TRUE
GROUP BY -- everytime aggregate (COUNT) must have group by
    skills
ORDER BY
    avg_salary DESC
LIMIT 25