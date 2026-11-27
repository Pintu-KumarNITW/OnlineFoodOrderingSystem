DROP DATABASE IF EXISTS OnlineFoodOrdering;
CREATE DATABASE OnlineFoodOrdering;
USE OnlineFoodOrdering;
-- ==================================================
-- 1. TABLE CREATION
-- ==================================================
CREATE TABLE Customer
(
    Customer_ID INT AUTO_INCREMENT PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15) UNIQUE,
    Password_Hash VARCHAR(255) NOT NULL,   -- store a hash, never the plain password
    Gender ENUM('Male','Female','Other'),
    DOB DATE,
    Street VARCHAR(100),
    City VARCHAR(50),
    State VARCHAR(50),
    Pincode VARCHAR(10),
    Registration_Date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Restaurant
(
    Restaurant_ID INT AUTO_INCREMENT PRIMARY KEY,
    Restaurant_Name VARCHAR(100) NOT NULL,
    Owner_Name VARCHAR(100),
    Phone VARCHAR(15),
    Email VARCHAR(100) UNIQUE,
    Street VARCHAR(100),
    City VARCHAR(50),
    State VARCHAR(50),
    Pincode VARCHAR(10),
    Opening_Time TIME,
    Closing_Time TIME,
    Rating DECIMAL(2,1) DEFAULT 0.0
);

CREATE TABLE Menu_Item
(
    Item_ID INT AUTO_INCREMENT PRIMARY KEY,
    Restaurant_ID INT,
    Item_Name VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Availability BOOLEAN DEFAULT TRUE,
    FOREIGN KEY(Restaurant_ID) REFERENCES Restaurant(Restaurant_ID) ON DELETE CASCADE
);

CREATE TABLE Delivery_Person
(
    Delivery_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Phone VARCHAR(15),
    Vehicle_Type VARCHAR(50),
    Vehicle_Number VARCHAR(30),
    Status ENUM('Available','Busy') DEFAULT 'Available'
);

CREATE TABLE Orders
(
    Order_ID INT AUTO_INCREMENT PRIMARY KEY,
    Customer_ID INT,
    Restaurant_ID INT,
    Delivery_ID INT,
    Order_Date DATETIME DEFAULT CURRENT_TIMESTAMP,
    Delivery_Address VARCHAR(200),
    Order_Status ENUM('Placed','Preparing','Out For Delivery','Delivered','Cancelled') DEFAULT 'Placed',
    Total_Amount DECIMAL(10,2) DEFAULT 0,   -- maintained by trigger from Order_Item
    FOREIGN KEY(Customer_ID) REFERENCES Customer(Customer_ID),
    FOREIGN KEY(Restaurant_ID) REFERENCES Restaurant(Restaurant_ID),
    FOREIGN KEY(Delivery_ID) REFERENCES Delivery_Person(Delivery_ID)
);

CREATE TABLE Order_Item
(
    Order_Item_ID INT AUTO_INCREMENT PRIMARY KEY,
    Order_ID INT,
    Item_ID INT,
    Quantity INT NOT NULL,
    Price DECIMAL(10,2),
    FOREIGN KEY(Order_ID) REFERENCES Orders(Order_ID) ON DELETE CASCADE,
    FOREIGN KEY(Item_ID) REFERENCES Menu_Item(Item_ID)
);

CREATE TABLE Payment
(
    Payment_ID INT AUTO_INCREMENT PRIMARY KEY,
    Order_ID INT,
    Payment_Method ENUM('Cash','UPI','Card'),
    Payment_Status ENUM('Pending','Paid','Failed') DEFAULT 'Pending',
    Payment_Date DATETIME,
    Amount DECIMAL(10,2),
    FOREIGN KEY(Order_ID) REFERENCES Orders(Order_ID)
);

CREATE TABLE Review
(
    Review_ID INT AUTO_INCREMENT PRIMARY KEY,
    Customer_ID INT,
    Restaurant_ID INT,
    Rating INT CHECK(Rating BETWEEN 1 AND 5),
    Comment VARCHAR(300),
    Review_Date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(Customer_ID) REFERENCES Customer(Customer_ID),
    FOREIGN KEY(Restaurant_ID) REFERENCES Restaurant(Restaurant_ID)
);

-- ==================================================
-- 2. DATA INSERTIONS
-- ==================================================

INSERT INTO Customer (First_Name, Last_Name, Email, Phone, Password_Hash, Gender, DOB, Street, City, State, Pincode) VALUES
('Ayush','Raj','ayushraj@gmail.com','9155938119',SHA2('ayush123',256),'Male','2001-02-15','Boring Road','Patna','Bihar','800001'),
('Pratibha','Kumari Gupta','pratibha@gmail.com','9876500002',SHA2('pratibha123',256),'Female','2002-04-10','Sakchi','Jamshedpur','Jharkhand','831001'),
('Aman','Gupta','amangupta@gmail.com','9876500003',SHA2('aman123',256),'Male','2001-08-25','Morabadi','Ranchi','Jharkhand','834008'),
('Gita','Kumari','gita@gmail.com','9876500004',SHA2('gita123',256),'Female','2000-12-18','Ashok Rajpath','Patna','Bihar','800004'),
('Rahul','Sharma','rahul@gmail.com','9876500005',SHA2('rahul123',256),'Male','2000-05-15','Doranda','Ranchi','Jharkhand','834002'),
('Priya','Singh','priya@gmail.com','9876500006',SHA2('priya123',256),'Female','2001-08-20','Kankarbagh','Patna','Bihar','800020'),
('Rohan','Kumar','rohan@gmail.com','9876500007',SHA2('rohan123',256),'Male','2002-03-12','Kadma','Jamshedpur','Jharkhand','831005'),
('Sneha','Verma','sneha@gmail.com','9876500008',SHA2('sneha123',256),'Female','2001-10-08','Lalpur','Ranchi','Jharkhand','834001'),
('Amit','Kumar','amit@gmail.com','9876500009',SHA2('amit123',256),'Male','1999-11-21','Rajendra Nagar','Patna','Bihar','800016'),
('Neha','Sinha','neha@gmail.com','9876500010',SHA2('neha123',256),'Female','2002-06-05','Main Road','Ranchi','Jharkhand','834001'),
('Pintu','Kumar','pintu@gmail.com','9876500011',SHA2('pintu123',256),'Male','2002-09-14','Hanuman Nagar','Patna','Bihar','800026'),
('Anjali','Kumari','anjali@gmail.com','9876500012',SHA2('anjali123',256),'Female','2001-07-30','Bistupur','Jamshedpur','Jharkhand','831001'),
('Vikash','Yadav','vikash@gmail.com','9876500013',SHA2('vikash123',256),'Male','2000-03-09','Kanke Road','Ranchi','Jharkhand','834008'),
('Ritika','Sharma','ritika@gmail.com','9876500014',SHA2('ritika123',256),'Female','2001-05-19','Kankarbagh','Patna','Bihar','800020'),
('Saurabh','Mishra','saurabh@gmail.com','9876500015',SHA2('saurabh123',256),'Male','2000-01-11','Harmu','Ranchi','Jharkhand','834002');

