
-- BookMyShow Data Modeling Assignment
-- MySQL Executable SQL Script
-- ---------------------------------
-- This script creates tables, inserts sample data,
-- and includes the required query (P2).

-- -----------------------------
-- Theatre Table
-- -----------------------------
CREATE TABLE theatre (
    theatre_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);

-- -----------------------------
-- Movie Table
-- -----------------------------
CREATE TABLE movie (
    movie_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    language VARCHAR(50),
    duration_minutes INT
);

-- -----------------------------
-- Show Schedule Table
-- -----------------------------
CREATE TABLE show_schedule (
    show_id INT AUTO_INCREMENT PRIMARY KEY,
    theatre_id INT NOT NULL,
    movie_id INT NOT NULL,
    show_date DATE NOT NULL,
    show_time TIME NOT NULL,

    CONSTRAINT fk_show_theatre
        FOREIGN KEY (theatre_id) REFERENCES theatre(theatre_id),

    CONSTRAINT fk_show_movie
        FOREIGN KEY (movie_id) REFERENCES movie(movie_id),

    CONSTRAINT uc_show UNIQUE (theatre_id, show_date, show_time)
);

-- -----------------------------
-- Sample Data
-- -----------------------------

-- Theatre Data
INSERT INTO theatre (name, city) VALUES
('PVR Orion Mall', 'Bangalore'),
('INOX City Center', 'Mumbai');

-- Movie Data
INSERT INTO movie (title, language, duration_minutes) VALUES
('Inception', 'English', 148),
('3 Idiots', 'Hindi', 170);

-- Show Schedule Data
INSERT INTO show_schedule (theatre_id, movie_id, show_date, show_time) VALUES
(1, 1, '2026-01-20', '10:00:00'),
(1, 1, '2026-01-20', '18:30:00'),
(1, 2, '2026-01-20', '21:00:00'),
(1, 2, '2026-01-21', '14:00:00'),
(2, 2, '2026-01-20', '16:00:00');

-- -----------------------------
-- P2 Query
-- -----------------------------
-- List all shows for a given theatre and date
-- Example: theatre_id = 1, date = '2026-01-20'

SELECT
    m.title AS movie_name,
    s.show_time
FROM show_schedule s
JOIN movie m ON s.movie_id = m.movie_id
JOIN theatre t ON s.theatre_id = t.theatre_id
WHERE t.theatre_id = 1
  AND s.show_date = '2026-01-20'
ORDER BY s.show_time;
