
CREATE DATABASE FlightManagementSystem;
USE FlightManagementSystem;
--- Câu 1 ---
CREATE TABLE Passengers(
    passenger_id VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE Airlines(
    airline_id VARCHAR(5) PRIMARY KEY NOT NULL,
    airline_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Flights(
    flight_id VARCHAR(5) PRIMARY KEY NOT NULL,
    route_name VARCHAR(100) NOT NULL UNIQUE, 
    airline_id VARCHAR(5) NOT NULL,
    ticket_price DECIMAL(10, 2) NOT NULL,
    available_seats INT NOT NULL,
    FOREIGN KEY (airline_id) REFERENCES Airlines (airline_id)
);

CREATE TABLE Bookings(
    booking_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    passenger_id VARCHAR(5) NOT NULL,
    flight_id VARCHAR(5) NOT NULL,
    status VARCHAR(20) NOT NULL,
    booking_date DATE NOT NULL,
    CONSTRAINT chk_status CHECK (status IN ('Booked', 'Boarded', 'Cancelled')),
    FOREIGN KEY (passenger_id) REFERENCES Passengers (passenger_id),
    FOREIGN KEY (flight_id) REFERENCES Flights (flight_id)
);
--- Câu 2 ---
INSERT INTO Passengers(passenger_id, full_name, email, phone)
VALUES 
    ('P01','Trần Văn Bình','binh.tv@gmail.com','0981111111'),
    ('P02','Lê Thị Hoa','hoa.lt@gmail.com','0982222222'),
    ('P03','Nguyễn Trọng Tuấn','tuan.nt@gmail.com','0983333333'),
    ('P04','Hoàng Minh Châu','chau.hm@gmail.com','0984444444'),
    ('P05','Đinh Kiều Oanh','oanh.dk@gmail.com','0985555555');

INSERT INTO Airlines(airline_id, airline_name)
VALUES 
    ('A01','Vietnam Airlines'),
    ('A02','VietJet Air'),
    ('A03','Bamboo Airways'),
    ('A04','Pacific Airlines');

INSERT INTO Flights(flight_id, route_name, airline_id, ticket_price, available_seats)
VALUES 
    ('F01','HN-HCM','A01',2500000.00,50),
    ('F02','HN-DN','A01',1500000.00,30),
    ('F03','HCM-DN','A02',1200000.00,40),
    ('F04','HN-PQ','A03',3000000.00,20),
    ('F05','HCM-DL','A04',1000000.00,15); 
SELECT flight_id, route_name, airline_id, ticket_price, available_seats
FROM Flights;

INSERT INTO Bookings(passenger_id, flight_id, status, booking_date)
VALUES
    ('P01','F01','Booked','2025-10-01'),
    ('P02','F03','Boarded','2025-10-02'),
    ('P01','F02','Boarded','2025-10-03'),
    ('P04','F05','Cancelled','2025-10-04'),
    ('P05','F01','Booked','2025-10-05');
--- Câu 3 ---
UPDATE Flights 
SET available_seats = available_seats + 10, 
    ticket_price = ticket_price * 1.05
WHERE route_name = 'HN-PQ';

--- Câu 4 ---
UPDATE Passengers 
SET phone = '0999999999' 
WHERE passenger_id = 'P03';
--- Câu 5 ---
DELETE FROM Bookings 
WHERE status = 'Cancelled' AND booking_date < '2025-10-03';
--- Câu 6 ---
SELECT flight_id, route_name, ticket_price 
FROM Flights 
WHERE ticket_price BETWEEN 1200000 AND 2500000 AND available_seats > 0;
--- Câu 7 ---
SELECT full_name, email 
FROM Passengers 
WHERE full_name LIKE 'Trần%';
--- Câu 8 ---
SELECT booking_id, passenger_id, booking_date 
FROM Bookings 
ORDER BY booking_date DESC;
--- Câu 9 ---
--- Câu 10 ---
SELECT  route_name, available_seats
FROM Flights
LIMIT 2
OFFSET 2;