INSERT INTO Restaurant (Restaurant_Name,Owner_Name,Phone,Email,Street,City,State,Pincode,Opening_Time,Closing_Time,Rating) VALUES
('Dominos','Rajesh Kumar','9000000001','dominos@gmail.com','Main Road','Patna','Bihar','800001','10:00:00','23:00:00',0),
('Pizza Hut','Suresh Singh','9000000002','pizzahut@gmail.com','Bistupur Main Road','Jamshedpur','Jharkhand','831001','09:00:00','22:30:00',0),
('Burger King','Ankit Verma','9000000003','burgerking@gmail.com','Circular Road','Ranchi','Jharkhand','834001','10:30:00','22:00:00',0),
('KFC','Ajay Gupta','9000000004','kfc@gmail.com','Exhibition Road','Patna','Bihar','800001','09:30:00','23:00:00',0),
('McDonalds','Vivek Sharma','9000000005','mcd@gmail.com','Main Road','Ranchi','Jharkhand','834001','09:00:00','23:00:00',0),
('Biryani House','Faizan Khan','9000000006','biryani@gmail.com','Frazer Road','Patna','Bihar','800001','11:00:00','23:30:00',0),
('Subway','Anil Singh','9000000007','subway@gmail.com','Bistupur','Jamshedpur','Jharkhand','831001','09:00:00','22:00:00',0),
('Haldiram','Rakesh Jain','9000000008','haldiram@gmail.com','Kutchery Road','Ranchi','Jharkhand','834001','08:00:00','23:00:00',0),
('Cafe Coffee Day','Amit Jain','9000000009','ccd@gmail.com','Dak Bungalow Road','Patna','Bihar','800001','08:00:00','22:00:00',0),
('Barbeque Nation','Manoj Verma','9000000010','bbq@gmail.com','Kanke Road','Ranchi','Jharkhand','834008','12:00:00','23:00:00',0);

INSERT INTO Menu_Item (Restaurant_ID,Item_Name,Category,Price,Availability) VALUES
(1,'Veg Pizza','Pizza',249,TRUE),
(1,'Cheese Burst Pizza','Pizza',399,TRUE),
(1,'Farmhouse Pizza','Pizza',349,TRUE),
(1,'Garlic Bread','Side',129,TRUE),
(1,'Pepsi','Drink',60,TRUE),
(2,'Margherita','Pizza',199,TRUE),
(2,'Veg Supreme','Pizza',299,TRUE),
(2,'Chicken Supreme','Pizza',449,TRUE),
(2,'Garlic Breadsticks','Side',149,TRUE),
(2,'Coke','Drink',60,TRUE),
(3,'Veg Burger','Burger',149,TRUE),
(3,'Chicken Burger','Burger',199,TRUE),
(3,'French Fries','Snacks',99,TRUE),
(3,'Chicken Nuggets','Snacks',179,TRUE),
(3,'Sprite','Drink',60,TRUE),
(4,'Chicken Bucket','Chicken',599,TRUE),
(4,'Hot Wings','Chicken',249,TRUE),
(4,'Zinger Burger','Burger',229,TRUE),
(4,'Krushers','Drink',149,TRUE),
(4,'French Fries','Snacks',129,TRUE),
(5,'McAloo Tikki','Burger',99,TRUE),
(5,'McVeggie','Burger',149,TRUE),
(5,'McChicken','Burger',199,TRUE),
(5,'French Fries','Snacks',119,TRUE),
(5,'Cold Coffee','Drink',129,TRUE),
(6,'Chicken Biryani','Biryani',299,TRUE),
(6,'Mutton Biryani','Biryani',399,TRUE),
(6,'Veg Biryani','Biryani',249,TRUE),
(6,'Raita','Side',49,TRUE),
(6,'Mineral Water','Drink',20,TRUE),
(7,'Veg Sub','Sandwich',199,TRUE),
(7,'Chicken Sub','Sandwich',249,TRUE),
(7,'Paneer Sub','Sandwich',229,TRUE),
(7,'Cookies','Dessert',49,TRUE),
(7,'Cold Drink','Drink',60,TRUE),
(8,'Raj Kachori','Snacks',149,TRUE),
(8,'Chole Bhature','North Indian',199,TRUE),
(8,'Samosa','Snacks',30,TRUE),
(8,'Rasgulla','Dessert',40,TRUE),
(8,'Lassi','Drink',70,TRUE),
(9,'Cappuccino','Coffee',180,TRUE),
(9,'Cold Coffee','Coffee',220,TRUE),
(9,'Cafe Latte','Coffee',200,TRUE),
(9,'Brownie','Dessert',150,TRUE),
(9,'Garlic Toast','Snack',130,TRUE),
(10,'Paneer Tikka','Starter',320,TRUE),
(10,'Chicken Tikka','Starter',380,TRUE),
(10,'Veg Manchurian','Chinese',260,TRUE),
(10,'Hakka Noodles','Chinese',240,TRUE),
(10,'Ice Cream','Dessert',120,TRUE);

INSERT INTO Delivery_Person (Name,Phone,Vehicle_Type,Vehicle_Number,Status) VALUES
('Rakesh Kumar','8888880001','Bike','BR01AA1001','Available'),
('Sanjay Singh','8888880002','Scooter','BR01AA1002','Busy'),
('Mohit Sharma','8888880003','Bike','JH01BB2001','Available'),
('Deepak Verma','8888880004','Bike','DL01CC3001','Available'),
('Ankit Kumar','8888880005','Scooter','BR01AA1005','Available'),
('Ravi Raj','8888880006','Bike','BR01AA1006','Busy'),
('Sonu Gupta','8888880007','Bike','BR01AA1007','Available'),
('Rohit Singh','8888880008','Scooter','BR01AA1008','Available'),
('Vikas Kumar','8888880009','Bike','BR01AA1009','Busy'),
('Aman Raj','8888880010','Bike','BR01AA1010','Available'),
('Pankaj Kumar','8888880011','Scooter','BR01AA1011','Available'),
('Ajay Singh','8888880012','Bike','BR01AA1012','Busy'),
('Mukesh Kumar','8888880013','Bike','BR01AA1013','Available'),
('Abhishek Raj','8888880014','Scooter','BR01AA1014','Available'),
('Nitesh Kumar','8888880015','Bike','BR01AA1015','Busy'),
('Karan Gupta','8888880016','Bike','BR01AA1016','Available'),
('Arjun Kumar','8888880017','Scooter','BR01AA1017','Available'),
('Manish Singh','8888880018','Bike','BR01AA1018','Busy'),
('Satyam Kumar','8888880019','Bike','BR01AA1019','Available'),
('Shubham Raj','8888880020','Scooter','BR01AA1020','Available');

