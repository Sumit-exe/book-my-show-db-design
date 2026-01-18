create database book_my_show;

use book_my_show;

CREATE TABLE theatre (
    theatre_id CHAR(36) PRIMARY KEY ,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    address VARCHAR(255)
);

INSERT INTO theatre VALUES (
	UUID(),
    'PVR Nexus mall',
	'Mumbai',
    'Thane'
);

select * from theatre;

CREATE TABLE movie (
    movie_id CHAR(36) PRIMARY KEY ,
    title VARCHAR(150) NOT NULL,
    language VARCHAR(20),
    duration_mins INT,
    certification VARCHAR(10)
);

INSERT INTO movie (movie_id, title, language, duration_mins, certification)
VALUES
(UUID(), 'Dasara', 'Telugu', 156, 'UA'),
(UUID(),'Kisi Ka Bhai Kisi Ki Jaan', 'Hindi', 144, 'UA'),
(UUID(),'Tu Jhoothi Main Makkaar', 'Hindi', 160, 'UA'),
(UUID(),'Avatar: The Way of Water', 'English', 192, 'UA');

CREATE TABLE screen (
    screen_id CHAR(36) PRIMARY KEY,
    theatre_id CHAR(36) NOT NULL,
    screen_number INT NOT NULL,
    capacity INT,
    FOREIGN KEY (theatre_id) REFERENCES theatre(theatre_id)
);

INSERT INTO screen (screen_id, theatre_id, screen_number, capacity)
VALUES
(UUID(), (SELECT theatre_id FROM theatre WHERE name = 'PVR Nexus Mall'), 1, 250),
(UUID(), (SELECT theatre_id FROM theatre WHERE name = 'PVR Nexus Mall'), 2, 220);

CREATE TABLE shows (
    show_id CHAR(36) PRIMARY KEY,
    movie_id CHAR(36) NOT NULL,
    screen_id CHAR(36) NOT NULL,
    show_date DATE NOT NULL,
    show_time TIME NOT NULL,
    price DECIMAL(6,2),
    FOREIGN KEY (movie_id) REFERENCES movie(movie_id),
    FOREIGN KEY (screen_id) REFERENCES screen(screen_id),
    UNIQUE (screen_id, show_date, show_time)
);

INSERT INTO shows
VALUES (
    UUID(),
    (SELECT movie_id FROM movie WHERE title = 'Dasara'),
    (SELECT screen_id FROM screen WHERE screen_number = 1),
    '2024-04-25',
    '12:15:00',
    250
);


SELECT
    m.title AS movie_name,
    sh.show_time,
    sc.screen_number
FROM shows sh
JOIN movie m ON sh.movie_id = m.movie_id
JOIN screen sc ON sh.screen_id = sc.screen_id
WHERE
    sc.theatre_id = (
        SELECT theatre_id
        FROM theatre
        WHERE name = 'PVR Nexus mall'
    )
    AND sh.show_date = '2024-04-25'
ORDER BY sh.show_time;
