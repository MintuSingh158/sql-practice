USE xyz;

CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    salary INT
);

INSERT INTO employee (id, name, salary)
VALUES
    (1, "Adam", 25000),
    (2, "Bob", 34000),
    (3, "Casey", 45000);

SELECT *
FROM
    employee;