-- Address and total are filled in by the consistency step below
INSERT INTO Orders (Customer_ID,Restaurant_ID,Delivery_ID,Order_Status,Total_Amount) VALUES
(1,1,1,'Delivered',0),
(2,2,2,'Preparing',0),
(3,3,3,'Placed',0),
(4,4,4,'Out For Delivery',0),
(5,5,5,'Delivered',0),
(6,6,6,'Delivered',0),
(7,7,7,'Preparing',0),
(8,8,8,'Placed',0),
(9,9,9,'Delivered',0),
(10,10,10,'Delivered',0),
(11,1,11,'Placed',0),
(12,2,12,'Preparing',0),
(13,3,13,'Delivered',0),
(14,4,14,'Out For Delivery',0),
(15,5,15,'Delivered',0),
(1,6,16,'Delivered',0),
(2,7,17,'Placed',0),
(3,8,18,'Preparing',0),
(4,9,19,'Delivered',0),
(5,10,20,'Delivered',0),
(6,1,1,'Placed',0),
(7,2,2,'Cancelled',0),
(8,3,3,'Delivered',0),
(9,4,4,'Preparing',0),
(10,5,5,'Delivered',0),
(11,6,6,'Placed',0),
(12,7,7,'Delivered',0),
(13,8,8,'Out For Delivery',0),
(14,9,9,'Delivered',0),
(15,10,10,'Preparing',0);

INSERT INTO Order_Item (Order_ID,Item_ID,Quantity,Price) VALUES
(1,1,1,249),(1,4,2,129),
(2,6,1,199),(2,10,2,60),
(3,11,1,149),(3,13,1,99),
(4,16,1,599),(4,19,1,70),
(5,21,2,99),(5,25,1,120),
(6,26,1,299),(6,29,1,49),
(7,31,1,199),(7,34,2,49),
(8,36,1,149),(8,39,2,40),
(9,41,2,180),(9,44,1,150),
(10,46,1,320),(10,48,1,260),
(11,2,1,399),(11,5,1,60),
(12,7,2,299),(12,9,1,149),
(13,12,1,199),(13,15,1,60),
(14,17,2,249),(14,20,1,129),
(15,22,1,149),(15,24,2,119),
(16,27,1,399),(16,30,1,20),
(17,32,2,249),(17,35,1,60),
(18,37,1,199),(18,40,1,70),
(19,42,2,220),(19,45,1,130),
(20,47,1,380),(20,50,2,120),
(21,3,1,349),(21,4,1,129),
(22,8,2,449),(22,10,1,60),
(23,13,2,99),(23,14,1,179),
(24,18,2,229),(24,19,1,149),
(25,23,1,199),(25,24,1,119),
(26,28,2,249),(26,30,1,20),
(27,33,1,229),(27,35,2,60),
(28,38,2,30),(28,39,2,40),
(29,43,1,200),(29,44,1,150),
(30,49,2,240),(30,50,1,120);

INSERT INTO Payment (Order_ID,Payment_Method,Payment_Status,Payment_Date,Amount) VALUES
(1,'UPI','Paid',NOW(),648),
(2,'Card','Paid',NOW(),409),
(3,'Cash','Pending',NULL,248),
(4,'UPI','Paid',NOW(),669),
(5,'Cash','Paid',NOW(),318),
(6,'Card','Paid',NOW(),448),
(7,'UPI','Paid',NOW(),259),
(8,'Cash','Pending',NULL,239),
(9,'Card','Paid',NOW(),380),
(10,'UPI','Paid',NOW(),620),
(11,'Cash','Paid',NOW(),459),
(12,'Card','Paid',NOW(),510),
(13,'UPI','Paid',NOW(),298),
(14,'Cash','Pending',NULL,749),
(15,'Card','Paid',NOW(),219),
(16,'UPI','Paid',NOW(),349),
(17,'Cash','Paid',NOW(),249),
(18,'Card','Paid',NOW(),189),
(19,'UPI','Paid',NOW(),420),
(20,'Cash','Paid',NOW(),560),
(21,'Card','Paid',NOW(),529),
(22,'UPI','Failed',NOW(),399),
(23,'Cash','Paid',NOW(),179),
(24,'Card','Paid',NOW(),699),
(25,'UPI','Paid',NOW(),249),
(26,'Cash','Pending',NULL,319),
(27,'Card','Paid',NOW(),289),
(28,'UPI','Paid',NOW(),199),
(29,'Cash','Paid',NOW(),370),
(30,'Card','Paid',NOW(),610);

INSERT INTO Review (Customer_ID,Restaurant_ID,Rating,Comment) VALUES
(1,1,5,'Excellent Pizza'),
(2,2,4,'Very Good'),
(3,3,5,'Loved Burger'),
(4,4,4,'Nice Chicken'),
(5,5,5,'Awesome'),
(6,6,5,'Best Biryani'),
(7,7,4,'Fresh Sandwich'),
(8,8,5,'Delicious'),
(9,9,4,'Good Coffee'),
(10,10,5,'Amazing BBQ'),
(11,1,5,'Fast Delivery'),
(12,2,4,'Good Taste'),
(13,3,5,'Excellent'),
(14,4,3,'Average'),
(15,5,4,'Nice'),
(1,6,5,'Fantastic'),
(2,7,4,'Healthy Food'),
(3,8,5,'Loved It'),
(4,9,5,'Best Cafe'),
(5,10,5,'Excellent Service');

-- --------------------------------------------------
-- 2B. DATA CONSISTENCY
-- Derived values are computed from the data itself, so the
-- sample data can never contradict itself.
-- (Safe-update mode is switched off only for this block.)
-- --------------------------------------------------
SET SQL_SAFE_UPDATES = 0;

-- Line-item price = the menu price at the time of ordering
UPDATE Order_Item OI JOIN Menu_Item M ON OI.Item_ID = M.Item_ID
SET OI.Price = M.Price;

-- Order total = SUM(quantity * price) of its line items
UPDATE Orders O
SET O.Total_Amount = (SELECT SUM(OI.Quantity * OI.Price) FROM Order_Item OI WHERE OI.Order_ID = O.Order_ID);

-- Delivery address = the customer's own street + city
UPDATE Orders O JOIN Customer C ON O.Customer_ID = C.Customer_ID
SET O.Delivery_Address = CONCAT(C.Street, ', ', C.City);

