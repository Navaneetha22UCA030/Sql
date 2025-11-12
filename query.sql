create database Milestone_project;
select * from dataset;

-- 1. Average Salary by Industry and Gender 
-- Compare the average salary within each industry, split by gender. This helps 
-- identify potential salary discrepancies based on gender within industries.
SELECT Industry, Gender,AVG(`Total_salary`) as Average_Salary
FROM dataset
GROUP BY Industry, Gender;

-- 2. Total Salary Compensation by Job Title 
-- Find the total monetary compensation (base salary + additional monetary 
-- compensation) for each job title. This can show which roles have the highest 
-- overall compensation.'
SELECT `Job Title`,SUM(`Annual Salary` + `Additional Monetary Compensation`) as Total_Compensation
FROM dataset
GROUP BY `Job Title`
ORDER BY Total_Compensation DESC;

-- 3. Salary Distribution by Education Level 
-- Find the salary distribution (average salary, minimum, and maximum) for 
-- different education levels. This helps analyze the correlation between education 
-- and salary.
select `Highest Level of Education Completed` as Education ,avg(`Total_salary`)as Average_salary,min(`Total_salary`) as Min_salary,max(`Total_salary`) as Max_salary
from dataset
GROUP BY `Highest Level of Education Completed`;

-- 4. Number of Employees by Industry and Years of Experience 
-- Determine how many employees are in each industry, broken down by years of professional experience.
-- This can show if certain industries employ more experienced professionals. 
select count(Name) as Number_of_Employees,Industry,avg(`Years of Professional Experience in Field`) as Average_Year_of_experience
from dataset
GROUP BY Industry;

-- 5. Median Salary by Age Range and Gender 
-- Calculate the median salary within different age ranges and genders. This can 
-- provide insights into salary trends across different age groups and gender. 
WITH ordered_salaries AS (
  SELECT 
    `Age Range`,
    Gender,
    Total_salary,
    ROW_NUMBER() OVER (PemployeesARTITION BY `Age Range`, Gender ORDER BY Total_salary) AS rn,
    COUNT(*) OVER (PARTITION BY `Age Range`, Gender) AS cnt
  FROM dataset
)
SELECT 
  `Age Range`,
  Gender,
  ROUND(AVG(Total_salary), 2) AS Median_Salary
FROM ordered_salaries
WHERE rn IN (FLOOR((cnt + 1) / 2), FLOOR((cnt + 2) / 2))
GROUP BY `Age Range`, Gender
ORDER BY `Age Range`, Gender;



-- 6. Job Titles with the Highest Salary in Each Country 
-- Find the highest-paying job titles in each country. This can help understand salary 
-- trends across different countries and highlight high-paying positions.

SELECT d1.Country, d1.`Job Title`, d1.`Annual Salary`
FROM dataset d1
JOIN (
    SELECT Country, MAX(`Total_salary`) AS MaxSalary
    FROM dataset
    GROUP BY Country
) d2 ON d1.Country = d2.Country AND d1.`Total_salary` = d2.MaxSalary;


-- 7. Average Salary by City and Industry 
-- Calculate the average salary for each combination of city and industry. This shows 
-- which cities offer higher salaries within each industry.
SELECT
  City,
  Industry,
  AVG(`Total_salary`) AS Average_Salary
FROM
  dataset
GROUP BY
  City,
  Industry
ORDER BY
  Industry,
  City;
  
-- 8. Percentage of Employees with Additional Monetary Compensation by Gender 
-- Find the percentage of employees within each gender who receive additional 
-- monetary compensation, such as bonuses or stock options.
SELECT
  Gender,
  COUNT(CASE WHEN `Additional Monetary Compensation` > 0 THEN 1 END) * 100.0 / COUNT(*) AS Percentage_with_Additional_Compensation
FROM
  dataset
GROUP BY
  Gender;+

--  9. Total Compensation by Job Title and Years of Experience 
-- Determine the total compensation (salary + additional compensation) for each job 
-- title based on years of professional experience. This can help highlight 
-- compensation trends based on experience levels within specific job titles.

SELECT
  `Job Title`,
  `Years of Professional Experience in Field`,
  SUM(`Total_salary` + `Additional Monetary Compensation`) AS Total_Compensation
FROM
  dataset
GROUP BY
  `Job Title`,
  `Years of Professional Experience in Field`
ORDER BY
  `Job Title`,
  `Years of Professional Experience in Field`;

  
-- 10. Average Salary by Industry, Gender, and Education Level 
-- Understand how salary varies by industry, gender, and education level. This query 
-- can provide a comprehensive view of how multiple factors influence salary. 

SELECT
  Industry,
  Gender,
  `Highest Level of Education Completed`,
  AVG(`Total_salary`) AS Average_Salary
FROM
  dataset
GROUP BY
  Industry,
  Gender,
  `Highest Level of Education Completed`
ORDER BY
  Industry,
  Gender,
  `Highest Level of Education Completed`;