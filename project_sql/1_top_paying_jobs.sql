/* 
Question: What are the top-paying data analyst jobs?
- Identify top 10 paying jobs that are available remotely.
- Focus on job postings with specified salaries (remove nulls).
- Why? Highlight top-paying opportunities for Data Analysts
*/

SELECT
    job_id,
    name AS company_name,
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date
FROM
    job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id -- To get company names
WHERE
    job_location = 'Anywhere' AND 
    job_title_short = 'Data Analyst' AND
    salary_year_avg IS NOT NULL -- Can't do <> NULL, must be IS NOT NULL
ORDER BY 
    salary_year_avg DESC
LIMIT 10;