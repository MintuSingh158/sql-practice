CREATE DATABASE customer;
USE customer;

CREATE TABLE payments (
    customer_id INT PRIMARY KEY,
    customer VARCHAR(50) NOT NULL,
    mode VARCHAR(20) NOT NULL,
    city VARCHAR(20) NOT NULL,
    CHECK (mode IN ("Netbanking", "Credit Card", "Debit Card"))
);

INSERT INTO payments (customer_id, customer, mode, city)
VALUES
(101, 'Olivia Barrett', 'Netbanking', 'Portland'),
(102, 'Ethan Sinclair', 'Credit Card', 'Miami'),
(103, 'Maya Hernandez', 'Credit Card', 'Seattle'),
(104, 'Liam Donovan', 'Netbanking', 'Denver'),
(105, 'Sophia Nguyen', 'Credit Card', 'New Orleans'),
(106, 'Caleb Foster', 'Debit Card', 'Minneapolis'),
(107, 'Ava Patel', 'Debit Card', 'Phoenix'),
(108, 'Lucas Carter', 'Netbanking', 'Boston'),
(109, 'Isabella Martinez', 'Netbanking', 'Nashville'),
(110, 'Jackson Brooks', 'Credit Card', 'Boston');

SELECT mode, COUNT(customer)
FROM payments
GROUP BY mode;


