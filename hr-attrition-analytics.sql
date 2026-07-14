CREATE DATABASE hr_analytics;
USE hr_analytics;

SELECT * FROM hr_attrition_cleaned LIMIT 5;

SELECT COUNT(*) FROM hr_attrition_cleaned;

SELECT DATABASE();

SHOW TABLES;

# Overall attrition rate
SELECT 
  Attrition, 
  COUNT(*) AS employee_count,
  ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM hr_attrition_cleaned), 2) AS percentage
FROM hr_attrition_cleaned
GROUP BY Attrition;

# Attrition rate by department

SELECT 
Department,
COUNT(*) AS total_employees,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrited,
ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2) AS attrition_rate
FROM hr_attrition_cleaned
GROUP BY Department
ORDER BY attrition_rate DESC;

# Attrition rate by job role

SELECT 
JobRole,
COUNT(*) AS total_employees,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrited,
ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2) AS attrition_rate
FROM hr_attrition_cleaned
GROUP BY JobRole
ORDER BY attrition_rate DESC;

#  Attrition by overtime status

SELECT 
OverTime,
COUNT(*) AS total_employees,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrited,
ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2) AS attrition_rate
FROM hr_attrition_cleaned
GROUP BY OverTime;

# Attrition by business travel frequency

SELECT 
BusinessTravel,
COUNT(*) AS total_employees,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrited,
ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2) AS attrition_rate
FROM hr_attrition_cleaned
GROUP BY BusinessTravel
ORDER BY attrition_rate DESC;

# Attrition by tenure band

SELECT 
    TenureBand,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrited,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate
FROM hr_attrition_cleaned
GROUP BY TenureBand
ORDER BY attrition_rate DESC;


DROP TABLE products;   -- child (has the FK)
DROP TABLE categories; -- parent (now safe to drop)





