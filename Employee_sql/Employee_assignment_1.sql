# SQL Assignment – Employee Table

create database employee_db;

use employee_db;



#PART A – Basic SELECT & Filtering (10 Questions) 

#1.  Display all records from the employee table. 
SELECT * FROM employee;

#2.  Show only employee name, department, and salary. 
SELECT emp_name,department,salary 
FROM employee;

#3.  List all employees working in the IT department. 
SELECT * 
FROM employee 
WHERE department = "IT";

SELECT * 
FROM employee 
WHERE department IN("IT");

#4.  Display employees whose salary is greater than 50,000. 
SELECT *
FROM employee
WHERE salary > 50000;

#5.  List all female employees.
SELECT *
FROM employee
WHERE gender = "Female";
 
#6.  Display employees whose mother tongue is Tamil. 
SELECT *
FROM employee
WHERE  mother_tongue = "Tamil";

#7.  Show employees who joined the company after 2021-01-01. 
SELECT *
FROM employee
WHERE doj > "2021-01-01";

#8.  Display employees whose experience is less than 3 years. 
SELECT *
FROM employee
WHERE experience < 3;

#9.  List employees belonging to HR or Finance departments. 
SELECT *
FROM employee
WHERE department IN ("HR","Finance");

#10. Display employees whose salary is between 40,000 and 60,000. 
SELECT *
FROM employee
WHERE salary BETWEEN 40000 AND 60000;

-- 11. Display employees ordered by salary in descending order. 
SELECT *
FROM employee
ORDER BY salary DESC;

-- 12. List employees ordered by date of joining (DOJ). 
SELECT *
FROM employee
ORDER BY doj DESC;

-- 13. Display distinct departments in the company. 
SELECT DISTINCT department
FROM employee;

-- 14. Display distinct mother tongues of employees. 
SELECT DISTINCT mother_tongue
FROM employee;

-- 15. List employee names that start with ‘A’. 
SELECT emp_name
FROM employee
WHERE emp_name LIKE "A%";

-- 16. List employee names that end with ‘a’. 
SELECT emp_name
FROM employee
WHERE emp_name LIKE "%a";

-- 17. Display employees whose name contains the letter ‘i’. 
SELECT emp_name
FROM employee
WHERE emp_name LIKE "%i%";

-- 18. Display employees sorted by department and salary. 
SELECT *
FROM employee
ORDER BY department,salary;

-- 19. List employees ordered by experience (highest first). 
SELECT *
FROM employee
ORDER BY experience DESC;

-- 20. Display the top 5 highest paid employees. 
SELECT *
FROM employee
ORDER BY salary DESC
LIMIT 5;

-- 21. Find the total number of employees. 
SELECT COUNT(*)
FROM employee;

-- 22. Find the average salary of all employees. 
SELECT AVG(salary)
FROM employee;

-- 23. Find the highest salary in the company. 
SELECT MAX(salary)
FROM employee;

-- 24. Find the lowest salary in the company. 
SELECT MIN(salary)
FROM employee;

-- 25. Count the number of female employees. 
SELECT gender,count(*)
FROM employee
GROUP BY gender
HAVING gender IN ("Female");

-- 26. Find the average salary of male employees. 
SELECT gender,AVG(salary)
FROM employee
GROUP BY gender
HAVING gender IN ("Male");

-- 27. Count the number of employees in the IT department. 
SELECT department,count(*)
FROM employee
GROUP BY department
HAVING department IN ("IT");

-- 28. Find the total salary paid to all employees. 
SELECT SUM(salary)
FROM employee;

-- 29. Find the average experience of employees. 
SELECT AVG(experience)
FROM employee;

-- 30. Count employees whose salary is more than 45,000. 
SELECT Count(*)
FROM employee
WHERE salary > 45000;

-- 31. Display department-wise employee count. 
SELECT department,COUNT(*)
FROM employee
GROUP BY department;

-- 32. Find department-wise average salary. 
SELECT department,AVG(salary)
FROM employee
GROUP BY department;

-- 33. Display mother tongue-wise employee count. 
SELECT mother_tongue,COUNT(*)
FROM employee
GROUP BY mother_tongue;

-- 34. Display gender-wise employee count.
SELECT gender,COUNT(*)
FROM employee
GROUP BY gender;
 
