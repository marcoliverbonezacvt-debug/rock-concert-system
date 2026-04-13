CREATE DATABASE concert_db;
USE concert_db;

-- TABLE 1: attendees
CREATE TABLE attendees (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100)
);

-- TABLE 2: concerts
CREATE TABLE concerts (
  id INT AUTO_INCREMENT PRIMARY KEY,
  concert_name VARCHAR(100),
  venue VARCHAR(100),
  date DATE
);

-- TABLE 3: tickets
CREATE TABLE tickets (
  id INT AUTO_INCREMENT PRIMARY KEY,
  attendee_id INT,
  concert_id INT,
  seat_number VARCHAR(10),
  FOREIGN KEY (attendee_id) REFERENCES attendees(id),
  FOREIGN KEY (concert_id) REFERENCES concerts(id)
);

-- SAMPLE DATA
INSERT INTO attendees (name, email)
VALUES ('John Doe', 'john@email.com'),
       ('Jane Smith', 'jane@email.com');

INSERT INTO concerts (concert_name, venue, date)
VALUES ('Rock Fest', 'Manila Arena', '2026-05-01');

INSERT INTO tickets (attendee_id, concert_id, seat_number)
VALUES (1, 1, 'A1'),
       (2, 1, 'A2');
