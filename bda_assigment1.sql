create schema university;
use  university;
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100)
);
ALTER TABLE Departments ADD head_of_department VARCHAR(100);
INSERT INTO Departments VALUES 
(1, 'Computer Science', 'Dr. Rao'),
 (2, 'Electronics', 'Dr. Menon'),
 (3, 'Mathematics', 'Dr. Kapoor'),
 (4, 'Management', 'Dr. Iyer'),
 (5, 'Physics', 'Dr. Joshi');
 
CREATE TABLE Programs (
    program_id INT PRIMARY KEY,
    program_name VARCHAR(100),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);
INSERT INTO Programs VALUES 
(101, 'BSc Computer Science', 1),
 (102, 'BSc Electronics', 2),
 (103, 'BSc Mathematics', 3),
 (104, 'BBA', 4),
 (105, 'BSc Physics', 5);

CREATE TABLE Subjects (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(100),
    program_id INT,
    FOREIGN KEY (program_id) REFERENCES Programs(program_id)
);

INSERT INTO Subjects VALUES 
(201, 'Data Structures', 101),
 (202, 'Analog Circuits', 102),
 (203, 'Calculus', 103),
 (204, 'Principles of Management', 104),
 (205, 'Quantum Mechanics', 105);


CREATE TABLE Strength (
    strength_id INT PRIMARY KEY,
    program_id INT,
    year INT,
    total_students INT,
    FOREIGN KEY (program_id) REFERENCES Programs(program_id)
);

INSERT INTO Strength VALUES (301, 101, 2024, 120),
 (302, 102, 2024, 80),
 (303, 103, 2024, 100),
 (304, 104, 2024, 90),
 (305, 105, 2024, 70);

DROP TABLE IF EXISTS Subjects;
UPDATE Departments SET head_of_department = 'Dr. Sharma' WHERE dept_id = 3;
DELETE FROM Subjects WHERE subject_id = 205;