-- Payment amount = order total
UPDATE Payment P JOIN Orders O ON P.Order_ID = O.Order_ID
SET P.Amount = O.Total_Amount;

-- Restaurant rating = average of its reviews
UPDATE Restaurant R
SET R.Rating = IFNULL((SELECT ROUND(AVG(Rv.Rating),1) FROM Review Rv WHERE Rv.Restaurant_ID = R.Restaurant_ID), 0);

-- Rider status = Busy only if the rider has an active order
UPDATE Delivery_Person D
SET D.Status = IF(EXISTS (SELECT 1 FROM Orders O
                          WHERE O.Delivery_ID = D.Delivery_ID
                            AND O.Order_Status IN ('Placed','Preparing','Out For Delivery')),
                  'Busy', 'Available');

SET SQL_SAFE_UPDATES = 1;
-- ==================================================
-- 3. STORED PROCEDURES
-- ==================================================

DELIMITER $$
CREATE PROCEDURE Add_New_Customer(
    IN p_First_Name VARCHAR(50), IN p_Last_Name VARCHAR(50), IN p_Email VARCHAR(100),
    IN p_Phone VARCHAR(15), IN p_Password_Hash VARCHAR(255), IN p_Gender ENUM('Male','Female','Other'),
    IN p_DOB DATE, IN p_Street VARCHAR(100), IN p_City VARCHAR(50), IN p_State VARCHAR(50), IN p_Pincode VARCHAR(10)
)
BEGIN
    INSERT INTO Customer (First_Name, Last_Name, Email, Phone, Password_Hash, Gender, DOB, Street, City, State, Pincode)
    VALUES (p_First_Name, p_Last_Name, p_Email, p_Phone, p_Password_Hash, p_Gender, p_DOB, p_Street, p_City, p_State, p_Pincode);
END$$

CREATE PROCEDURE Update_Customer_Phone(IN p_Customer_ID INT, IN p_New_Phone VARCHAR(15))
BEGIN
    UPDATE Customer SET Phone=p_New_Phone WHERE Customer_ID=p_Customer_ID;
END$$

CREATE PROCEDURE Delete_Customer(IN p_Customer_ID INT)
BEGIN
    DELETE FROM Customer WHERE Customer_ID=p_Customer_ID;
END$$

CREATE PROCEDURE Add_Restaurant(
    IN p_Name VARCHAR(100), IN p_Owner VARCHAR(100), IN p_Phone VARCHAR(15), IN p_Email VARCHAR(100),
    IN p_Street VARCHAR(100), IN p_City VARCHAR(50), IN p_State VARCHAR(50), IN p_Pincode VARCHAR(10),
    IN p_Open TIME, IN p_Close TIME, IN p_Rating DECIMAL(2,1)
)
BEGIN
    INSERT INTO Restaurant (Restaurant_Name, Owner_Name, Phone, Email, Street, City, State, Pincode, Opening_Time, Closing_Time, Rating)
    VALUES (p_Name, p_Owner, p_Phone, p_Email, p_Street, p_City, p_State, p_Pincode, p_Open, p_Close, p_Rating);
END$$

CREATE PROCEDURE Add_Menu_Item(IN p_Restaurant_ID INT, IN p_Item_Name VARCHAR(100), IN p_Category VARCHAR(50), IN p_Price DECIMAL(10,2))
BEGIN
    INSERT INTO Menu_Item (Restaurant_ID, Item_Name, Category, Price, Availability)
    VALUES (p_Restaurant_ID, p_Item_Name, p_Category, p_Price, TRUE);
END$$

CREATE PROCEDURE Update_Menu_Price(IN p_Item_ID INT, IN p_NewPrice DECIMAL(10,2))
BEGIN
    UPDATE Menu_Item SET Price=p_NewPrice WHERE Item_ID=p_Item_ID;
END$$

CREATE PROCEDURE Delete_Menu_Item(IN p_Item_ID INT)
BEGIN
    DELETE FROM Menu_Item WHERE Item_ID=p_Item_ID;
END$$

CREATE PROCEDURE Assign_Delivery(IN p_Order_ID INT, IN p_Delivery_ID INT)
BEGIN
    UPDATE Orders SET Delivery_ID=p_Delivery_ID WHERE Order_ID=p_Order_ID;
END$$

CREATE PROCEDURE Cancel_Order(IN p_Order_ID INT)
BEGIN
    UPDATE Orders SET Order_Status='Cancelled' WHERE Order_ID=p_Order_ID;
END$$

CREATE PROCEDURE Complete_Order(IN p_Order_ID INT)
BEGIN
    UPDATE Orders SET Order_Status='Delivered' WHERE Order_ID=p_Order_ID;
END$$

CREATE PROCEDURE Make_Payment(IN p_Order_ID INT, IN p_Method ENUM('Cash','UPI','Card'), IN p_Amount DECIMAL(10,2))
BEGIN
    DECLARE v_Open_Payment_ID INT;

    IF EXISTS (SELECT 1 FROM Payment WHERE Order_ID = p_Order_ID AND Payment_Status = 'Paid') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Order is already paid';
    END IF;

    -- Reuse a Pending/Failed payment row for this order if one exists, else create one
    SELECT Payment_ID INTO v_Open_Payment_ID
    FROM Payment
    WHERE Order_ID = p_Order_ID AND Payment_Status <> 'Paid'
    ORDER BY Payment_ID DESC LIMIT 1;

    IF v_Open_Payment_ID IS NULL THEN
        INSERT INTO Payment (Order_ID, Payment_Method, Payment_Status, Payment_Date, Amount)
        VALUES (p_Order_ID, p_Method, 'Paid', NOW(), p_Amount);
    ELSE
        UPDATE Payment
        SET Payment_Method = p_Method, Payment_Status = 'Paid', Payment_Date = NOW(), Amount = p_Amount
        WHERE Payment_ID = v_Open_Payment_ID;
    END IF;
END$$

CREATE PROCEDURE Add_Review(IN p_Customer_ID INT, IN p_Restaurant_ID INT, IN p_Rating INT, IN p_Comment VARCHAR(300))
BEGIN
    INSERT INTO Review (Customer_ID, Restaurant_ID, Rating, Comment)
    VALUES (p_Customer_ID, p_Restaurant_ID, p_Rating, p_Comment);
END$$

CREATE PROCEDURE Search_Menu(IN p_Item_Name VARCHAR(100))
BEGIN
    SELECT * FROM Menu_Item WHERE Item_Name LIKE CONCAT('%',p_Item_Name,'%');
END$$

CREATE PROCEDURE Customer_Order_History(IN p_Customer_ID INT)
BEGIN
    SELECT * FROM Orders WHERE Customer_ID=p_Customer_ID ORDER BY Order_Date DESC;
END$$

