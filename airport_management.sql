CREATE DATABASE airport_management;

USE airport_management;



--Passenger Table
CREATE TABLE Passenger (
    Passenger_ID INT PRIMARY KEY,
    First_Name VARCHAR(50),
    Last_Name VARCHAR(50),
    Date_of_Birth DATE,
    Passport_Number VARCHAR(20),
    Seat_Number VARCHAR(10),
    Booking_ID INT
);

--Airline
CREATE TABLE Airline (
    Airline_ID INT PRIMARY KEY,
    Status VARCHAR(20),
    Seat_Capacity INT,
    Arrival_Date DATE
);

--Flight
CREATE TABLE Flight (
    Flight_ID INT PRIMARY KEY,
    Flight_Number VARCHAR(20),
    Destination VARCHAR(50),
    Departure_Date DATE,
    Arrival_Date DATE,
    Seat_Capacity INT,
    Airline_ID INT,
    FOREIGN KEY (Airline_ID) REFERENCES Airline(Airline_ID)
);
--Booking
CREATE TABLE Booking (
    Booking_ID INT PRIMARY KEY,
    Passenger_ID INT,
    Flight_ID INT,
    Booking_Date DATE,
    Status VARCHAR(20),
    Total_Amount DECIMAL(10,2),
    FOREIGN KEY (Passenger_ID) REFERENCES Passenger(Passenger_ID),
    FOREIGN KEY (Flight_ID) REFERENCES Flight(Flight_ID)
);

--Payment
CREATE TABLE Payment (
    Payment_ID INT PRIMARY KEY,
    Booking_ID INT,
    Payment_Date DATE,
    Payment_Amount DECIMAL(10,2),
    FOREIGN KEY (Booking_ID) REFERENCES Booking(Booking_ID)
);

--Values:

--Passenger

INSERT INTO Passenger VALUES (1, 'Ravi', 'Kumar', '10-MAR-1995', 'P12345', '12A', NULL);
INSERT INTO Passenger VALUES (2, 'Neha', 'Reddy', '14-MAY-1998', 'P23456', '14B', NULL);
INSERT INTO Passenger VALUES (3, 'Amit', 'Sharma', '02-NOV-1990', 'P34567', '16C', NULL);
INSERT INTO Passenger VALUES (4, 'Sita', 'Patel', '22-AUG-1999', 'P45678', '17D', NULL);
INSERT INTO Passenger VALUES (5, 'Arjun', 'Mehta', '19-JAN-2000', 'P56789', '19A', NULL);
INSERT INTO Passenger VALUES (6, 'Priya', 'Das', '09-JUL-1997', 'P67890', '20B', NULL);
INSERT INTO Passenger VALUES (7, 'Rahul', 'Nair', '23-JUN-1994', 'P78901', '21C', NULL);
INSERT INTO Passenger VALUES (8, 'Anjali', 'Verma', '12-FEB-1996', 'P89012', '22D', NULL);
INSERT INTO Passenger VALUES (9, 'Karan', 'Singh', '15-SEP-1993', 'P90123', '23A', NULL);
INSERT INTO Passenger VALUES (10, 'Meena', 'Iyer', '08-DEC-1992', 'P01234', '24B', NULL);
INSERT INTO Passenger VALUES (11, 'Deepak', 'Joshi', '17-JUL-1998', 'P13579', '25C', NULL);
INSERT INTO Passenger VALUES (12, 'Sneha', 'Rao', '27-NOV-1995', 'P24680', '26D', NULL);
INSERT INTO Passenger VALUES (13, 'Vikram', 'Chauhan', '14-OCT-1997', 'P35791', '27A', NULL);
INSERT INTO Passenger VALUES (14, 'Lakshmi', 'Menon', '21-APR-2001', 'P46802', '28B', NULL);
INSERT INTO Passenger VALUES (15, 'Rohit', 'Patnaik', '25-MAR-1999', 'P57913', '29C', NULL);

--Airlines

INSERT INTO Airline VALUES (1, 'Active', 180, '12-MAR-2024');
INSERT INTO Airline VALUES (2, 'Active', 200, '25-MAR-2024');
INSERT INTO Airline VALUES (3, 'Active', 150, '08-APR-2024');
INSERT INTO Airline VALUES (4, 'Active', 220, '19-APR-2024');
INSERT INTO Airline VALUES (5, 'Inactive', 160, '30-APR-2024');

