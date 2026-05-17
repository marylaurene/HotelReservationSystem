-- ============================================================
-- HOTEL ROOM RESERVATION MANAGEMENT SYSTEM
-- Database: hotel_db
-- Compatible with XAMPP / MySQL 5.7+
-- ============================================================

CREATE DATABASE IF NOT EXISTS hotel_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE hotel_db;

-- ============================================================
-- TABLE: Guest
-- ============================================================
CREATE TABLE IF NOT EXISTS Guest (
    guest_id     INT AUTO_INCREMENT PRIMARY KEY,
    full_name    VARCHAR(100) NOT NULL,
    email        VARCHAR(100) NOT NULL UNIQUE,
    password     VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

-- ============================================================
-- TABLE: Admin
-- ============================================================
CREATE TABLE IF NOT EXISTS Admin (
    admin_id     INT AUTO_INCREMENT PRIMARY KEY,
    full_name    VARCHAR(100) NOT NULL,
    email        VARCHAR(100) NOT NULL UNIQUE,
    password     VARCHAR(100) NOT NULL,
    role         VARCHAR(100) NOT NULL DEFAULT 'admin'
) ENGINE=InnoDB;

-- ============================================================
-- TABLE: Room
-- ============================================================
CREATE TABLE IF NOT EXISTS Room (
    room_id             INT AUTO_INCREMENT PRIMARY KEY,
    room_number         INT NOT NULL UNIQUE,
    room_type           VARCHAR(100) NOT NULL,
    price               DECIMAL(10,2) NOT NULL,
    availability_status BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

-- ============================================================
-- TABLE: Reservation
-- ============================================================
CREATE TABLE IF NOT EXISTS Reservation (
    reservation_id  INT AUTO_INCREMENT PRIMARY KEY,
    guest_id        INT NOT NULL,
    room_id         INT NOT NULL,
    check_in_date   DATE NOT NULL,
    check_out_date  DATE NOT NULL,
    status          VARCHAR(100) NOT NULL DEFAULT 'Pending',
    CONSTRAINT fk_res_guest FOREIGN KEY (guest_id) REFERENCES Guest(guest_id) ON DELETE CASCADE,
    CONSTRAINT fk_res_room  FOREIGN KEY (room_id)  REFERENCES Room(room_id)  ON DELETE CASCADE
) ENGINE=InnoDB;

-- ============================================================
-- TABLE: Payment
-- ============================================================
CREATE TABLE IF NOT EXISTS Payment (
    payment_id      INT AUTO_INCREMENT PRIMARY KEY,
    reservation_id  INT NOT NULL,
    amount          DECIMAL(10,2),
    payment_date    DATE NOT NULL,
    CONSTRAINT fk_pay_res FOREIGN KEY (reservation_id) REFERENCES Reservation(reservation_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- ============================================================
-- TABLE: Activity_Log
-- ============================================================
CREATE TABLE IF NOT EXISTS Activity_Log (
    log_id          INT AUTO_INCREMENT PRIMARY KEY,
    reservation_id  INT NOT NULL,
    action          VARCHAR(50) NOT NULL,
    action_date     DATE NOT NULL,
    CONSTRAINT fk_log_res FOREIGN KEY (reservation_id) REFERENCES Reservation(reservation_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- ============================================================
-- SAMPLE DATA
-- ============================================================

-- Admin (password: admin123 — store hashed in production)
INSERT INTO Admin (full_name, email, password, role) VALUES
('Hotel Admin', 'admin@hotel.com', 'admin123', 'admin');

-- Rooms
INSERT INTO Room (room_number, room_type, price, availability_status) VALUES
(101, 'Standard',   1500.00, TRUE),
(102, 'Standard',   1500.00, TRUE),
(201, 'Deluxe',     2500.00, TRUE),
(202, 'Deluxe',     2500.00, FALSE),
(301, 'Suite',      5000.00, TRUE),
(302, 'Suite',      5000.00, TRUE),
(401, 'Family',     3500.00, TRUE),
(402, 'Family',     3500.00, FALSE);

-- Sample Guest
INSERT INTO Guest (full_name, email, password) VALUES
('Juan dela Cruz', 'juan@email.com', 'guest123');

-- Sample Reservation
INSERT INTO Reservation (guest_id, room_id, check_in_date, check_out_date, status) VALUES
(1, 1, '2026-05-20', '2026-05-23', 'Approved');

-- Sample Payment
INSERT INTO Payment (reservation_id, amount, payment_date) VALUES
(1, 4500.00, '2026-05-20');

-- Sample Activity Log
INSERT INTO Activity_Log (reservation_id, action, action_date) VALUES
(1, 'Reserved', '2026-05-17'),
(1, 'Approved', '2026-05-18');
