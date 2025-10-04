CREATE DATABASE cakehubdb;

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY identity(1,1),
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(20),
    Address VARCHAR(200)
);
INSERT INTO Customer (Name, Email, Phone, Address) VALUES
('Alice Kim', 'alice@example.com', '0712345678', 'Nairobi'),
('Brian Otieno', 'brian@example.com', '0723456789', 'Kisumu'),
('Catherine Mwangi', 'cathy@example.com', '0734567890', 'Mombasa'),
('Daniel Mutua', 'daniel@example.com', '0745678901', 'Nakuru'),
('Evelyn Njeri', 'evelyn@example.com', '0756789012', 'Nyeri'),
('Francis Kariuki', 'francis@example.com', '0767890123', 'Thika'),
('Grace Achieng', 'grace@example.com', '0778901234', 'Kisii'),
('Henry Oduor', 'henry@example.com', '0789012345', 'Eldoret'),
('Irene Wanjiku', 'irene@example.com', '0790123456', 'Machakos'),
('James Mworia', 'james@example.com', '0701234567', 'Meru');
 SELECT * FROM Customer

 CREATE TABLE CakeHub (
    HubID INT PRIMARY KEY identity(1,1),
    HubName VARCHAR(100),
    Location VARCHAR(100),
    Phone VARCHAR(20)
);

INSERT INTO CakeHub (HubName, Location, Phone) VALUES
('Sweet Treats Hub', 'Nairobi CBD', '0711001100'),
('Golden Cakes Hub', 'Kisumu Town', '0722002200'),
('Delightful Bakes', 'Mombasa City', '0733003300'),
('Happy Moments Hub', 'Nakuru Town', '0744004400'),
('Fluffy Cakes Hub', 'Nyeri Town', '0755005500'),
('Choco Heaven', 'Thika', '0766006600'),
('Creamy Bliss', 'Kisii', '0777007700'),
('Royal Cakes Hub', 'Eldoret', '0788008800'),
('Vanilla Magic', 'Machakos', '0799009900'),
('Frosty Delights', 'Meru', '0700001000');
SELECT * FROM CakeHub

CREATE TABLE Cakes (
    CakeID INT PRIMARY KEY identity (1,1),
    CakeName VARCHAR(100),
    Price DECIMAL(8,2),
    HubID INT,
    FOREIGN KEY (HubID) REFERENCES CakeHub(HubID)
);

INSERT INTO Cakes (CakeName, Price, HubID) VALUES
('Chocolate Fudge Cake', 1200.00, 1),
('Vanilla Cream Cake', 1000.00, 2),
('Red Velvet Cake', 1500.00, 3),
('Black Forest Cake', 1400.00, 4),
('Lemon Zest Cake', 1100.00, 5),
('Strawberry Delight', 1300.00, 6),
('Carrot Walnut Cake', 1250.00, 7),
('Coffee Mocha Cake', 1350.00, 8),
('Mango Passion Cake', 1150.00, 9),
('Blueberry Cheesecake', 1600.00, 10);
SELECT * FROM Cakes

UPDATE Cakes
SET price = 1800
WHERE cakename = 'Red Velvet cake';

DELETE FROM Cakes
WHERE cakeid = 3;


CREATE TABLE Orders (
    OrderID INT PRIMARY KEY identity(1,1),
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, '2025-10-01', 2400.00),
(2, '2025-10-02', 1200.00),
(3, '2025-10-03', 1500.00),
(4, '2025-10-03', 1400.00),
(5, '2025-10-04', 1000.00),
(6, '2025-10-04', 1100.00),
(7, '2025-10-05', 2000.00),
(8, '2025-10-05', 1350.00),
(9, '2025-10-06', 1600.00),
(10, '2025-10-06', 1800.00);
SELECT *FROM Orders

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY identity (1,1),
    OrderID INT,
    CakeID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (CakeID) REFERENCES Cakes(CakeID)
);

INSERT INTO OrderDetails (OrderID, CakeID, Quantity) VALUES
(1, 1, 2),  
(1, 2, 1),  
(2, 3, 1),
(3, 4, 1),
(4, 5, 2),
(5, 6, 1),
(6, 7, 1),
(7, 8, 2),
(8, 9, 1),
(9, 10, 1);
SELECT * FROM OrderDetails

DELETE FROM OrderDetails
WHERE cakeid = 3;  


CREATE TABLE Employee (
    employeeid INT PRIMARY KEY identity (1,1),
    fullname VARCHAR(100),
    position VARCHAR(50),
    phone VARCHAR(20),
    hubid INT,  
    FOREIGN KEY (hubid) REFERENCES Cakehub(hubid)
);
INSERT INTO Employee (fullname, position, phone, hubid) VALUES
('Alice Mwangi', 'Baker', '0712345678', 1),
('Brian Otieno', 'Cashier', '0723456789', 1),
('Caroline Njeri', 'Delivery Staff', '0734567890', 1),
('David Kamau', 'Manager', '0745678901', 2),
('Eva Wambui', 'Baker', '0756789012', 2),
('Francis Oduor', 'Cashier', '0767890123', 2),
('Grace Achieng', 'Delivery Staff', '0778901234', 3),
('Henry Mwenda', 'Baker', '0789012345', 3),
('Irene Chebet', 'Cashier', '0790123456', 3),
('James Kariuki', 'Delivery Staff', '0701234567', 3);
SELECT * FROM Employee

SELECT  
    c.customerid,
    c.name AS customer_name,
    c.phone,
    o.orderid,
    o.orderdate
FROM 
    Customer c
    INNER JOIN Orders o 
        ON c.customerid = o.customerid;

SELECT 
    e.employeeid,
    e.fullname,
    e.position,
    c.hubname,
    c.location
FROM 
    Employee e
    INNER JOIN Cakehub c 
        ON e.hubid = c.hubid;


