Employee and project analysis using PostgreSQL
---------------------------------------------

Project overview
----------------

This project demonstrates practical SQL skills for data analysis using PostgreSQL and pgAdmin 4.

It analyzes employee, department, salary, and project data to answer 25 business-related questions. 
The analysis focuses on employee demographics, departmental performance, salary distribution, project assignments, and employee workload.

The project demonstrates the application of SQL techniques to retrieve, organize, analyze, and interpret relational data to answer business questions and support data-driven decision-making.

Project objectives

- Analyze employee information and departmental distribution.
- Evaluate salary distribution and departmental salary expenses.
- Examine employee project assignments and workload.
- Identify employees assigned to multiple projects.
- Analyze project distribution across departments.
- Apply SQL querying techniques to extract meaningful business insights.
- Demonstrate relational database querying and data analysis capabilities.

Tools and technologies
----------------------

- PostgreSQL: Relational database management system used to create and manage the database.
- pgAdmin 4: Graphical interface for database administration and SQL query execution.
- SQL: Used to retrieve, filter, join, aggregate, and analyze relational data.
- GitHub: Used for source code management, project documentation, and portfolio publication.

Dataset
-------

The project uses three related CSV datasets.

1. Employees Table
------------------

Contains employee information, including:

- Employee ID
- First name
- Last name
- Department ID
- Salary
- Joining date

2. Departments Table
--------------------

Contains department information, including:

- Department ID
- Department name

3. Projects Table
----------------

Contains project information and employee project assignments, including:

- Project ID
- Project name
- Employee ID
- Start date
- End date

Database Structure
------------------

The database is named employee_project_analysis and consists of three related tables:

Departments
    |
    | DepartmentID
    |
    v
Employees
    |
    | EmployeeID
    |
    v
Projects

Table Relationships
------------------

Departments and Employees
------------------------

One department can have multiple employees. The department_id column in the Employees table references the Departments table.

Employees and Projects
----------------------

One employee can be assigned to multiple projects. The employee_id column in the Projects table references the Employees table.

Primary keys and foreign keys establish relationships between the tables and maintain referential integrity.

SQL Skills Demonstrated
-----------------------

This project demonstrates the following SQL concepts and techniques:

- Database creation and management
- Table creation and data types
- Primary keys and foreign keys
- CSV data importing
- SELECT statements
- Data filtering using WHERE
- Sorting using ORDER BY
- INNER JOIN operations
- LEFT JOIN operations
- Aggregate functions (COUNT, SUM, AVG, MAX)
- GROUP BY and HAVING clauses
- Common Table Expressions (CTEs)
- Window functions (RANK)
- Date filtering and calculations
- DISTINCT and conditional filtering
- Subqueries and analytical queries

Key Business Analysis Questions
-------------------------------

The project addresses 25 business questions organized into three analytical categories.

Part 1: Employee and Department Analysis
----------------------------------------

1. List all employees along with the departments they belong to.
2. Retrieve the first and last names of employees who earn more than 70,000.
3. Find employees who joined after January 1, 2020.
4. List all department names and the number of employees in each department.
5. Retrieve the names of employees who belong to the Sales department.
6. Display employee names and their departments, ordered by salary in descending order.
7. Identify employees who have been with the company for more than two years.
8. Find the employee with the highest salary in each department.
9. Retrieve employees in the HR department who have been with the company for more than three years.
10. Calculate the total salary expense for each department.

Part 2: Employee and Project Analysis
-------------------------------------

11. List all employees along with the projects they are working on.
12. Retrieve the names of employees working on the Customer Satisfaction Analysis project.
13. Identify employees who are not assigned to any project.
14. Show the department names and the number of employees working on projects in each department.
15. Find employees working on projects that end after December 31, 2021.
16. Identify employees working on more than one project.
17. Find employees assigned to projects that started after January 1, 2021, and are still ongoing.
18. Calculate the total number of projects assigned to each employee.
19. Retrieve employee names and project details for the Employee Performance Analytics project.

Part 3: Advanced Department and Salary Analysis
-----------------------------------------------

