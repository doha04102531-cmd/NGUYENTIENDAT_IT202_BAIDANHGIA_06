
CREATE TABLE Properties (
    property_id VARCHAR(5) PRIMARY KEY,
    property_name VARCHAR(100) UNIQUE NOT NULL,
    location VARCHAR(100) NOT NULL,
    price_per_night DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) DEFAULT 'Available' NOT NULL
);

CREATE TABLE Guests (
    guest_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) NOT NULL,
    guest_type VARCHAR(50) NOT NULL
);


CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    property_id VARCHAR(5) NOT NULL,
    guest_id VARCHAR(5) NOT NULL,
    check_in_date DATE NOT NULL,
    check_out_date DATE NOT NULL,
    total_price DECIMAL(10,2),
	FOREIGN KEY (property_id) REFERENCES Properties(property_id),
	FOREIGN KEY (guest_id) REFERENCES Guests(guest_id)
);


CREATE TABLE Services (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT NOT NULL,
    service_name VARCHAR(100) NOT NULL,
    service_fee DECIMAL(10,2) NOT NULL,
    service_date DATE NOT NULL,
    CONSTRAINT fk_service_booking FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id)
);

INSERT INTO Properties (property_id, property_name, location, price_per_night, status) 
VALUES
		('P01', 'Sunrise Villa', 'Đà Lạt', 2000000.00, 'Available'),
		('P02', 'Ocean View Apartment', 'Đà Nẵng', 1500000.00, 'Booked'),
		('P03', 'Green Garden Homestay', 'Hà Nội', 800000.00, 'Available'),
		('P04', 'Mountain Retreat', 'Sa Pa', 1200000.00, 'Booked'),
		('P05', 'City Central Studio', 'TP HCM', 1000000.00, 'Maintenance');


INSERT INTO Guests (guest_id, full_name, email, phone, guest_type) 
VALUES
		('G01', 'Nguyễn Văn Nam', 'nam.nv@gmail.com', '0912345678', 'VIP'),
		('G02', 'Trần Thị Lan', 'lan.tt@gmail.com', '0987654321', 'Regular'),
		('G03', 'Lê Minh Quang', 'quang.lm@gmail.com', '0978123456', 'Member'),
		('G04', 'Phạm Bảo Châu', 'chau.pb@gmail.com', '0909876543', 'Regular'),
		('G05', 'Hoàng Anh Đức', 'duc.ha@gmail.com', '0911222333', 'VIP');

INSERT INTO Bookings (property_id, guest_id, check_in_date, check_out_date, total_price) 
VALUES
		('P01', 'G01', '2025-11-01', '2025-11-05', 8000000.00),
		('P02', 'G02', '2025-11-10', '2025-11-12', 3000000.00),
		('P03', 'G03', '2025-11-15', '2025-11-16', 800000.00),
		('P04', 'G01', '2025-11-20', '2025-11-25', 6000000.00),
		('P01', 'G04', '2025-12-01', '2025-12-05', 8000000.00),
		('P02', 'G05', '2025-12-10', '2025-12-15', 7500000.00);


INSERT INTO Services (booking_id, service_name, service_fee, service_date) 
VALUES
		(1, 'Ăn sáng', 200000.00, '2025-11-02'),
		(1, 'Giặt là', 100000.00, '2025-11-03'),
		(2, 'Thuê xe máy', 150000.00, '2025-11-11'),
		(4, 'Ăn sáng', 200000.00, '2025-11-21');

UPDATE Properties SET price_per_night = price_per_night * 1.1 WHERE property_id = 'P01';

UPDATE Guests SET guest_type = 'Member' WHERE guest_id = 'G02';

DELETE FROM Services WHERE service_fee < 150000;

ALTER TABLE Properties ADD CONSTRAINT chk_price CHECK (price_per_night > 0);

ALTER TABLE Properties ADD COLUMN rating INT CHECK (rating BETWEEN 1 AND 5);


SELECT * FROM Properties 
WHERE price_per_night BETWEEN 1000000 AND 2000000;


SELECT full_name, email FROM Guests 
WHERE full_name LIKE '%n%';


SELECT property_id, property_name, location 
FROM Properties 
ORDER BY price_per_night ASC;


SELECT * FROM Bookings 
ORDER BY total_price DESC 
LIMIT 3;


SELECT property_name, location 
FROM Properties 
LIMIT 3 OFFSET 1;


UPDATE Bookings 
SET total_price = total_price * 0.95 
WHERE check_in_date < '2025-11-15';


UPDATE Properties SET location = UPPER(location);

DELETE FROM Guests 
WHERE guest_id NOT IN (SELECT DISTINCT guest_id FROM Bookings);