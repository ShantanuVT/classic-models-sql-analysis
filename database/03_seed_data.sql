-- Small DEMONSTRATION dataset only. It is not the full Classic Models dataset.
-- Use this to test the project structure and queries before importing the full sample dataset.

INSERT INTO productlines VALUES
('Classic Cars','Classic automobile scale models'),
('Vintage Cars','Vintage automobile scale models'),
('Motorcycles','Motorcycle scale models'),
('Trucks and Buses','Truck and bus scale models');

INSERT INTO offices VALUES
('1','San Francisco','USA','+1 650 555 0100'),
('2','London','UK','+44 20 5555 0100');

INSERT INTO employees VALUES
(1002,'Diane','Murphy','President','1',NULL),
(1056,'Mary','Patterson','Sales Manager','1',1002),
(1088,'Julie','Firrelli','Sales Rep','2',1056);

INSERT INTO customers VALUES
(1001,'Mini Wheels Co.','Tom','King','New York','USA',1088,50000),
(1002,'Classic Collectors','Anna','Smith','London','UK',1088,40000),
(1003,'Auto Hobby House','Raj','Patel','Mumbai','India',1056,30000),
(1004,'模型 World','Wei','Chen','Singapore','Singapore',1056,25000),
(1005,'Diecast Dreams','Maria','Garcia','Madrid','Spain',1088,35000),
(1006,'Road Legends','John','Brown','Chicago','USA',1088,45000);

INSERT INTO products VALUES
('S10_1001','1950s Classic Roadster','Classic Cars','1:18','North American Diecast',120,35.00,68.00),
('S10_1002','1960 Vintage Coupe','Vintage Cars','1:18','Auto Art Studio',35,42.00,85.00),
('S10_1003','Racing Sports Car','Classic Cars','1:24','North American Diecast',18,28.00,59.00),
('S10_1004','Retro Touring Sedan','Vintage Cars','1:18','Vintage Wheels Ltd',75,31.00,72.00),
('S10_1005','City Delivery Truck','Trucks and Buses','1:24','Scale Transport',200,19.00,42.00),
('S10_1006','Classic Police Motorcycle','Motorcycles','1:12','Moto Miniatures',12,16.00,39.00),
('S10_1007','Grand Prix Racer','Classic Cars','1:18','Auto Art Studio',90,44.00,92.00),
('S10_1008','Vintage Fire Engine','Trucks and Buses','1:24','Scale Transport',8,24.00,55.00);

INSERT INTO orders VALUES
(5001,'2024-01-10','2024-01-20','2024-01-18','Shipped',1001),
(5002,'2024-01-15','2024-01-25','2024-01-23','Shipped',1002),
(5003,'2024-02-02','2024-02-12','2024-02-15','Shipped',1003),
(5004,'2024-02-12','2024-02-22',NULL,'In Process',1001),
(5005,'2024-03-05','2024-03-15','2024-03-13','Shipped',1004),
(5006,'2024-03-18','2024-03-28','2024-03-27','Shipped',1005),
(5007,'2024-04-02','2024-04-12','2024-04-11','Shipped',1002),
(5008,'2024-04-20','2024-04-30',NULL,'On Hold',1006),
(5009,'2024-05-04','2024-05-14','2024-05-12','Shipped',1001),
(5010,'2024-05-18','2024-05-28','2024-05-27','Shipped',1003),
(5011,'2024-06-01','2024-06-11','2024-06-10','Shipped',1005),
(5012,'2024-06-12','2024-06-22','2024-06-20','Shipped',1006);

INSERT INTO orderdetails VALUES
(5001,'S10_1001',20,65.00,1),(5001,'S10_1005',10,40.00,2),
(5002,'S10_1002',15,82.00,1),(5002,'S10_1004',8,69.00,2),
(5003,'S10_1003',12,57.00,1),(5003,'S10_1006',10,37.00,2),
(5004,'S10_1001',25,65.00,1),(5004,'S10_1007',6,89.00,2),
(5005,'S10_1005',30,40.00,1),(5005,'S10_1008',5,52.00,2),
(5006,'S10_1002',18,82.00,1),(5006,'S10_1007',10,89.00,2),
(5007,'S10_1004',20,69.00,1),(5007,'S10_1001',10,65.00,2),
(5008,'S10_1008',12,52.00,1),
(5009,'S10_1001',15,65.00,1),(5009,'S10_1003',8,57.00,2),
(5010,'S10_1006',20,37.00,1),(5010,'S10_1005',15,40.00,2),
(5011,'S10_1002',10,82.00,1),(5011,'S10_1004',12,69.00,2),
(5012,'S10_1007',14,89.00,1),(5012,'S10_1003',10,57.00,2);

INSERT INTO payments VALUES
(1001,'CHK-1001-A','2024-01-25',1700),(1001,'CHK-1001-B','2024-05-25',1500),
(1002,'CHK-1002-A','2024-02-01',1800),(1002,'CHK-1002-B','2024-04-15',2200),
(1003,'CHK-1003-A','2024-02-20',900),(1003,'CHK-1003-B','2024-05-25',1200),
(1004,'CHK-1004-A','2024-03-20',1200),
(1005,'CHK-1005-A','2024-04-01',2500),(1005,'CHK-1005-B','2024-06-15',1000),
(1006,'CHK-1006-A','2024-06-25',2100);
