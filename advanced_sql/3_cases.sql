SELECT
    COUNT(job_id) AS number_of_jobs,
    CASE -- begins the expression
        -- WHEN (specifies the condition)
        -- THEN (what to do if condition is met)
        WHEN job_location = 'Anywhere' THEN 'Remote'
        WHEN job_location = 'New York, NY' THEN 'Local'
        ELSE 'Onsite' -- if none of the condition are met
    END AS location_category -- ends the expression
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
GROUP BY location_category;

-- problem 1
SELECT
    salary_hour_avg,
    CASE 
        WHEN salary_hour_avg >= 50 THEN 'High'
        WHEN salary_hour_avg >= 35 THEN 'Standard'
        WHEN salary_hour_avg < 35 THEN 'Low'
        ELSE 'Never'
    END AS rating_salary
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
ORDER BY rating_salary DESC;

-- problem 2
SELECT 
    COUNT(job_id) AS number_of_jobs,
    CASE 
        WHEN salary_year_avg > 100000 THEN 'Senior Level'
        WHEN salary_year_avg >= 60000 AND salary_year_avg <= 100000 THEN 'Mid Level'
        WHEN salary_year_avg < 60000 THEN 'Entry Level'
        ELSE 'Salary not informed'
    END AS job_level
FROM job_postings_fact
GROUP BY job_level
ORDER BY number_of_jobs DESC;

-- problem 3
SELECT 
    COUNT(job_id) AS number_of_jobs,
    CASE 
        WHEN job_schedule_type = 'Full-time' THEN 'Full-time'
        WHEN job_schedule_type = 'Part-time' THEN 'Part-time'
        WHEN job_schedule_type = 'Contractor' THEN 'Contract'
        ELSE 'Other'
    END AS schedule_category
FROM job_postings_fact
GROUP BY schedule_category
ORDER BY number_of_jobs DESC;

-- problem 4
SELECT 
    COUNT(job_id) AS number_of_jobs,
    CASE 
        WHEN job_posted_date < CURRENT_DATE THEN 'Old'
        WHEN job_posted_date >= CURRENT_DATE - INTERVAL '30 days' THEN 'Recent'
        ELSE 'Unknown'
    END AS job_status
FROM job_postings_fact
GROUP BY job_status
ORDER BY number_of_jobs DESC;

SELECT * FROM job_postings_fact LIMIT 10;