CREATE PROCEDURE Restaurant_Orders(IN p_Restaurant_ID INT)
BEGIN
    SELECT * FROM Orders WHERE Restaurant_ID=p_Restaurant_ID;
END$$

CREATE PROCEDURE Available_Delivery()
BEGIN
    SELECT * FROM Delivery_Person WHERE Status='Available';
END$$

CREATE PROCEDURE Total_Sales()
BEGIN
    SELECT SUM(Amount) AS Total_Sales FROM Payment WHERE Payment_Status='Paid';
END$$

CREATE PROCEDURE Monthly_Sales()
BEGIN
    SELECT YEAR(Payment_Date) AS Year, MONTH(Payment_Date) AS Month, SUM(Amount) AS Total_Sales
    FROM Payment
    WHERE Payment_Status = 'Paid'
    GROUP BY YEAR(Payment_Date), MONTH(Payment_Date)
    ORDER BY Year, Month;
END$$

CREATE PROCEDURE Top_Rated_Restaurants()
BEGIN
    SELECT * FROM Restaurant  ORDER BY Rating DESC;
END$$

CREATE PROCEDURE Customer_Details(IN p_Customer_ID INT)
BEGIN
    SELECT * FROM Customer WHERE Customer_ID=p_Customer_ID;
END$$
DELIMITER ;

-- ==================================================
-- 4. STORED FUNCTIONS
-- ==================================================

DELIMITER $$
CREATE FUNCTION Calculate_GST(Amount DECIMAL(10,2)) RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN Amount*0.05;
END$$

CREATE FUNCTION Final_Bill(Amount DECIMAL(10,2)) RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN Amount+(Amount*0.05);
END$$

CREATE FUNCTION Customer_Full_Name(CID INT) RETURNS VARCHAR(120)
READS SQL DATA
BEGIN
    DECLARE FullName VARCHAR(120);
    SELECT CONCAT(First_Name,' ',Last_Name) INTO FullName FROM Customer WHERE Customer_ID=CID;
    RETURN FullName;
END$$

CREATE FUNCTION Customer_Age(CID INT) RETURNS INT
READS SQL DATA
BEGIN
    DECLARE Age INT;
    SELECT TIMESTAMPDIFF(YEAR,DOB,CURDATE()) INTO Age FROM Customer WHERE Customer_ID=CID;
    RETURN Age;
END$$

CREATE FUNCTION Average_Rating(RID INT) RETURNS DECIMAL(3,2)
READS SQL DATA
BEGIN
    DECLARE AvgRating DECIMAL(3,2);
    SELECT AVG(Rating) INTO AvgRating FROM Review WHERE Restaurant_ID=RID;
    RETURN IFNULL(AvgRating,0);
END$$

CREATE FUNCTION Customer_Order_Count(CID INT) RETURNS INT
READS SQL DATA
BEGIN
    DECLARE Total INT;
    SELECT COUNT(*) INTO Total FROM Orders WHERE Customer_ID=CID;
    RETURN Total;
END$$

CREATE FUNCTION Restaurant_Order_Count(RID INT) RETURNS INT
READS SQL DATA
BEGIN
    DECLARE Total INT;
    SELECT COUNT(*) INTO Total FROM Orders WHERE Restaurant_ID=RID;
    RETURN Total;
END$$

CREATE FUNCTION Restaurant_Revenue(RID INT) RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE Revenue DECIMAL(10,2);
    SELECT SUM(Total_Amount) INTO Revenue FROM Orders WHERE Restaurant_ID=RID AND Order_Status='Delivered';
    RETURN IFNULL(Revenue,0);
END$$

CREATE FUNCTION Delivery_Count(DID INT) RETURNS INT
READS SQL DATA
BEGIN
    DECLARE Total INT;
    SELECT COUNT(*) INTO Total FROM Orders WHERE Delivery_ID=DID;
    RETURN Total;
END$$

CREATE FUNCTION Payment_Status(OID INT) RETURNS VARCHAR(20)
READS SQL DATA
BEGIN
    DECLARE StatusName VARCHAR(20);
    SELECT Payment_Status INTO StatusName FROM Payment WHERE Order_ID=OID LIMIT 1;
    RETURN StatusName;
END$$

CREATE FUNCTION Menu_Price(MID INT) RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE ItemPrice DECIMAL(10,2);
    SELECT Price INTO ItemPrice FROM Menu_Item WHERE Item_ID=MID;
    RETURN ItemPrice;
END$$

CREATE FUNCTION Item_Availability(MID INT) RETURNS VARCHAR(20)
READS SQL DATA
BEGIN
    DECLARE Available BOOLEAN;
    SELECT Availability INTO Available FROM Menu_Item WHERE Item_ID=MID;
    IF Available=1 THEN RETURN 'Available'; ELSE RETURN 'Not Available'; END IF;
END$$

CREATE FUNCTION Total_Payment() RETURNS DECIMAL(12,2)
READS SQL DATA
BEGIN
    DECLARE Total DECIMAL(12,2);
    SELECT SUM(Amount) INTO Total FROM Payment WHERE Payment_Status='Paid';
    RETURN IFNULL(Total,0);
END$$

CREATE FUNCTION Customer_City(CID INT) RETURNS VARCHAR(50)
READS SQL DATA
BEGIN
    DECLARE CityName VARCHAR(50);
    SELECT City INTO CityName FROM Customer WHERE Customer_ID=CID;
    RETURN CityName;
END$$

CREATE FUNCTION Restaurant_Name(RID INT) RETURNS VARCHAR(100)
READS SQL DATA
BEGIN
    DECLARE RName VARCHAR(100);
    SELECT Restaurant_Name INTO RName FROM Restaurant WHERE Restaurant_ID=RID;
    RETURN RName;
END$$
DELIMITER ;

-- ==================================================
-- 5. TRIGGERS
-- ==================================================

DELIMITER $$

-- ---------- Validation ----------
CREATE TRIGGER trg_menu_price BEFORE INSERT ON Menu_Item FOR EACH ROW
BEGIN
    IF NEW.Price < 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Price cannot be negative'; END IF;
END$$

CREATE TRIGGER trg_order_amount BEFORE INSERT ON Orders FOR EACH ROW
BEGIN
    IF NEW.Total_Amount < 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Invalid Order Amount'; END IF;
END$$

CREATE TRIGGER trg_quantity BEFORE INSERT ON Order_Item FOR EACH ROW
BEGIN
    IF NEW.Quantity <= 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Quantity must be greater than zero'; END IF;
END$$

CREATE TRIGGER trg_negative_payment BEFORE INSERT ON Payment FOR EACH ROW
BEGIN
    IF NEW.Amount < 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Payment cannot be negative'; END IF;
END$$

