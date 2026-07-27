CREATE TABLE test(
employee SERIAL PRIMARY KEY,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
department VARCHAR(50),
salary DECIMAL(10,2) CHECK (salary > 0),
joining_date DATE NOT NULL,
age INT CHECK (age >= 18)
);

SELECT * FROM test;

INSERT INTO test (first_name, last_name, department, salary, joining_date, age)
VALUES ('Amit', 'Sharma', 'IT', 60000.00, '2022-05-01',29),
('Neha', 'Patel', 'HR',55000.00, '2021-08-15',32),
('Ravi', 'Kumar', 'Finance', 70000.00, '2020-03-10', 35),
('Anjali','Verma', 'IT',65000.00, '2019-11-22',28),
('Suresh', 'Reddy', 'Operations', 50000.00, '2023-01-10', 26);


--Assignment Questions
--Q.1: Retrieve all test first_names and their departments.
SELECT first_name, department FROM test;

--Q.2: Update the salary of all employees in the 'IT' department by increasing it by 10%.
UPDATE test 
SET salary= salary + (salary*0.1)
WHERE department = 'IT';

SELECT * FROM test ;

--Q3: Delete all test who are older than 34 years.
DELETE FROM test
WHERE age>34;

--Q4: Add a new column 'email' to the 'Test' table
ALTER TABLE test
ADD COLUMN email VARCHAR(20);


--Q5: Rename the 'department' column to 'dept_name'.

ALTER TABLE test
RENAME COLUMN department to dept_name;

--Q6: Retrieve the name of employees who joined after Junuary 1,2021.
SELECT first_name, last_name, joining_date FROM test
WHERE  joining_date > '2021-01-01';

--Q7: Change the data type of the 'salary' column to 'INTEGER'.
SELECT * FROM test;

ALTER TABLE test
ALTER COLUMN salary TYPE integer USING salary::integer; 

--Q8: List all test with their age and salary in descending order of salary.
SELECT first_name, age, salary FROM test
ORDER BY salary DESC;

--Q9: Insert a new emloyee with the following details:
--(Raj, Singh, Marketing, 60000, '2023-09-15',30)
INSERT INTO test(first_name, last_name, dept_name, salary, joining_date, age)
VALUES('Raj', 'Singh','Marketing',60000,'2023-09-15',30)

--Q10:Update age of test +1 to every employee
UPDATE test
SET age= age+1;
SELECT * FROM test
