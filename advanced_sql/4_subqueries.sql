-- SUBQUERIES: a query nested inside a larger query
-- used in SELECT, FROM, WHERE or HAVING clauses

SELECT * FROM ( -- starts subquery
    SELECT * FROM job_postings_fact
    WHERE EXTRACT(MONTH FROM job_posted_date) = 1
) AS january_jobs; -- ends subquery

-- COMMON TABLE EXPRESSIONS (CTEs): creates a temporary result set within a query
--  can reference within a SELECT, INSERT, UPDATE or DELETE statement
-- defined with an WITH

WITH january_jobs AS ( -- starts CTE
    SELECT * FROM job_postings_fact
    WHERE EXTRACT(MONTH FROM job_posted_date) = 1
) -- end of CTE

SELECT * FROM january_jobs;

-- example 1 (subqueries)
SELECT 
    company_id, 
    name AS company_name
FROM company_dim 
WHERE company_id IN (
    SELECT 
        company_id
    FROM job_postings_fact
    WHERE job_no_degree_mention = true
    ORDER BY company_id
);

-- example 2
WITH company_job_count AS (
    SELECT
        company_id,
        COUNT(*) AS total_jobs
    FROM job_postings_fact
    GROUP BY company_id
)
-- SELECT * FROM company_job_count;

-- with left join
SELECT 
    cd.name AS company_name,
    cjc.total_jobs
FROM company_dim AS cd
LEFT JOIN company_job_count AS cjc ON cjc.company_id = cd.company_id
ORDER BY total_jobs DESC;

-- problem 1
-- top 5 skills
-- skills with highest counts in the skills_job_dim table
-- skills names from skills_dim table

SELECT 
    sd.skill_id,
    sd.skills,
    top_skills.skills_count
FROM (
    SELECT
        skill_id,
        COUNT(*) AS skills_count
    FROM skills_job_dim
    GROUP BY skill_id
    ORDER BY skills_count DESC
    LIMIT 5
) AS top_skills 
JOIN skills_dim AS sd 
ON sd.skill_id = top_skills.skill_id;


SELECT * FROM job_postings_fact LIMIT 5;
SELECT * FROM company_dim LIMIT 5;
SELECT * FROM skills_job_dim LIMIT 5;
SELECT * FROM skills_dim LIMIT 5;

-- problem 2
-- get number of job posting for each company
-- size category for each company ('small', 'medium' or 'large')
-- subquery to calculate the total job posting per company

SELECT 
    cd.name,
    job_count_per_company,
    CASE 
        WHEN cs.job_count_per_company < 10 THEN 'Small'
        WHEN cs.job_count_per_company BETWEEN 10 AND 50 THEN 'Medium'
        WHEN cs.job_count_per_company > 50 THEN 'Large'
        ELSE 'Unknown'
    END AS size_category
FROM (
    SELECT 
        company_id, 
        COUNT(*) AS job_count_per_company 
    FROM job_postings_fact 
    GROUP BY company_id 
) AS cs
JOIN company_dim AS cd
ON cd.company_id = cs.company_id
ORDER BY cs.job_count_per_company DESC;

-- practice problem 7
WITH remote_job_skills AS (
    SELECT
        skill_id,
        COUNT(*) AS skill_count
    FROM skills_job_dim AS skills_to_job
    JOIN job_postings_fact AS jp 
    ON jp.job_id = skills_to_job.job_id
    WHERE 
    jp.job_work_from_home = TRUE AND 
    jp.job_title_short = 'Data Analyst'
    GROUP BY skill_id
)

SELECT 
    skills.skill_id,
    skills AS skill_name,
    skill_count
FROM remote_job_skills
JOIN skills_dim AS skills ON skills.skill_id = remote_job_skills.skill_id
ORDER BY skill_count DESC
LIMIT 5;