-- ---------- Automation ----------
-- Restaurant rating is always the average of its reviews
CREATE TRIGGER trg_update_rating AFTER INSERT ON Review FOR EACH ROW
BEGIN
    UPDATE Restaurant
    SET Rating = (SELECT ROUND(AVG(Rating),1) FROM Review WHERE Restaurant_ID = NEW.Restaurant_ID)
    WHERE Restaurant_ID = NEW.Restaurant_ID;
END$$

-- Order total is always SUM(quantity * price) of its line items
CREATE TRIGGER trg_order_item_total_ins AFTER INSERT ON Order_Item FOR EACH ROW
BEGIN
    UPDATE Orders
    SET Total_Amount = IFNULL((SELECT SUM(Quantity * Price) FROM Order_Item WHERE Order_ID = NEW.Order_ID), 0)
    WHERE Order_ID = NEW.Order_ID;
END$$

CREATE TRIGGER trg_order_item_total_upd AFTER UPDATE ON Order_Item FOR EACH ROW
BEGIN
    UPDATE Orders
    SET Total_Amount = IFNULL((SELECT SUM(Quantity * Price) FROM Order_Item WHERE Order_ID = NEW.Order_ID), 0)
    WHERE Order_ID = NEW.Order_ID;
END$$

CREATE TRIGGER trg_order_item_total_del AFTER DELETE ON Order_Item FOR EACH ROW
BEGIN
    UPDATE Orders
    SET Total_Amount = IFNULL((SELECT SUM(Quantity * Price) FROM Order_Item WHERE Order_ID = OLD.Order_ID), 0)
    WHERE Order_ID = OLD.Order_ID;
END$$

-- Rider becomes Busy when assigned to a new order
CREATE TRIGGER trg_delivery_busy AFTER INSERT ON Orders FOR EACH ROW
BEGIN
    IF NEW.Delivery_ID IS NOT NULL THEN
        UPDATE Delivery_Person SET Status = 'Busy' WHERE Delivery_ID = NEW.Delivery_ID;
    END IF;
END$$

-- Rider becomes Available again only when this was their last active order
CREATE TRIGGER trg_delivery_available AFTER UPDATE ON Orders FOR EACH ROW
BEGIN
    IF OLD.Order_Status <> NEW.Order_Status
       AND NEW.Order_Status IN ('Delivered','Cancelled')
       AND NEW.Delivery_ID IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM Orders
                       WHERE Delivery_ID = NEW.Delivery_ID
                         AND Order_ID <> NEW.Order_ID
                         AND Order_Status IN ('Placed','Preparing','Out For Delivery')) THEN
            UPDATE Delivery_Person SET Status = 'Available' WHERE Delivery_ID = NEW.Delivery_ID;
        END IF;
    END IF;
END$$

DELIMITER ;

-- Removed on purpose (redundant or harmful):
--   trg_payment_status   : forced every payment to 'Paid', so Pending/Failed could never be stored
--   trg_payment_date     : stamped Pending payments with a date (Payment_Date stays NULL until paid)
--   trg_email            : duplicates the UNIQUE constraint on Customer.Email
--   trg_review_rating    : duplicates the CHECK constraint on Review.Rating
--   trg_order_date / trg_register_date / trg_delivery_status : duplicate column DEFAULTs
--   trg_customer_city    : silently defaulted a missing city to 'Patna'
-- ==================================================
-- 6. VIEWS
-- ==================================================

CREATE VIEW Customer_Details_View AS SELECT Customer_ID, CONCAT(First_Name,' ',Last_Name) AS Customer_Name, Email, Phone, City, State FROM Customer;
CREATE VIEW Restaurant_Details_View AS SELECT Restaurant_ID, Restaurant_Name, Owner_Name, Phone, City, Rating FROM Restaurant;
CREATE VIEW Menu_Details_View AS SELECT M.Item_ID, M.Item_Name, M.Category, M.Price, R.Restaurant_Name FROM Menu_Item M JOIN Restaurant R ON M.Restaurant_ID=R.Restaurant_ID;
CREATE VIEW Order_Details_View AS SELECT O.Order_ID, CONCAT(C.First_Name,' ',C.Last_Name) AS Customer_Name, R.Restaurant_Name, O.Order_Date, O.Order_Status, O.Total_Amount FROM Orders O JOIN Customer C ON O.Customer_ID=C.Customer_ID JOIN Restaurant R ON O.Restaurant_ID=R.Restaurant_ID;
CREATE VIEW Payment_Details_View AS SELECT Payment_ID, Order_ID, Payment_Method, Payment_Status, Amount, Payment_Date FROM Payment;
CREATE VIEW Delivery_Details_View AS SELECT Delivery_ID, Name, Phone, Vehicle_Type, Status FROM Delivery_Person;
CREATE VIEW Review_Details_View AS SELECT R.Review_ID, CONCAT(C.First_Name,' ',C.Last_Name) AS Customer, Res.Restaurant_Name, R.Rating, R.Comment FROM Review R JOIN Customer C ON R.Customer_ID=C.Customer_ID JOIN Restaurant Res ON R.Restaurant_ID=Res.Restaurant_ID;
CREATE VIEW Available_Delivery_View AS SELECT * FROM Delivery_Person WHERE Status='Available';
CREATE VIEW Delivered_Orders_View AS SELECT * FROM Orders WHERE Order_Status='Delivered';
CREATE VIEW Top_Restaurant_View AS SELECT Restaurant_Name, Rating FROM Restaurant ORDER BY Rating DESC;

-- ==================================================
-- 7. PERFORMANCE INDEXES (Optimized & Unique Duplicates Removed)
-- ==================================================

-- Primary keys, UNIQUE columns and foreign-key columns are indexed automatically,
-- so only indexes for real filter / search columns are created here.
CREATE INDEX idx_restaurant_name ON Restaurant(Restaurant_Name);
CREATE INDEX idx_menu_item ON Menu_Item(Item_Name);
CREATE INDEX idx_menu_category ON Menu_Item(Category);
CREATE INDEX idx_menu_price ON Menu_Item(Price);
CREATE INDEX idx_order_date ON Orders(Order_Date);
CREATE INDEX idx_order_status ON Orders(Order_Status);
CREATE INDEX idx_payment_status ON Payment(Payment_Status);
CREATE INDEX idx_delivery_status ON Delivery_Person(Status);
CREATE INDEX idx_customer_city ON Customer(City);
CREATE INDEX idx_restaurant_city ON Restaurant(City);

-- Removed as redundant: idx_customer_phone (Phone is UNIQUE),
-- idx_order_customer and idx_order_restaurant (foreign keys already indexed),
-- idx_review_rating (never used as a filter).
-- ==================================================
-- 8. CURSORS
-- ==================================================

