CREATE DATABASE college_base;
use college_base;

CREATE TABLE student(
    rollno INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT NOT NULL,
    grade VARCHAR(1),
    city VARCHAR(20)
);

INSERT INTO student
(rollno, name, marks, grade, city)
VALUES
(101, "Anil", 78, "C", "Pune"),
(102, "Bhumika", 93, "A", "Mumbai"),
(103, "Chetan", 85, "B", "Mumbai"),
(104, "Dhruv", 96, "A", "Delhi"),
(105, "Emanuel", 12, "F", "Delhi"),
(106, "Farah", 82, "B", "Delhi");



SELECT rollno, marks FROM student; # Syntex: SELECT colm1, colm2 FROM table_name;

# DISTINCT: Remove duplicates and shows the unique ones.
SELECT DISTINCT city FROM student;

SELECT * FROM student;

# WHERE clause used to show resut using condition.
SELECT * FROM student WHERE marks > 80;
SELECT name FROM student WHERE city="Mumbai";

# BETWEEN - Give all result between 2 numbers.
SELECT * FROM student WHERE marks BETWEEN 80 AND 90;

# IN - Select all datas as the given condition.
SELECT * FROM student WHERE city IN ("Delhi", "Mumbai");

# IN - Select all datas except the given condition.
SELECT * FROM student WHERE city NOT IN ("Delhi", "Mumbai");

# LIMIT - Sets an upper limit on number of rows to be returned.
SELECT * FROM student LIMIT 3;

# ORDER BY - To sort data in asc or desc order
SELECT * FROM student ORDER BY marks ASC;



# AGGREGATE FUNCTIONS
SELECT MAX(marks) FROM student; # MAX - returns max values
SELECT MIN(marks) FROM student; # MIN - returns min values
SELECT COUNT(marks) FROM student; # COUNT - returns count of records

# GROUP BY - Used to present datas in group
SELECT city, MAX(marks) AS highest_marks FROM student GROUP BY city ORDER BY highest_marks DESC; # using AS we can give temp name.