--Flight

INSERT INTO Flight VALUES (101, 'AI202', 'Delhi', '01-NOV-2025', '01-NOV-2025', 180, 1);
INSERT INTO Flight VALUES (102, 'AI305', 'Mumbai', '02-NOV-2025', '02-NOV-2025', 200, 2);
INSERT INTO Flight VALUES (103, 'AI410', 'Bangalore', '03-NOV-2025', '03-NOV-2025', 150, 1);
INSERT INTO Flight VALUES (104, 'AI512', 'Hyderabad', '04-NOV-2025', '04-NOV-2025', 220, 3);
INSERT INTO Flight VALUES (105, 'AI620', 'Chennai', '05-NOV-2025', '05-NOV-2025', 170, 2);

--Booking

INSERT INTO Booking VALUES (1001, 1, 101, '20-OCT-2025', 'Confirmed', 7500.00);
INSERT INTO Booking VALUES (1002, 2, 101, '20-OCT-2025', 'Confirmed', 7500.00);
INSERT INTO Booking VALUES (1003, 3, 102, '21-OCT-2025', 'Pending', 8200.00);
INSERT INTO Booking VALUES (1004, 4, 102, '21-OCT-2025', 'Confirmed', 8200.00);
INSERT INTO Booking VALUES (1005, 5, 103, '22-OCT-2025', 'Cancelled', 6900.00);
INSERT INTO Booking VALUES (1006, 6, 103, '22-OCT-2025', 'Confirmed', 6900.00);
INSERT INTO Booking VALUES (1007, 7, 104, '23-OCT-2025', 'Confirmed', 9100.00);
INSERT INTO Booking VALUES (1008, 8, 104, '23-OCT-2025', 'Confirmed', 9100.00);
INSERT INTO Booking VALUES (1009, 9, 105, '24-OCT-2025', 'Pending', 7800.00);
INSERT INTO Booking VALUES (1010, 10, 105, '24-OCT-2025', 'Confirmed', 7800.00);
INSERT INTO Booking VALUES (1011, 11, 102, '25-OCT-2025', 'Confirmed', 8000.00);
INSERT INTO Booking VALUES (1012, 12, 103, '25-OCT-2025', 'Confirmed', 7200.00);
INSERT INTO Booking VALUES (1013, 13, 104, '26-OCT-2025', 'Confirmed', 8900.00);
INSERT INTO Booking VALUES (1014, 14, 105, '26-OCT-2025', 'Pending', 7600.00);
INSERT INTO Booking VALUES (1015, 15, 101, '26-OCT-2025', 'Confirmed', 7400.00);

--Payment

INSERT INTO Payment VALUES (1, 1001, '21-OCT-2025', 7500.00);
INSERT INTO Payment VALUES (2, 1002, '21-OCT-2025', 7500.00);
INSERT INTO Payment VALUES (3, 1003, '22-OCT-2025', 8200.00);
INSERT INTO Payment VALUES (4, 1004, '22-OCT-2025', 8200.00);
INSERT INTO Payment VALUES (5, 1005, '23-OCT-2025', 6900.00);
INSERT INTO Payment VALUES (6, 1006, '23-OCT-2025', 6900.00);
INSERT INTO Payment VALUES (7, 1007, '24-OCT-2025', 9100.00);
INSERT INTO Payment VALUES (8, 1008, '24-OCT-2025', 9100.00);
INSERT INTO Payment VALUES (9, 1009, '25-OCT-2025', 7800.00);
INSERT INTO Payment VALUES (10, 1010, '25-OCT-2025', 7800.00);
INSERT INTO Payment VALUES (11, 1011, '26-OCT-2025', 8000.00);
INSERT INTO Payment VALUES (12, 1012, '26-OCT-2025', 7200.00);
INSERT INTO Payment VALUES (13, 1013, '26-OCT-2025', 8900.00);
INSERT INTO Payment VALUES (14, 1014, '26-OCT-2025', 7600.00);
INSERT INTO Payment VALUES (15, 1015, '26-OCT-2025', 7400.00);






Queries:
--1. List all confirmed bookings
	SELECT * FROM Booking WHERE Status = 'Confirmed';