DELIMITER $$
CREATE PROCEDURE Cursor_All_Customers()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE c_name VARCHAR(100);
    DECLARE cur CURSOR FOR SELECT CONCAT(First_Name,' ',Last_Name) FROM Customer;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done=TRUE;
    OPEN cur;
    customer_loop: LOOP
        FETCH cur INTO c_name;
        IF done THEN LEAVE customer_loop; END IF;
        SELECT c_name AS Customer_Name;
    END LOOP;
    CLOSE cur;
END$$

CREATE PROCEDURE Cursor_Restaurants()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE r_name VARCHAR(100);
    DECLARE cur CURSOR FOR SELECT Restaurant_Name FROM Restaurant;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done=TRUE;
    OPEN cur;
    restaurant_loop: LOOP
        FETCH cur INTO r_name;
        IF done THEN LEAVE restaurant_loop; END IF;
        SELECT r_name AS Restaurant_Name;
    END LOOP;
    CLOSE cur;
END$$

CREATE PROCEDURE Cursor_Menu_Items()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE item VARCHAR(100);
    DECLARE cur CURSOR FOR SELECT Item_Name FROM Menu_Item;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done=TRUE;
    OPEN cur;
    menu_loop: LOOP
        FETCH cur INTO item;
        IF done THEN LEAVE menu_loop; END IF;
        SELECT item AS Menu_Item;
    END LOOP;
    CLOSE cur;
END$$

CREATE PROCEDURE Cursor_Delivered_Orders()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE oid INT;
    DECLARE cur CURSOR FOR SELECT Order_ID FROM Orders WHERE Order_Status='Delivered';
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done=TRUE;
    OPEN cur;
    order_loop: LOOP
        FETCH cur INTO oid;
        IF done THEN LEAVE order_loop; END IF;
        SELECT oid AS Delivered_Order;
    END LOOP;
    CLOSE cur;
END$$

CREATE PROCEDURE Cursor_Available_Delivery()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE d_name VARCHAR(100);
    DECLARE cur CURSOR FOR SELECT Name FROM Delivery_Person WHERE Status='Available';
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done=TRUE;
    OPEN cur;
    delivery_loop: LOOP
        FETCH cur INTO d_name;
        IF done THEN LEAVE delivery_loop; END IF;
        SELECT d_name AS Delivery_Person;
    END LOOP;
    CLOSE cur;
END$$

CREATE PROCEDURE Cursor_Paid_Payments()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE amt DECIMAL(10,2);
    DECLARE cur CURSOR FOR SELECT Amount FROM Payment WHERE Payment_Status='Paid';
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done=TRUE;
    OPEN cur;
    payment_loop: LOOP
        FETCH cur INTO amt;
        IF done THEN LEAVE payment_loop; END IF;
        SELECT amt AS Paid_Amount;
    END LOOP;
    CLOSE cur;
END$$

CREATE PROCEDURE Cursor_Customer_Emails()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_email VARCHAR(100);
    DECLARE cur CURSOR FOR SELECT Email FROM Customer;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done=TRUE;
    OPEN cur;
    email_loop: LOOP
        FETCH cur INTO v_email;
        IF done THEN LEAVE email_loop; END IF;
        SELECT v_email AS Customer_Email;
    END LOOP;
    CLOSE cur;
END$$

CREATE PROCEDURE Cursor_Reviews()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE comment_text VARCHAR(300);
    DECLARE cur CURSOR FOR SELECT Comment FROM Review;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done=TRUE;
    OPEN cur;
    review_loop: LOOP
        FETCH cur INTO comment_text;
        IF done THEN LEAVE review_loop; END IF;
        SELECT comment_text AS Review;
    END LOOP;
    CLOSE cur;
END$$

CREATE PROCEDURE Cursor_Top_Restaurants()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE rname VARCHAR(100);
    DECLARE cur CURSOR FOR SELECT Restaurant_Name FROM Restaurant WHERE Rating>=4.5;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done=TRUE;
    OPEN cur;
    top_loop: LOOP
        FETCH cur INTO rname;
        IF done THEN LEAVE top_loop; END IF;
        SELECT rname AS Top_Restaurant;
    END LOOP;
    CLOSE cur;
END$$

CREATE PROCEDURE Cursor_Order_Total()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE total DECIMAL(10,2);
    DECLARE cur CURSOR FOR SELECT Total_Amount FROM Orders;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done=TRUE;
    OPEN cur;
    amount_loop: LOOP
        FETCH cur INTO total;
        IF done THEN LEAVE amount_loop; END IF;
        SELECT total AS Order_Total;
    END LOOP;
    CLOSE cur;
END$$
DELIMITER ;

-- ==================================================
-- 9. TRANSACTIONS
-- ==================================================

-- 1. Place an order and pay for it (both steps succeed together)
START TRANSACTION;
INSERT INTO Orders (Customer_ID,Restaurant_ID,Delivery_ID,Delivery_Address,Order_Status,Total_Amount)
VALUES (1,1,9,'Boring Road, Patna','Placed',0);
SET @oid = LAST_INSERT_ID();
INSERT INTO Order_Item (Order_ID,Item_ID,Quantity,Price)
VALUES (@oid,1,2,(SELECT Price FROM Menu_Item WHERE Item_ID = 1));   -- trigger fills Orders.Total_Amount
INSERT INTO Payment (Order_ID,Payment_Method,Payment_Status,Payment_Date,Amount)
VALUES (@oid,'UPI','Paid',NOW(),(SELECT Total_Amount FROM Orders WHERE Order_ID = @oid));
COMMIT;

-- 2. A failed card attempt is rolled back, nothing is saved
START TRANSACTION;
INSERT INTO Payment (Order_ID,Payment_Method,Payment_Status,Payment_Date,Amount)
VALUES (@oid,'Card','Failed',NOW(),(SELECT Total_Amount FROM Orders WHERE Order_ID = @oid));
ROLLBACK;

-- 3. Price change: old order lines keep their original price (Order_Item.Price is a snapshot)
START TRANSACTION;
UPDATE Menu_Item SET Price = 349 WHERE Item_ID = 1;
COMMIT;

-- 4. SAVEPOINT demo: items 5 and 4 go out of stock, the change to item 3 is undone
START TRANSACTION;
UPDATE Menu_Item SET Availability = FALSE WHERE Item_ID = 5;
SAVEPOINT sp_a;
UPDATE Menu_Item SET Availability = FALSE WHERE Item_ID = 4;
SAVEPOINT sp_b;
UPDATE Menu_Item SET Availability = FALSE WHERE Item_ID = 3;
ROLLBACK TO sp_b;
COMMIT;

-- 5. Deleting a review and rolling back leaves the review in place
START TRANSACTION;
DELETE FROM Review WHERE Review_ID = 20;
ROLLBACK;
-- ==================================================
-- 10. VIVA DEMONSTRATION QUERY
-- ==================================================

