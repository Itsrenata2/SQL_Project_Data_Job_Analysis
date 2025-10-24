-- UNION OPERATORS
-- combines two or more SELECT result sets into a single one

SELECT 
    job_title_short, 
    company_id, 
    job_location
FROM jan_jobs_2023

UNION -- combine the tables 
-- and removes duplicates

SELECT 
    job_title_short, 
    company_id, 
    job_location 
FROM fev_jobs_2023

UNION ALL -- combine the tables
-- and keeps the duplicates

SELECT 
    job_title_short, 
    company_id, 
    job_location 
FROM mar_jobs_2023;

-- problem 1
SELECT
    jpf.job_id,
    sd.skills AS skill_name,
    sd.type
FROM job_postings_fact AS jpf
JOIN skills_job_dim AS sjd ON jpf.job_id = sjd.job_id
JOIN skills_dim AS sd ON sjd.skill_id = sd.skill_id
WHERE 
    EXTRACT(QUARTER FROM job_posted_date) = 1 AND
    jpf.salary_year_avg > 70000

UNION ALL

SELECT
    jpf.job_id,
    NULL AS skill_name,
    NULL AS type
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd ON jpf.job_id = sjd.job_id
WHERE 
    sjd.job_id IS NULL AND
    EXTRACT(QUARTER FROM job_posted_date) = 1 AND
    jpf.salary_year_avg > 70000;

-- problem 2
SELECT 
    job_title_short
FROM jan_jobs_2023

UNION

SELECT 
    job_title_short
FROM fev_jobs_2023

UNION

SELECT 
    job_title_short
FROM mar_jobs_2023
ORDER BY job_title_short ASC;

-- problem 3
SELECT 
    job_title_short,
    company_id,
    job_work_from_home
FROM jan_jobs_2023
WHERE job_work_from_home = TRUE

UNION

SELECT 
    job_title_short,
    company_id,
    job_work_from_home
FROM fev_jobs_2023
WHERE job_work_from_home = FALSE;

-- problem 4
SELECT 
    job_title_short,
    salary_year_avg,
    job_location
FROM jan_jobs_2023
WHERE salary_year_avg > 100000

UNION

SELECT 
    job_title_short,
    salary_year_avg,
    job_location
FROM fev_jobs_2023
WHERE salary_year_avg > 100000

UNION

SELECT 
    job_title_short,
    salary_year_avg,
    job_location
FROM mar_jobs_2023
WHERE salary_year_avg > 100000

-- problem 5
SELECT 
    job_title_short,
    job_location,
    job_via,
    salary_year_avg,
    job_posted_date::DATE
FROM (
    SELECT * FROM jan_jobs_2023
    UNION ALL
    SELECT * FROM fev_jobs_2023
    UNION ALL
    SELECT * FROM mar_jobs_2023
) AS quarter1_jobs
WHERE 
    job_title_short = 'Data Analyst'
    AND salary_year_avg > 70000
ORDER BY salary_hour_avg DESC;