-- 35. Find departments having more than 5 employees. 
SELECT department,COUNT(*) AS emp_count
FROM employee
GROUP BY department
HAVING emp_count > 5;

-- 36. Display mother tongues having average salary above 45,000. 
SELECT mother_tongue,AVG(salary) AS tongue_avg
FROM employee
GROUP BY mother_tongue
HAVING tongue_avg > 45000;

-- 37. Find departments where maximum salary exceeds 60,000. 
SELECT department,MAX(salary) AS max_salary
FROM employee
GROUP BY department
HAVING max_salary > 60000;

-- 38. Display departments with average experience greater than 4 years. 
SELECT department,AVG(experience) AS avg_exp
FROM employee
GROUP BY department
HAVING avg_exp > 4;

-- 39. Find gender-wise average salary. 
SELECT gender,AVG(salary) AS avg_salary
FROM employee
GROUP BY gender;

-- 40. Display departments having total salary above 3,00,000.
SELECT department,SUM(salary) AS tot_salary
FROM employee
GROUP BY department
HAVING tot_salary > 300000;

-- 41. Display employees born after 1998. 
SELECT *
FROM employee
WHERE YEAR(dob) > 1998;

-- 42. Find employees who joined in the year 2020. 
SELECT *
FROM employee
WHERE YEAR(doj) = 2020;

-- 43. Display employees whose date of birth month is May. 
SELECT *
FROM employee
WHERE MONTHNAME(dob) = "May";

-- 44. Find employees with more than 5 years of experience. 
SELECT *
FROM employee
WHERE experience > 5;

-- SELECT * 
-- FROM employee
-- ORDER BY doj DESC;
-- 45. Display employees who joined in the last 3 years. 
SELECT *
FROM employee
WHERE timestampdiff
(
YEAR,
doj,
(SELECT MAX(doj)
FROM employee)) < 3
ORDER BY doj DESC;

-- 46. Find the youngest employee (based on DOB). 
SELECT *
FROM employee
ORDER BY dob DESC
LIMIT 1;

-- 47. Find the most experienced employee. 
SELECT *
FROM employee
ORDER BY experience DESC
LIMIT 1;

-- 48. Display employees whose age is greater than 25 years. 
SELECT *
FROM employee
WHERE timestampdiff
(
YEAR,
dob,
(SELECT MAX(doj)
FROM employee)) > 25
ORDER BY dob DESC;

-- 49. Find employees who joined before 2020.
SELECT *
FROM employee
WHERE YEAR(doj) < 2020;
 
-- 50. Display employees who joined in the same year as their experience value (logic-based). 
SELECT *
FROM employee
WHERE timestampdiff
(
YEAR,
doj,
CURDATE()
) = experience;

-- ⭐ Bonus / Challenge Questions (Optional) 
-- 51. Categorize employees as Low / Medium / High salary using CASE WHEN. 
SELECT MIN(salary),MAX(salary),AVG(salary) FROM employee;

SELECT *,
CASE 
WHEN salary < 40500 THEN "Low"
WHEN salary > 51000 THEN "High"
ELSE "Medium"
END AS Salary_category
FROM employee;

-- 52. Calculate current age of each employee using DOB. 
SELECT dob,TIMESTAMPDIFF(YEAR,dob,CURDATE()) AS AGE
FROM employee;

-- 53. Calculate experience from DOJ instead of using the experience column. 
SELECT doj,TIMESTAMPDIFF(YEAR,doj,CURDATE()) AS experience2
FROM employee;

SELECT *,doj,
TIMESTAMPDIFF(YEAR,doj,DATE_SUB(CURDATE(), INTERVAL 2 YEAR)) AS experience2
FROM employee;

-- 54. Display employees whose salary is above department average (can be attempted later with subqueries). 
SELECT *
FROM employee AS e
WHERE salary > (
SELECT AVG(salary) 
FROM employee
GROUP BY e.department) ;

-- 55. Identify employees eligible for promotion (experience ≥ 5 and salary ≥ 50,000). 
SELECT *,CASE
WHEN experience >= 5 AND salary >= 50000 THEN "Eligible"
ELSE "In-Eligible"
END AS promotion_status
FROM employee;