20. Calculate the average salary of employees in each department.
21. List all departments and their total salary expenses.
22. Identify the department with the highest average salary.
23. Calculate the number of employees who joined the company each year.
24. Determine the number of projects handled by each department.
25. Identify the department with the highest number of employees working on multiple projects.

Project Structure
-----------------

The repository is organized as follows:

sql-employee-project-analysis/
|
|-- data/
|   |-- departments_large.csv
|   |-- employees_large.csv
|   |-- projects_large.csv
|
|-- sql/
|   |-- 01_create_database.sql
|   |-- 02_create_tables.sql
|   |-- 03_import_data_test_queries
|   |-- 04_analysis_queries.sql
|
|-- README.md


Folder and file descriptions
----------------------------

data/:
------

Contains the three CSV datasets used in the analysis:

departments_large.csv: 
---------------------

Contains department records, including department IDs and department names. It provides the organizational structure used to    associate employees with their respective departments.

employees_large.csv: 
------------------

Contains employee records, including employee IDs, first names, last names, department IDs, salaries, and joining dates. It provides the employee information used for departmental and salary analysis.

projects_large.csv: 
------------------

Contains project assignment records, including project IDs, project names, employee IDs, project start dates, and project end dates. It is used to analyze employee project assignments, project distribution, and employee workload.

SQL/:
----

sql/01_create_database.sql:

Contains the SQL statement for creating the PostgreSQL database.

sql/02_create_tables.sql:

Contains the SQL statements for creating the Departments, Employees, and Projects tables, including their primary key and foreign key constraints.

sql/04_analysis_queries.sql:

Contains the SQL queries used to answer all 25 business analysis questions, with comments explaining each question and its corresponding query.

README.md:
---------

Provides project documentation, including the project overview, objectives, database structure, SQL skills, analysis questions, and execution instructions.

How to Run the Project
----------------------

Follow these steps to reproduce the analysis using PostgreSQL and pgAdmin 4.

Step 1: Create the Database
---------------------------

1. Open pgAdmin 4 and connect to your PostgreSQL server.
2. Open the Query Tool while connected to the default postgres database.
3. Execute the SQL statement in 01_create_database.sql.

The database will be created with the name: employee_project_analysis

Step 2: Connect to the Project Database
---------------------------------------

1. Refresh the Databases section in pgAdmin.
2. Locate employee_project_analysis.
3. Connect to the newly created database.
4. Open its Query Tool.

Step 3: Create the Tables
-------------------------

Execute 02_create_tables.sql to create the following tables:

- departments
- employees
- projects

The tables include the necessary primary key and foreign key constraints.

Step 4: Import the CSV Datasets

Import the CSV files into their corresponding PostgreSQL tables using pgAdmin's Import/Export Data feature.

Import the datasets in the following order:

1. departments_large.csv into the departments table.
2. employees_large.csv into the employees table.
3. projects_large.csv into the projects table.
4. Run the queries in 03_import_data_test_queries.sql to check if all records for all three tables are imported.

This order ensures that referenced department and employee records exist before importing dependent records.

Step 5: Execute the analysis queries
------------------------------------

1. Open 03_analysis_queries.sql in pgAdmin's Query Tool.
2. Execute the SQL queries.
3. Review the results displayed in the query output panel.

The script contains all 25 business questions, with their corresponding SQL statements and explanatory comments.

Step 6: Review the Analysis Results
----------------------------------

Review the query results to examine:

- Employee distribution across departments.
- Employee salary distribution.
- Departmental salary expenses.
- Employees without project assignments.
- Employee workload and multiple project assignments.
- Project distribution across departments.
- Departmental salary and project comparisons.

Expected outcomes
-----------------
The analysis provides a structured view of employee information, departmental distribution, salary expenses, and project assignments. It demonstrates how relational SQL queries can be applied to extract information, calculate business metrics, and answer organizational questions using structured data.

Author
------
Victor Ntigura, Database Administrator with professional experience in database administration, relational database management, SQL querying, database performance monitoring, and troubleshooting, applying practical data analysis capabilities using SQL.