--2. Show passenger names with their total booking amount
	SELECT p.First_Name, p.Last_Name, b.Total_Amount
	FROM Passenger p
	JOIN Booking b ON p.Passenger_ID = b.Passenger_ID;
--3. Display booking details along with payment date and amount
	SELECT b.Booking_ID, b.Status, b.Total_Amount, py.Payment_Date, py.Payment_Amount
	FROM Booking b
	JOIN Payment py ON b.Booking_ID = py.Booking_ID;
--4. Show all flights with their airline names
	SELECT f.Flight_ID, f.Flight_Number, f.Destination, a.Airline_ID, a.Status
	FROM Flight f
	JOIN Airline a ON f.Airline_ID = a.Airline_ID;
--5. Count how many passengers are booked per flight
	SELECT Flight_ID, COUNT(*) AS Total_Passengers
	FROM Booking
	GROUP BY Flight_ID;
--6. Show flights departing after 22-OCT-2025
	SELECT Flight_Number, Destination, Departure_Date
	FROM Flight
	WHERE Departure_Date > '22-OCT-2025';
--7. Find passengers who have made payments above ₹8000
	SELECT p.First_Name, p.Last_Name, py.Payment_Amount
	FROM Passenger p
	JOIN Booking b ON p.Passenger_ID = b.Passenger_ID
	JOIN Payment py ON b.Booking_ID = py.Booking_ID
	WHERE py.Payment_Amount > 8000;
--8. Display total revenue collected per flight
	SELECT f.Flight_Number, SUM(py.Payment_Amount) AS Total_Revenue
	FROM Flight f
	JOIN Booking b ON f.Flight_ID = b.Flight_ID
	JOIN Payment py ON b.Booking_ID = py.Booking_ID
	GROUP BY f.Flight_Number;

--9.Show the passenger(s) with the highest total booking amount
	SELECT p.First_Name, p.Last_Name, b.Total_Amount
	FROM Passenger p
	JOIN Booking b ON p.Passenger_ID = b.Passenger_ID
	WHERE b.Total_Amount = (SELECT MAX(Total_Amount) FROM Booking);
--10.List all passengers who booked flights to “Bangalore”
	SELECT p.First_Name, p.Last_Name, f.Destination
	FROM Passenger p
	JOIN Booking b ON p.Passenger_ID = b.Passenger_ID
	JOIN Flight f ON b.Flight_ID = f.Flight_ID
	WHERE f.Destination = 'Bangalore';
--11. Show passengers who have multiple bookings
	SELECT p.First_Name, p.Last_Name, COUNT(b.Booking_ID) AS Num_Bookings
	FROM Passenger p
	JOIN Booking b ON p.Passenger_ID = b.Passenger_ID
	GROUP BY p.First_Name, p.Last_Name
	HAVING COUNT(b.Booking_ID) > 1;
--12. Top 3 highest-paying passengers
	SELECT p.First_Name, p.Last_Name, py.Payment_Amount
	FROM Passenger p
	JOIN Booking b ON p.Passenger_ID = b.Passenger_ID
	JOIN Payment py ON b.Booking_ID = py.Booking_ID
	ORDER BY py.Payment_Amount DESC
	FETCH FIRST 3 ROWS ONLY;
--13.Passenger details with flight and airline names
	SELECT p.First_Name, p.Last_Name, f.Flight_Number, f.Destination, a.Airline_ID
	FROM Passenger p
	JOIN Booking b ON p.Passenger_ID = b.Passenger_ID
	JOIN Flight f ON b.Flight_ID = f.Flight_ID
	JOIN Airline a ON f.Airline_ID = a.Airline_ID;
--14.Find flights where average payment per passenger > ₹7500
	SELECT f.Flight_Number, ROUND(AVG(py.Payment_Amount), 2) AS Avg_Payment
	FROM Flight f
	JOIN Booking b ON f.Flight_ID = b.Flight_ID
	JOIN Payment py ON b.Booking_ID = py.Booking_ID
	GROUP BY f.Flight_Number
	HAVING AVG(py.Payment_Amount) > 7500;
--15.Find how many bookings were made per day
	SELECT Booking_Date, COUNT(*) AS Total_Bookings
	FROM Booking
	GROUP BY Booking_Date
	ORDER BY Booking_Date;












