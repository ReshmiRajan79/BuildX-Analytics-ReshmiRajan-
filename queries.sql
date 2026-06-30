-- Query 1: Students who are placed
SELECT *
FROM placement
WHERE status = 'Placed';

-- Query 2: Average salary by specialisation
SELECT specialisation,
AVG(salary) AS Average_Salary
FROM placement
GROUP BY specialisation;

-- Query 3: Top salaries
SELECT salary
FROM placement
ORDER BY salary DESC;

-- Query 4: Specialisations with average salary above 200000
SELECT specialisation,
AVG(salary) AS AvgSalary
FROM placement
WHERE status = 'Placed'
GROUP BY specialisation
HAVING AVG(salary) > 200000;

-- Query 5: Students whose degree starts with Sci
SELECT *
FROM placement
WHERE degree_t LIKE 'Sci%';

-- Query 6: Count of placed students by specialisation
SELECT specialisation,
COUNT(*) AS TotalStudents,
AVG(salary) AS AvgSalary
FROM placement
WHERE status = 'Placed'
GROUP BY specialisation
ORDER BY AvgSalary DESC;