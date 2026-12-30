CREATE DATABASE pharmacy; 
USE pharmacy;

CREATE TABLE medicines(
medicine_id INT PRIMARY KEY,
medicine_name VARCHAR(100),
category VARCHAR(50),
price DECIMAL(10,2),
stock INT
);

INSERT INTO medicines VALUES
(1,'paracetamol', 'tablet',25.00, 100),
(2, 'Amoxicillin', 'antibiotic' ,80.00,50),
(3, 'Cetirizine', 'Tablet', 15.00, 200),
(4, 'Omeprazole', 'Capsule', 60.00, 75);

SELECT * FROM medicines;

#for retriving specific columns 
SELECT medicine_name, stock
FROM medicines;

#find medicines costing more than 30
SELECT* FROM medicines
WHERE stock >30;
#find medicines costing less than 30
SELECT * FROM medicines
WHERE stock <100;

#update and delete
UPDATE medicines 
SET price = 30
Where medicine_id = 1;

DELETE FROM medicines
WHERE medicine_id = 2;

CREATE TABLE suppliers(
supplier_id INT PRIMARY KEY,
supplier_name VARCHAR (20),
medicine_id INT,
city VARCHAR (20)
);

INSERT INTO suppliers VALUES
(101, 'pooja pharma', 1, 'solapur'),
(102, 'ABC pharma', 2, 'pune'),
(103, 'astella pharma', 3, 'mumbai'),
(104, 'star pharma', 5, 'nagpur');
SELECT* FROM suppliers;

#INNER JOIN (returs matching records from the table)
SELECT 
medicines.medicine_name,
suppliers.supplier_name,
suppliers.city
FROM medicines
INNER JOIN suppliers
ON medicines.medicine_id = suppliers.medicine_id;

#LEFT JOIN (Returns all records from the left table and matching records from the right table.)
SELECT 
medicines.medicine_name,
suppliers.supplier_name
FROM medicines
LEFT JOIN suppliers
ON medicines.medicine_id = suppliers.medicine_id;

#RIGHT JOIN (Return all records from the right table and matching records from the left table)
SELECT
medicines.medicine_name,
suppliers.supplier_name
FROM medicines
RIGHT JOIN suppliers
ON medicines.medicine_id = suppliers.medicine_id;

#FULL OUTER JOIN (Returns all matching and non-matching records from both table)
SELECT
medicines.medicine_name,
suppliers.supplier_name
FROM medicines
LEFT JOIN suppliers
ON medicines.medicine_id = suppliers.medicine_id
UNION
SELECT
medicines.medicine_name,
suppliers.supplier_name
FROM medicines
RIGHT JOIN suppliers
ON medicines.medicine_id = suppliers.medicine_id




