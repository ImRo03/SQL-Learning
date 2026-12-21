-- HR Analytics | MySQL 8.0+
-- Original practice database with synthetic fictional records.
-- Safe scope: drops/recreates only the hr_analytics schema.
DROP DATABASE IF EXISTS hr_analytics;
CREATE DATABASE hr_analytics;
USE hr_analytics;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(60) NOT NULL UNIQUE,
    location VARCHAR(60) NOT NULL
);

CREATE TABLE job_roles (
    role_id INT PRIMARY KEY,
    role_title VARCHAR(80) NOT NULL,
    job_level TINYINT NOT NULL,
    UNIQUE (role_title, job_level)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(40) NOT NULL,
    last_name VARCHAR(40) NOT NULL,
    gender VARCHAR(20),
    date_of_birth DATE,
    hire_date DATE NOT NULL,
    termination_date DATE NULL,
    employment_status ENUM('Active','Resigned','Terminated') NOT NULL,
    department_id INT NOT NULL,
    role_id INT NOT NULL,
    manager_id INT NULL,
    salary DECIMAL(10,2) NOT NULL,
    education_level VARCHAR(40),
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (role_id) REFERENCES job_roles(role_id),
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id),
    CHECK (salary >= 0),
    CHECK (termination_date IS NULL OR termination_date >= hire_date)
);

CREATE TABLE performance_reviews (
    review_id INT PRIMARY KEY,
    employee_id INT NOT NULL,
    review_date DATE NOT NULL,
    rating DECIMAL(3,1) NOT NULL,
    goal_completion_pct DECIMAL(5,2) NOT NULL,
    promotion_recommended BOOLEAN NOT NULL DEFAULT FALSE,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    CHECK (rating BETWEEN 1 AND 5),
    CHECK (goal_completion_pct BETWEEN 0 AND 100)
);

INSERT INTO departments VALUES
(1,'Engineering','Pune'),(2,'Sales','Mumbai'),(3,'Human Resources','Pune'),
(4,'Finance','Bengaluru'),(5,'Customer Support','Hyderabad');

INSERT INTO job_roles VALUES
(1,'Software Engineer',2),(2,'Senior Software Engineer',3),
(3,'Sales Executive',1),(4,'Sales Manager',3),
(5,'HR Associate',1),(6,'HR Manager',3),
(7,'Financial Analyst',2),(8,'Support Specialist',1),
(9,'Support Lead',2),(10,'Engineering Manager',4);

-- Managers are inserted first so manager foreign keys can be validated.
INSERT INTO employees VALUES
(1001,'Aarav','Shah','Male','1987-04-12','2016-02-15',NULL,'Active',1,10,NULL,145000,'Masters'),
(1002,'Meera','Nair','Female','1989-08-21','2017-06-01',NULL,'Active',2,4,NULL,128000,'Masters'),
(1003,'Kabir','Rao','Male','1985-11-03','2015-09-10',NULL,'Active',3,6,NULL,118000,'Masters'),
(1004,'Isha','Kulkarni','Female','1990-02-18','2018-01-08',NULL,'Active',4,7,NULL,92000,'Bachelors'),
(1005,'Vivaan','Das','Male','1988-07-09','2017-03-20',NULL,'Active',5,9,NULL,86000,'Bachelors');

INSERT INTO employees VALUES
(1006,'Ananya','Patil','Female','1998-01-14','2021-07-12',NULL,'Active',1,1,1001,72000,'Bachelors'),
(1007,'Reyansh','Gupta','Male','1996-09-22','2020-03-02',NULL,'Active',1,2,1001,108000,'Masters'),
(1008,'Saanvi','Joshi','Female','1999-05-30','2022-11-14',NULL,'Active',1,1,1001,69000,'Bachelors'),
(1009,'Arjun','More','Male','1995-12-11','2019-04-01','2023-08-18','Resigned',1,1,1001,76000,'Bachelors'),
(1010,'Diya','Menon','Female','1997-03-25','2021-02-08',NULL,'Active',2,3,1002,58000,'Bachelors'),
(1011,'Aditya','Singh','Male','1994-06-17','2018-10-15',NULL,'Active',2,3,1002,64000,'Bachelors'),
(1012,'Tara','Reddy','Female','1992-10-02','2019-07-01','2024-02-12','Resigned',2,3,1002,61000,'Masters'),
(1013,'Neil','Fernandes','Male','1998-04-28','2022-05-16',NULL,'Active',3,5,1003,52000,'Bachelors'),
(1014,'Mira','Chopra','Female','1995-01-19','2020-08-03',NULL,'Active',3,5,1003,61000,'Masters'),
(1015,'Rohan','Pillai','Male','1993-09-07','2019-12-02',NULL,'Active',4,7,1004,88000,'Masters'),
(1016,'Aditi','Bose','Female','1997-07-23','2021-09-13','2023-12-01','Resigned',4,7,1004,79000,'Bachelors'),
(1017,'Karan','Jain','Male','1999-02-04','2023-01-09',NULL,'Active',5,8,1005,44000,'Bachelors'),
(1018,'Nisha','Pawar','Female','1996-11-16','2020-06-22',NULL,'Active',5,8,1005,51000,'Bachelors'),
(1019,'Yash','Khan','Male','1994-03-13','2018-04-16','2022-10-31','Terminated',5,8,1005,47000,'Diploma'),
(1020,'Sara','Iyer','Female','1998-12-05','2022-02-14',NULL,'Active',1,1,1001,74000,'Masters');

INSERT INTO performance_reviews VALUES
(1,1001,'2024-12-15',4.6,96.0,1),(2,1002,'2024-12-15',4.4,92.0,1),
(3,1003,'2024-12-15',4.2,90.0,0),(4,1004,'2024-12-15',4.0,88.0,0),
(5,1005,'2024-12-15',4.1,91.0,0),(6,1006,'2024-12-15',4.5,95.0,1),
(7,1007,'2024-12-15',4.7,98.0,1),(8,1008,'2024-12-15',3.8,84.0,0),
(9,1009,'2023-06-30',3.1,70.0,0),(10,1010,'2024-12-15',3.9,86.0,0),
(11,1011,'2024-12-15',4.0,89.0,0),(12,1012,'2023-12-15',2.8,65.0,0),
(13,1013,'2024-12-15',4.2,91.0,1),(14,1014,'2024-12-15',4.4,94.0,1),
(15,1015,'2024-12-15',3.7,82.0,0),(16,1016,'2023-06-30',3.0,68.0,0),
(17,1017,'2024-12-15',3.6,80.0,0),(18,1018,'2024-12-15',4.1,90.0,0),
(19,1019,'2022-06-30',2.5,58.0,0),(20,1020,'2024-12-15',4.3,93.0,1);

-- Quick validation
SELECT 'departments' AS table_name, COUNT(*) AS row_count FROM departments
UNION ALL SELECT 'job_roles', COUNT(*) FROM job_roles
UNION ALL SELECT 'employees', COUNT(*) FROM employees
UNION ALL SELECT 'performance_reviews', COUNT(*) FROM performance_reviews;
