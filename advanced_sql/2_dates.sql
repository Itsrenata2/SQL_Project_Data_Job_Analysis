-- problem 1
SELECT
    job_schedule_type,
    AVG(salary_year_avg) AS avg_yearly_salary,
    AVG(salary_hour_avg) AS avg_hourly_salary
FROM
    job_postings_fact
WHERE
    job_posted_date >= '2023-06-01'::DATE
GROUP BY
    job_schedule_type;
    
-- problem 2
SELECT 
    COUNT(*) AS job_count,
    EXTRACT(MONTH FROM job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'AMERICA/NEW_YORK') AS date_month
FROM 
    job_postings_fact
WHERE 
    (EXTRACT(YEAR FROM job_posted_date) = 2023)
GROUP BY date_month
ORDER BY date_month ASC;

-- problem 3
SELECT
    jpc.job_id,
    jpc.company_id,
    c.name,
    jpc.job_title_short,
    COUNT(*) AS offers_health_insurance
FROM 
    job_postings_fact AS jpc
LEFT JOIN 
    company_dim AS c
ON jpc.company_id = c.company_id
WHERE 
    EXTRACT(YEAR FROM job_posted_date) = 2023 
    AND EXTRACT(QUARTER FROM job_posted_date) = 2 
    AND job_health_insurance = TRUE
GROUP BY
    jpc.job_id, jpc.company_id, c.name, jpc.job_title_short;

-- problem 4 (create tables from other tables)
CREATE TABLE jan_jobs_2023 AS 
SELECT * FROM job_postings_fact
WHERE 
    EXTRACT(YEAR FROM job_posted_date) = 2023
    AND EXTRACT(MONTH FROM job_posted_date) = 1;

CREATE TABLE fev_jobs_2023 AS 
SELECT * FROM job_postings_fact
WHERE 
    EXTRACT(YEAR FROM job_posted_date) = 2023
    AND EXTRACT(MONTH FROM job_posted_date) = 2;

CREATE TABLE mar_jobs_2023 AS 
SELECT * FROM job_postings_fact
WHERE 
    EXTRACT(YEAR FROM job_posted_date) = 2023
    AND EXTRACT(MONTH FROM job_posted_date) = 3;

SELECT * FROM jan_jobs_2023;
SELECT * FROM fev_jobs_2023;
SELECT * FROM mar_jobs_2023;