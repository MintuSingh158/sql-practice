CREATE DATABASE college_base;
USE college_base;

CREATE TABLE student (
    rollno INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT NOT NULL,
    grade VARCHAR(1),
    city VARCHAR(20)
);

INSERT INTO student (rollno, name, marks, grade, city)
VALUES
    (101, "Anil", 78, "C", "Pune"),
    (102, "Bhumika", 93, "A", "Mumbai"),
    (103, "Chetan", 85, "B", "Mumbai"),
    (104, "Dhruv", 96, "A", "Delhi"),
    (105, "Emanuel", 12, "F", "Delhi"),
    (106, "Farah", 82, "B", "Delhi");



SELECT rollno, marks
FROM
    student; # Syntex: SELECT colm1, colm2 FROM table_name;

# DISTINCT: Remove duplicates and shows the unique ones.
SELECT DISTINCT city
FROM
    student;

SELECT *
FROM
    student;

# WHERE clause used to show result using condition.
SELECT *
FROM
    student
WHERE
    marks > 80;

SELECT name
FROM
    student
WHERE
    city = "Mumbai";

# BETWEEN - Give all result between 2 numbers.
SELECT *
FROM
    student
WHERE
    marks BETWEEN 80 AND 90;

# IN - Select all datas as the given list.
SELECT *
FROM
    student
WHERE
    city IN ("Delhi", "Mumbai");

# NOT IN - Select all datas except the given list.
SELECT *
FROM
    student
WHERE
    city NOT IN ("Delhi", "Mumbai");

# LIMIT - Sets an upper limit on number of rows to be returned.
SELECT *
FROM
    student
LIMIT 3;

# ORDER BY - To sort data in asc or desc order
SELECT *
FROM
    student
ORDER BY
    marks ASC;



# AGGREGATE FUNCTIONS
SELECT MAX(marks)
FROM
    student; # MAX - returns max values

SELECT MIN(marks)
FROM
    student; # MIN - returns min values

SELECT COUNT(marks)
FROM
    student; # COUNT - returns count of records

# GROUP BY - Used to present datas in group
SELECT city, MAX(marks) AS highest_marks # using AS we can give temp name.
FROM
    student
GROUP BY
    city
ORDER BY
    highest_marks DESC;

# HAVING - Used to put condition on groups
SELECT city, COUNT(name)
FROM
    student
GROUP BY
    city
HAVING
    MAX(marks) > 90;

# UPDATE - use to update existing data
UPDATE student
SET
    grade = "O"
WHERE
    grade = "A";


UPDATE student
SET
    marks = marks + 1;

SELECT *
FROM
    student
ORDER BY
    rollno;

DELETE FROM student
WHERE
    grade = "F";


# Alter - Use to change the schema
# ADD COLUMN - To add column
ALTER TABLE student
ADD COLUMN age INT NOT NULL DEFAULT 19; 

# DROP COLUMN - To delete column
ALTER TABLE student
DROP COLUMN age;

# CHANGE COLUMN - Use to rename column
ALTER TABLE student
CHANGE COLUMN age std_age INT;

# MODIFY COLUMN - Use to modify datatype/constraint
ALTER TABLE student
MODIFY age VARCHAR(2);

# RENAME TO - Use to rename table
ALTER TABLE student
RENAME TO std;

ALTER TABLE std
RENAME TO student;

# TRUNCATE - Use to delete data from table
TRUNCATE TABLE student;