-- Viva query 1: full order trail for one customer (7-table JOIN)
SELECT
    CONCAT(C.First_Name,' ',C.Last_Name) AS Customer_Name,
    R.Restaurant_Name,
    M.Item_Name,
    OI.Quantity,
    O.Order_Status,
    DP.Name AS Delivery_Person,
    DP.Phone,
    DP.Vehicle_Type,
    DP.Vehicle_Number,
    P.Payment_Status
FROM Customer C
JOIN Orders O ON C.Customer_ID = O.Customer_ID
JOIN Restaurant R ON O.Restaurant_ID = R.Restaurant_ID
JOIN Order_Item OI ON O.Order_ID = OI.Order_ID
JOIN Menu_Item M ON OI.Item_ID = M.Item_ID
JOIN Delivery_Person DP ON O.Delivery_ID = DP.Delivery_ID
JOIN Payment P ON O.Order_ID = P.Order_ID
WHERE C.First_Name = 'Pintu' AND C.Last_Name = 'Kumar';

-- Viva query 2: active orders through a view
SELECT Order_ID, Customer_Name, Restaurant_Name, Order_Status, Total_Amount
FROM Order_Details_View
WHERE Order_Status NOT IN ('Delivered', 'Cancelled')
ORDER BY Total_Amount DESC;

-- Viva query 3: stored functions (GST bill)
SELECT
    Customer_Full_Name(Customer_ID) AS Name,
    Customer_Age(Customer_ID) AS Age,
    Total_Amount AS Base_Amount,
    Final_Bill(Total_Amount) AS Bill_With_GST
FROM Orders
WHERE Order_ID = 1;

-- Viva demo: trigger recalculates the restaurant rating automatically
-- Step 1: Dominos rating (average of its reviews)
SELECT Restaurant_Name, Rating FROM Restaurant WHERE Restaurant_ID = 1;
-- Step 2: add a 1-star review through the stored procedure
CALL Add_Review(6, 1, 1, 'Cold food and late delivery!');
-- Step 3: the trigger has updated the rating
SELECT Restaurant_Name, Rating FROM Restaurant WHERE Restaurant_ID = 1;

-- Viva demo: one call registers a customer, validates, creates the order and prints the report
DELIMITER $$

CREATE PROCEDURE Place_New_Customer_Order(
    -- Customer details (password must already be hashed by the application)
    IN p_First_Name VARCHAR(50), IN p_Last_Name VARCHAR(50), IN p_Email VARCHAR(100),
    IN p_Phone VARCHAR(15), IN p_Password_Hash VARCHAR(255),
    IN p_Gender ENUM('Male','Female','Other'), IN p_DOB DATE,
    IN p_Street VARCHAR(100), IN p_City VARCHAR(50), IN p_State VARCHAR(50), IN p_Pincode VARCHAR(10),
    -- Order details
    IN p_Restaurant_ID INT, IN p_Item_ID INT, IN p_Quantity INT, IN p_Delivery_ID INT
)
BEGIN
    DECLARE v_Customer_ID INT;
    DECLARE v_Order_ID INT;
    DECLARE v_Item_Price DECIMAL(10,2);
    DECLARE v_Item_Available BOOLEAN;
    DECLARE v_Rider_Status VARCHAR(20);

    -- Any error rolls back the whole customer + order + item together
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    -- Validation
    IF p_Quantity IS NULL OR p_Quantity <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Quantity must be greater than zero';
    END IF;

    SELECT Price, Availability INTO v_Item_Price, v_Item_Available
    FROM Menu_Item
    WHERE Item_ID = p_Item_ID AND Restaurant_ID = p_Restaurant_ID;

    IF v_Item_Price IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Item does not belong to this restaurant';
    END IF;
    IF v_Item_Available = FALSE THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Item is currently unavailable';
    END IF;

    SELECT Status INTO v_Rider_Status FROM Delivery_Person WHERE Delivery_ID = p_Delivery_ID;
    IF v_Rider_Status IS NULL OR v_Rider_Status <> 'Available' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Delivery person is not available';
    END IF;

    START TRANSACTION;

    -- 1. Register customer
    INSERT INTO Customer (First_Name, Last_Name, Email, Phone, Password_Hash, Gender, DOB, Street, City, State, Pincode)
    VALUES (p_First_Name, p_Last_Name, p_Email, p_Phone, p_Password_Hash, p_Gender, p_DOB, p_Street, p_City, p_State, p_Pincode);
    SET v_Customer_ID = LAST_INSERT_ID();

    -- 2. Create the order (total is filled in by trigger from the line items)
    INSERT INTO Orders (Customer_ID, Restaurant_ID, Delivery_ID, Delivery_Address, Order_Status, Total_Amount)
    VALUES (v_Customer_ID, p_Restaurant_ID, p_Delivery_ID, CONCAT(p_Street, ', ', p_City), 'Placed', 0);
    SET v_Order_ID = LAST_INSERT_ID();

    -- 3. Add the line item at the current menu price
    INSERT INTO Order_Item (Order_ID, Item_ID, Quantity, Price)
    VALUES (v_Order_ID, p_Item_ID, p_Quantity, v_Item_Price);

    COMMIT;

    -- 4. Report
    SELECT
        O.Order_ID,
        CONCAT(C.First_Name, ' ', C.Last_Name) AS Customer_Name,
        O.Delivery_Address,
        R.Restaurant_Name,
        M.Item_Name,
        OI.Quantity,
        O.Total_Amount AS Base_Price,
        Final_Bill(O.Total_Amount) AS Total_With_GST,
        O.Order_Status,
        DP.Name AS Delivery_Boy,
        DP.Phone AS Delivery_Boy_Phone,
        DP.Status AS Driver_Status
    FROM Orders O
    JOIN Customer C ON O.Customer_ID = C.Customer_ID
    JOIN Restaurant R ON O.Restaurant_ID = R.Restaurant_ID
    JOIN Order_Item OI ON O.Order_ID = OI.Order_ID
    JOIN Menu_Item M ON OI.Item_ID = M.Item_ID
    JOIN Delivery_Person DP ON O.Delivery_ID = DP.Delivery_ID
    WHERE O.Order_ID = v_Order_ID;
END$$

DELIMITER ;

CALL Place_New_Customer_Order(
    'Vikram', 'Singh', 'vikram.singh@gmail.com', '9988776655', SHA2('vikramPass',256),
    'Male', '2000-01-01',
    'Boring Road', 'Patna', 'Bihar', '800001',      -- address
    6,   -- Restaurant 6: Biryani House (Patna)
    27,  -- Item 27: Mutton Biryani
    3,   -- Quantity
    5    -- Delivery person 5 (Ankit Kumar, available)
);
