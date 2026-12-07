-- Part 1: Employee and Department Analysis

-- 1. List all employees along with the department they belong to.

SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    d.department_name
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id;

-- 2.Retrieve the first and last names of employees who earns more than 70,000.

SELECT
    first_name,
    last_name,
    salary
FROM employees
WHERE salary > 70000;

-- 3. Find all employees who joined after "2020-01-01".

SELECT
    employee_id,
    first_name,
    last_name,
    joining_date
FROM employees
WHERE joining_date > DATE '2020-01-01';

-- 4. List all the department names and the number of employees in each department.

SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_name
ORDER BY employee_count DESC;

-- 5. Get the names of employees who belong to the "Sales" department.
-- I used TRIM() function because CSV data can sometimes contain extra spaces.

SELECT
    e.first_name,
    e.last_name,
	d.department_name
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
WHERE TRIM(d.department_name) = 'Sales';

-- 6. Show the names of employees and their departments, ordered by their salary in descending order.

SELECT
    e.first_name,
    e.last_name,
    d.department_name,
    e.salary
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
ORDER BY e.salary DESC;

-- 7. List employees who have been with the company for more than 2 years.

SELECT
    first_name,
    last_name,
    joining_date
FROM employees
WHERE joining_date < CURRENT_DATE - INTERVAL '2 years';

--8. Find the employee with the highest salary in each department.
-- This demonstrates a Window Function, which is a valuable SQL skill for data analysis.

WITH ranked_employees AS (
    SELECT
        e.employee_id,
        e.first_name,
        e.last_name,
        e.salary,
        d.department_name,
        RANK() OVER (
            PARTITION BY e.department_id
            ORDER BY e.salary DESC
        ) AS salary_rank
    FROM employees e
    JOIN departments d
        ON e.department_id = d.department_id
)
SELECT
    employee_id,
    first_name,
    last_name,
    department_name,
    salary
FROM ranked_employees
WHERE salary_rank = 1;

--9. Retrieve all employees who belong to the "HR" department and have been with the company for more than 3 years.

SELECT
    e.first_name,
    e.last_name,
    e.joining_date
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
WHERE d.department_name LIKE '%HR%'
  AND e.joining_date < CURRENT_DATE - INTERVAL '3 years';

--10. Show the total salary expense for each department.

SELECT
    d.department_name,
    SUM(e.salary) AS total_salary_expense
FROM departments d
JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_name
ORDER BY total_salary_expense DESC;


-- Part 2: Employee and Project Analysis
-- 11. List all employees along with the projects they are working on.

SELECT
    e.first_name,
    e.last_name,
    p.project_name,
    p.start_date,
    p.end_date
FROM employees e
JOIN projects p
    ON e.employee_id = p.employee_id;

-- 12. Show the names of employees who are working on the project "Customer Satisfaction Analysis".

SELECT
    e.first_name,
    e.last_name,
	p.project_name
FROM employees e
JOIN projects p
    ON e.employee_id = p.employee_id
WHERE p.project_name = 'Customer Satisfaction Analysis';

-- 13. Employees not assigned to any project. A good example of using a LEFT JOIN.

SELECT
    e.employee_id,
    e.first_name,
    e.last_name
FROM employees e
LEFT JOIN projects p
    ON e.employee_id = p.employee_id
WHERE p.employee_id IS NULL;

-- 14. Number of employees working on projects in each department

SELECT
    d.department_name,
    COUNT(DISTINCT e.employee_id) AS employees_on_projects
FROM departments d
JOIN employees e
    ON d.department_id = e.department_id
JOIN projects p
    ON e.employee_id = p.employee_id
GROUP BY d.department_name
ORDER BY employees_on_projects DESC;

-- 15. Employees working on projects ending after December 31, 2021

SELECT
    DISTINCT e.first_name,
    e.last_name,
    p.project_name,
    p.end_date
FROM employees e
JOIN projects p
    ON e.employee_id = p.employee_id
WHERE p.end_date > DATE '2021-12-31';

-- 16. Employees working on more than one project

SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    COUNT(p.project_id) AS project_count
FROM employees e
JOIN projects p
    ON e.employee_id = p.employee_id
GROUP BY
    e.employee_id,
    e.first_name,
    e.last_name
HAVING COUNT(p.project_id) > 1;

-- 17. Projects started after January 1, 2021 and still ongoing.
--  A project is normally considered ongoing when its end date is today or in the future:
SELECT
    e.first_name,
    e.last_name,
    p.project_name,
    p.start_date,
    p.end_date
FROM employees e
JOIN projects p
    ON e.employee_id = p.employee_id
WHERE p.start_date > DATE '2021-01-01'
    AND p.end_date >= CURRENT_DATE;

-- 18. Total projects for each employee. LEFT JOIN is used so that employees with zero projects are included:

SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    COUNT(p.project_id) AS total_projects
FROM employees e
LEFT JOIN projects p
    ON e.employee_id = p.employee_id
GROUP BY
    e.employee_id,
    e.first_name,
    e.last_name
ORDER BY total_projects DESC;

-- 19. Employees working on Employee Performance Analytics

SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    p.project_id,
    p.project_name,
    p.start_date,
    p.end_date
FROM employees e
JOIN projects p
    ON e.employee_id = p.employee_id
WHERE p.project_name = 'Employee Performance Analytics';

--Part 3: ADVANCED ANLYSIS 
--20. Average salary by department

SELECT
    d.department_name,
    ROUND(AVG(e.salary), 2) AS average_salary
FROM departments d
JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_name
ORDER BY average_salary DESC;

--21. Departments and total salary expense

SELECT
    d.department_name,
    SUM(e.salary) AS total_salary_expense
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_name
ORDER BY total_salary_expense DESC;

-- 22. Department with the highest average salary

SELECT
    d.department_name,
    ROUND(AVG(e.salary), 2) AS average_salary
FROM departments d
JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_name
ORDER BY average_salary DESC
LIMIT 1;

-- 23. Number of employees who joined each year

SELECT
    EXTRACT(YEAR FROM joining_date) AS joining_year,
    COUNT(*) AS employee_count
FROM employees
GROUP BY joining_year
ORDER BY joining_year;

-- 24. Number of projects each department is handling

SELECT
    d.department_name,
    COUNT(p.project_id) AS project_count
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
LEFT JOIN projects p
    ON e.employee_id = p.employee_id
GROUP BY d.department_name
ORDER BY project_count DESC;

-- 25. Department with the most employees working on multiple projects
-- This is one of the most advanced queries in my project:

WITH employees_multiple_projects AS (
    SELECT
        e.employee_id,
        e.department_id,
        COUNT(p.project_id) AS project_count
    FROM employees e
    JOIN projects p
        ON e.employee_id = p.employee_id
    GROUP BY
        e.employee_id,
        e.department_id
    HAVING COUNT(p.project_id) > 1
)

SELECT
    d.department_name,
    COUNT(emp.employee_id) AS employees_with_multiple_projects
FROM departments d
JOIN employees_multiple_projects emp
    ON d.department_id = emp.department_id
GROUP BY d.department_name
ORDER BY employees_with_multiple_projects DESC
LIMIT 1;
