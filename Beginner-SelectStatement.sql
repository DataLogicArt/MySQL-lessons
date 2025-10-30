 DROP DATABASE IF EXISTS `Library`;
CREATE DATABASE `Library`;
USE `Library`;


CREATE TABLE employee_information (
  employee_id INT NOT NULL,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  age INT,
  gender VARCHAR(10),
  birth_date DATE,
  PRIMARY KEY (employee_id)
);

CREATE TABLE employee_salary (
  employee_id INT NOT NULL,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  occupation VARCHAR(50),
  salary INT,
  dept_id INT
);


INSERT INTO employee_information (employee_id, first_name, last_name, age, gender, birth_date)
VALUES
(1,'Elena', 'Gladishevskaya', 46, 'Female','1979-09-25'),
(3,'Tom', 'Krut', 38, 'Male', '1987-03-04'),
(4, 'Amelya', 'Mokina', 31, 'Female', '1994-03-27'),
(5, 'Victor', 'Gusev', 63, 'Male', '1962-08-28'),
(6, 'Diana', 'Mirnaya', 48, 'Female', '1977-07-30'),
(7, 'Anna', 'Pokina', 37, 'Female', '1988-12-01'),
(8, 'Leonid', 'Krykov', 45, 'Male', '1980-11-11'),
(9, 'Alexander', 'Krasivyi', 40, 'Male', '1985-07-26'),
(10, 'Andrei', 'Derin', 36, 'Male', '1989-03-25'),
(11, 'Maxim', 'Krutoi', 42, 'Male', '1983-06-14'),
(12, 'Leonid', 'Snejnyi', 39, 'Male', '1986-07-27');


INSERT INTO employee_salary (employee_id, first_name, last_name, occupation, salary, dept_id)
VALUES
(1, 'Elena', 'Gladishevskaya', 'Library Director', 74000,1),
(2, 'Robert', 'Borisov', 'Deputy Director', 70000,1),
(3, 'Tom', 'Krut', 'Entrepreneur', 50000,1),
(4, 'Amelya', 'Mokina', 'Assistant to the Director of Library', 25000,1),
(5, 'Victor', 'Gusev', 'Office Manager', 50000,1),
(6, 'Diana', 'Mirnaya', 'Office Manager', 60000,1),
(7, 'Ann', 'Pokina', 'Nurse', 55000,4),
(8, 'Leonid', 'Krykov', 'Librarian', 56000,3),
(9, 'Alexander', 'Krasivyi', 'Accountant', 70000,6),
(10, 'Andrei', 'Derin', 'Artist', 20000, NULL),
(11, 'Maxim', 'Krutoi', 'Library Assistant', 47000, 3),
(12, 'Leonid', 'Snejnyi', 'Librarian', 53000,3);



CREATE TABLE recreation_departments (
  department_id INT NOT NULL AUTO_INCREMENT,
  department_name varchar(50) NOT NULL,
  PRIMARY KEY (department_id)
);

INSERT INTO recriation_departments (department_name)
VALUES
('Management'),
('IT'),
('Public Services'),
('Healthcare'),
('Security'),
('Finance');
