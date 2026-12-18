-- STEP 1: create the database
DROP DATABASE IF EXISTS hotel_easy;
CREATE DATABASE hotel_easy;
USE hotel_easy;

-- Types of rooms (Single, Double...)
CREATE TABLE room_types (
  room_type_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(40) NOT NULL UNIQUE,
  capacity INT NOT NULL,
  price_per_night DECIMAL(8,2) NOT NULL
);

-- Each room belongs to one room type
CREATE TABLE rooms (
  room_id INT AUTO_INCREMENT PRIMARY KEY,
  room_number VARCHAR(6) NOT NULL UNIQUE,
  floor INT NOT NULL,
  room_type_id INT NOT NULL,
  status VARCHAR(12) NOT NULL DEFAULT 'available',
  FOREIGN KEY (room_type_id) REFERENCES room_types(room_type_id)
);

CREATE TABLE guests (
  guest_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  phone VARCHAR(25)
);

CREATE TABLE staff (
  staff_id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  role VARCHAR(20) NOT NULL
);

-- One booking = one guest + one room + dates
CREATE TABLE reservations (
  reservation_id INT AUTO_INCREMENT PRIMARY KEY,
  guest_id INT NOT NULL,
  room_id INT NOT NULL,
  staff_id INT,
  check_in DATE NOT NULL,
  check_out DATE NOT NULL,
  num_guests INT NOT NULL,
  nightly_rate DECIMAL(8,2) NOT NULL,
  status VARCHAR(12) NOT NULL DEFAULT 'confirmed',
  CHECK (check_out > check_in),
  CHECK (status IN ('confirmed','checked_in','checked_out','cancelled')),
  FOREIGN KEY (guest_id) REFERENCES guests(guest_id),
  FOREIGN KEY (room_id) REFERENCES rooms(room_id),
  FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
);

CREATE TABLE services (
  service_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) NOT NULL UNIQUE,
  price DECIMAL(8,2) NOT NULL
);

-- Links bookings and services (many-to-many)
CREATE TABLE reservation_services (
  reservation_id INT NOT NULL,
  service_id INT NOT NULL,
  used_on DATE NOT NULL,
  quantity INT NOT NULL,
  unit_price DECIMAL(8,2) NOT NULL,
  PRIMARY KEY (reservation_id, service_id, used_on),
  FOREIGN KEY (reservation_id) REFERENCES reservations(reservation_id),
  FOREIGN KEY (service_id) REFERENCES services(service_id)
);

CREATE TABLE payments (
  payment_id INT AUTO_INCREMENT PRIMARY KEY,
  reservation_id INT NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  method VARCHAR(10) NOT NULL,
  paid_at DATETIME NOT NULL,
  FOREIGN KEY (reservation_id) REFERENCES reservations(reservation_id)
);

-- STEP 2: sample data
INSERT INTO room_types (name, capacity, price_per_night) VALUES
 ('Single',1,70),('Double',2,110),('Family',4,160),('Suite',3,240);
INSERT INTO rooms (room_number, floor, room_type_id, status) VALUES
 ('101',1,1,'available'),('102',1,1,'available'),('201',2,2,'available'),
 ('202',2,2,'available'),('301',3,3,'available'),('302',3,3,'maintenance'),
 ('401',4,4,'available');
INSERT INTO guests (first_name,last_name,email,phone) VALUES
 ('Anna','Becker','anna.becker@example.com','+49 151 0000001'),
 ('Liam','Murphy','liam.murphy@example.com','+353 85 0000002'),
 ('Priya','Sharma','priya.sharma@example.com','+91 90000 00003'),
 ('Omar','Haddad','omar.haddad@example.com',NULL),
 ('Sofia','Rossi','sofia.rossi@example.com','+39 320 0000005'),
 ('Jonas','Weber','jonas.weber@example.com',NULL);
INSERT INTO staff (full_name,role) VALUES
 ('Mia Schulz','receptionist'),('David Klein','receptionist'),('Eva Braun','manager');
INSERT INTO services (name,price) VALUES
 ('Breakfast',14),('Parking',10),('Spa',45),('Laundry',18);
INSERT INTO reservations (guest_id,room_id,staff_id,check_in,check_out,num_guests,nightly_rate,status) VALUES
 (1,3,1,'2026-10-02','2026-10-05',2,110,'checked_out'),
 (2,1,2,'2026-10-10','2026-10-12',1,70,'checked_out'),
 (3,7,1,'2026-11-01','2026-11-05',2,240,'checked_out'),
 (4,5,2,'2026-11-14','2026-11-17',4,160,'checked_out'),
 (1,7,1,'2026-12-08','2026-12-12',2,250,'checked_in'),
 (5,4,2,'2026-12-20','2026-12-23',2,120,'confirmed'),
 (2,2,1,'2026-12-22','2026-12-27',1,80,'cancelled');
INSERT INTO reservation_services VALUES
 (1,1,'2026-10-03',2,14),(1,2,'2026-10-02',3,10),(3,3,'2026-11-02',2,45),
 (3,1,'2026-11-02',2,14),(4,1,'2026-11-15',4,14),(5,3,'2026-12-09',1,45);
INSERT INTO payments (reservation_id,amount,method,paid_at) VALUES
 (1,388,'card','2026-10-05 10:15'),(2,140,'cash','2026-10-12 09:40'),
 (3,1078,'transfer','2026-11-05 11:00'),(4,300,'card','2026-11-14 15:20'),
 (4,236,'card','2026-11-17 10:05'),(5,500,'card','2026-12-08 14:00');
