<<<<<<< HEAD
-- WARNING: running this setup resets the demonstration database.
=======
>>>>>>> a12a955fbb05ade8dda977c475a0ec7043b66501
DROP DATABASE IF EXISTS LittleLemonDB;
CREATE DATABASE LittleLemonDB;
USE LittleLemonDB;

CREATE TABLE Customers (
  CustomerID INT AUTO_INCREMENT PRIMARY KEY,
  FullName VARCHAR(100) NOT NULL,
  ContactNumber VARCHAR(20) NOT NULL,
  Email VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE Staff (
  StaffID INT AUTO_INCREMENT PRIMARY KEY,
  FullName VARCHAR(100) NOT NULL,
  Role VARCHAR(50) NOT NULL,
  Salary DECIMAL(10,2) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Menus (
  MenuID INT AUTO_INCREMENT PRIMARY KEY,
  CuisineName VARCHAR(50) NOT NULL,
  CourseName VARCHAR(100) NOT NULL,
  StarterName VARCHAR(100),
  DessertName VARCHAR(100),
  Drink VARCHAR(100),
  Sides VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE Bookings (
  BookingID INT AUTO_INCREMENT PRIMARY KEY,
  BookingDate DATE NOT NULL,
<<<<<<< HEAD
  TableNumber INT NOT NULL CHECK (TableNumber > 0),
=======
  TableNumber INT NOT NULL,
>>>>>>> a12a955fbb05ade8dda977c475a0ec7043b66501
  CustomerID INT NOT NULL,
  StaffID INT,
  UNIQUE KEY uq_date_table (BookingDate, TableNumber),
  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
  FOREIGN KEY (StaffID) REFERENCES Staff(StaffID)
) ENGINE=InnoDB;

CREATE TABLE Orders (
  OrderID INT AUTO_INCREMENT PRIMARY KEY,
  OrderDate DATE NOT NULL,
  CustomerID INT NOT NULL,
  BookingID INT,
  MenuID INT NOT NULL,
  Quantity INT NOT NULL CHECK (Quantity > 0),
  TotalCost DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
  FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID) ON DELETE SET NULL,
  FOREIGN KEY (MenuID) REFERENCES Menus(MenuID)
) ENGINE=InnoDB;

CREATE TABLE OrderDeliveryStatus (
  DeliveryID INT AUTO_INCREMENT PRIMARY KEY,
  OrderID INT NOT NULL UNIQUE,
  DeliveryDate DATE,
  Status VARCHAR(30) NOT NULL,
  FOREIGN KEY (OrderID) REFERENCES Orders(OrderID) ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO Customers (FullName, ContactNumber, Email) VALUES
 ('Anna Iversen','+100000001','anna@example.com'),
 ('Joakim Iversen','+100000002','joakim@example.com'),
 ('Vanessa McCarthy','+100000003','vanessa@example.com');
INSERT INTO Staff (FullName, Role, Salary) VALUES
 ('Mario Gollini','Manager',70000), ('Adrian Gollini','Waiter',40000);
INSERT INTO Menus (CuisineName, CourseName, StarterName, DessertName, Drink, Sides) VALUES
 ('Greek','Greek salad','Olives','Greek yoghurt','Athens White wine','Tapas'),
 ('Italian','Pizza','Minestrone','Cheesecake','Italian Coffee','Potato Salad'),
 ('Turkish','Kabasa','Falafel','Turkish yoghurt','Ankara White Wine','Meatballs');
INSERT INTO Bookings (BookingDate, TableNumber, CustomerID, StaffID) VALUES
 ('2022-10-10',5,1,2), ('2022-11-12',3,3,2), ('2022-10-11',2,2,2), ('2022-10-13',2,1,2);
INSERT INTO Orders (OrderDate, CustomerID, BookingID, MenuID, Quantity, TotalCost) VALUES
 ('2022-10-10',1,1,1,2,375.00), ('2022-11-12',3,2,2,5,750.00), ('2022-10-11',2,3,3,3,480.00);
INSERT INTO OrderDeliveryStatus (OrderID, DeliveryDate, Status) VALUES
 (1,'2022-10-10','Delivered'), (2,'2022-11-12','Delivered'), (3,NULL,'Pending');

<<<<<<< HEAD
CREATE TABLE BookingAudit (
  AuditID BIGINT AUTO_INCREMENT PRIMARY KEY,
  BookingID INT NOT NULL,
  ActionType VARCHAR(10) NOT NULL,
  OldDate DATE, NewDate DATE,
  ChangedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

DELIMITER //
CREATE TRIGGER booking_insert AFTER INSERT ON Bookings FOR EACH ROW
BEGIN
  INSERT INTO BookingAudit(BookingID,ActionType,NewDate) VALUES(NEW.BookingID,'INSERT',NEW.BookingDate);
END //
CREATE TRIGGER booking_update AFTER UPDATE ON Bookings FOR EACH ROW
BEGIN
  INSERT INTO BookingAudit(BookingID,ActionType,OldDate,NewDate) VALUES(NEW.BookingID,'UPDATE',OLD.BookingDate,NEW.BookingDate);
END //
CREATE TRIGGER booking_delete AFTER DELETE ON Bookings FOR EACH ROW
BEGIN
  INSERT INTO BookingAudit(BookingID,ActionType,OldDate) VALUES(OLD.BookingID,'DELETE',OLD.BookingDate);
END //

=======
DELIMITER //
>>>>>>> a12a955fbb05ade8dda977c475a0ec7043b66501

CREATE PROCEDURE GetMaxQuantity()
BEGIN
  SELECT MAX(Quantity) AS `Max Quantity in Order` FROM Orders;
END //

CREATE PROCEDURE ManageBooking(IN p_date DATE, IN p_table INT)
BEGIN
  IF EXISTS (SELECT 1 FROM Bookings WHERE BookingDate = p_date AND TableNumber = p_table) THEN
    SELECT CONCAT('Table ', p_table, ' is already booked') AS `Booking status`;
  ELSE
    SELECT CONCAT('Table ', p_table, ' is available') AS `Booking status`;
  END IF;
END //

CREATE PROCEDURE AddBooking(IN p_id INT, IN p_customer INT, IN p_date DATE, IN p_table INT)
BEGIN
<<<<<<< HEAD
  DECLARE EXIT HANDLER FOR 1062
    SELECT 'Booking ID or table already booked' AS Confirmation;
  IF p_id IS NULL OR p_id <= 0 OR p_date IS NULL OR p_table IS NULL OR p_table <= 0 THEN
    SELECT 'Invalid booking details' AS Confirmation;
  ELSEIF NOT EXISTS (SELECT 1 FROM Customers WHERE CustomerID = p_customer) THEN
    SELECT 'Customer not found' AS Confirmation;
  ELSEIF EXISTS (SELECT 1 FROM Bookings WHERE BookingID = p_id) THEN
=======
  IF EXISTS (SELECT 1 FROM Bookings WHERE BookingID = p_id) THEN
>>>>>>> a12a955fbb05ade8dda977c475a0ec7043b66501
    SELECT CONCAT('Booking ', p_id, ' already exists') AS Confirmation;
  ELSEIF EXISTS (SELECT 1 FROM Bookings WHERE BookingDate = p_date AND TableNumber = p_table) THEN
    SELECT CONCAT('Table ', p_table, ' is already booked - booking not added') AS Confirmation;
  ELSE
    INSERT INTO Bookings (BookingID, CustomerID, BookingDate, TableNumber)
    VALUES (p_id, p_customer, p_date, p_table);
    SELECT 'New booking added' AS Confirmation;
  END IF;
END //

CREATE PROCEDURE UpdateBooking(IN p_id INT, IN p_date DATE)
BEGIN
<<<<<<< HEAD
  DECLARE EXIT HANDLER FOR 1062
    SELECT 'Table is already booked on that date' AS Confirmation;
  IF p_date IS NULL THEN
    SELECT 'Invalid booking date' AS Confirmation;
  ELSEIF NOT EXISTS (SELECT 1 FROM Bookings WHERE BookingID = p_id) THEN
=======
  IF NOT EXISTS (SELECT 1 FROM Bookings WHERE BookingID = p_id) THEN
>>>>>>> a12a955fbb05ade8dda977c475a0ec7043b66501
    SELECT CONCAT('Booking ', p_id, ' not found') AS Confirmation;
  ELSEIF EXISTS (SELECT 1 FROM Bookings b JOIN Bookings cur ON cur.BookingID = p_id
                 WHERE b.BookingDate = p_date AND b.TableNumber = cur.TableNumber
                   AND b.BookingID <> p_id) THEN
    SELECT 'Table is already booked on that date' AS Confirmation;
  ELSE
    UPDATE Bookings SET BookingDate = p_date WHERE BookingID = p_id;
    SELECT CONCAT('Booking ', p_id, ' updated') AS Confirmation;
  END IF;
END //

CREATE PROCEDURE CancelBooking(IN p_id INT)
BEGIN
  DELETE FROM Bookings WHERE BookingID = p_id;
  IF ROW_COUNT() = 0 THEN
    SELECT CONCAT('Booking ', p_id, ' not found') AS Confirmation;
  ELSE
    SELECT CONCAT('Booking ', p_id, ' cancelled') AS Confirmation;
  END IF;
END //

<<<<<<< HEAD
-- Atomic booking operation: the unique index prevents concurrent double booking.
CREATE PROCEDURE AddValidBooking(IN p_date DATE, IN p_table INT, IN p_customer INT)
main: BEGIN
  DECLARE EXIT HANDLER FOR 1062
  BEGIN
    ROLLBACK;
    SELECT CONCAT('Table ',p_table,' is already booked - booking cancelled') AS `Booking status`;
  END;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;
  IF p_date IS NULL OR p_table IS NULL OR p_table <= 0 OR NOT EXISTS (SELECT 1 FROM Customers WHERE CustomerID=p_customer) THEN
    SELECT 'Invalid booking details' AS `Booking status`;
    LEAVE main;
  END IF;
  START TRANSACTION;
  INSERT INTO Bookings(BookingDate,TableNumber,CustomerID) VALUES(p_date,p_table,p_customer);
  COMMIT;
  SELECT CONCAT('Table ',p_table,' booked successfully') AS `Booking status`;
END //
=======
>>>>>>> a12a955fbb05ade8dda977c475a0ec7043b66501
DELIMITER ;
