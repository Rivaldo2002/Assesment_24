CREATE DATABASE IF NOT EXISTS di_streaming; 

USE di_streaming;

CREATE TABLE Users (
    user_id INT NOT NULL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    registration_date DATE
) ENGINE = InnoDB;


CREATE TABLE Movies (
    movie_id INT NOT NULL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    release_year YEAR,
    duration_minutes INT
) ENGINE = InnoDB;


CREATE TABLE Movie_Category (
    category_id INT NOT NULL PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE
) ENGINE = InnoDB;


CREATE TABLE User_Watch_Movie (
    user_id INT,
    movie_id INT,
    watch_date DATE,
    rating FLOAT CHECK (rating >= 1.0 AND rating <= 10.0),
    
    PRIMARY KEY (user_id, movie_id),

    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id) 
) ENGINE = InnoDB;
DROP TABLE User_Watch_Movie;

CREATE TABLE Movie_Has_Category (
    movie_id INT,
    category_id INT,
    
    PRIMARY KEY (movie_id, category_id),
    
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    FOREIGN KEY (category_id) REFERENCES Movie_Category(category_id)
) ENGINE = InnoDB;

INSERT INTO Users (user_id, username, email, registration_date) VALUES
(101, 'Budi_Setiawan', 'budi.set@mail.com', '2024-01-15'),
(102, 'Rina_Wijaya', 'rina.w@mail.com', '2024-02-20'),
(103, 'Chandra_Jaya', 'chandra.j@mail.com', '2024-03-01'),
(104, 'Dewi_Sari', 'dewi.s@mail.com', '2024-04-10'),
(105, 'Eko_Pranata', 'eko.p@mail.com', '2024-05-05'),
(106, 'Farah_Ali', 'farah.a@mail.com', '2024-06-12'),
(107, 'Guntur_Wibowo', 'guntur.w@mail.com', '2024-07-22'),
(108, 'Hana_Putri', 'hana.p@mail.com', '2024-08-01'),
(109, 'Ivan_Darmawan', 'ivan.d@mail.com', '2024-09-18'),
(110, 'Jeni_Lestari', 'jeni.l@mail.com', '2024-10-25');

INSERT INTO Movie_Category (category_id, category_name) VALUES
(1, 'Action'),
(2, 'Romance'),
(3, 'Sci-Fi'),
(4, 'Drama'),
(5, 'Comedy'),
(6, 'Thriller'),
(7, 'Documentary');

INSERT INTO Movies (movie_id, title, release_year, duration_minutes) VALUES
(1, 'The Last Battle', 2023, 145), (2, 'Whispers of Love', 2022, 110),
(3, 'Andromeda Strain', 2024, 130), (4, 'Heartbreak Hotel', 2021, 95),
(5, 'City of Dreams', 2023, 125), (6, 'Infinite Loop', 2024, 150),
(7, 'The Comedy King', 2020, 105), (8, 'Silent Witness', 2022, 115),
(9, 'Love and War', 2023, 135), (10, 'Galactic Empire', 2024, 160),
(11, 'The Lost Key', 2023, 120), (12, 'Mountain Trail', 2021, 90),
(13, 'Deep Love', 2022, 100), (14, 'Earth 2.0', 2024, 128),
(15, 'Hilarious Day', 2023, 108);

INSERT INTO Movie_Has_Category (movie_id, category_id) VALUES
-- The Last Battle (Action, Thriller)
(1, 1), (1, 6),
-- Whispers of Love (Romance, Drama)
(2, 2), (2, 4),
-- Andromeda Strain (Sci-Fi, Action)
(3, 3), (3, 1),
-- Heartbreak Hotel (Drama)
(4, 4),
-- City of Dreams (Drama, Thriller)
(5, 4), (5, 6),
-- Infinite Loop (Sci-Fi)
(6, 3),
-- The Comedy King (Comedy)
(7, 5),
-- Silent Witness (Thriller)
(8, 6),
-- Love and War (Romance, Action)
(9, 2), (9, 1),
-- Galactic Empire (Sci-Fi, Action)
(10, 3), (10, 1),
-- The Lost Key (Thriller)
(11, 6),
-- Mountain Trail (Drama)
(12, 4),
-- Deep Love (Romance)
(13, 2),
-- Earth 2.0 (Sci-Fi)
(14, 3),
-- Hilarious Day (Comedy)
(15, 5);

TRUNCATE TABLE User_Watch_Movie;
SELECT COUNT(*) FROM User_Watch_Movie;
INSERT INTO User_Watch_Movie (user_id, movie_id, watch_date, rating) VALUES
(101, 1, '2024-11-01', 9.2), (102, 1, '2024-11-01', 8.8), (103, 1, '2024-11-02', 8.5), -- Movie 1 (Avg ~8.8)
(101, 2, '2024-11-03', 7.5), (104, 2, '2024-11-04', 7.8), (105, 2, '2024-11-05', 6.5), -- Movie 2 (Avg ~7.2)
(106, 3, '2024-11-06', 9.0), (107, 3, '2024-11-07', 9.5), -- Movie 3 (Avg 9.25)
(108, 4, '2024-11-08', 6.0), (109, 4, '2024-11-09', 5.5), -- Movie 4 (Avg 5.75)
(102, 5, '2024-11-10', 8.0), (103, 5, '2024-11-11', 7.5), -- Movie 5 (Avg 7.75)
(104, 6, '2024-11-12', 9.0), (105, 6, '2024-11-13', 9.0), -- Movie 6 (Avg 9.0)
(101, 7, '2024-11-14', 6.8), (106, 7, '2024-11-15', 7.0), -- Movie 7 (Avg 6.9)
(107, 8, '2024-11-16', 7.2),
(108, 9, '2024-11-17', 8.6),
(109, 10, '2024-11-18', 9.1),
(110, 11, '2024-11-19', 7.4),
(101, 12, '2024-11-20', 6.2),
(102, 13, '2024-11-21', 8.1),
(103, 14, '2024-11-22', 9.3),
(104, 15, '2024-11-23', 6.7);

SELECT * FROM Movies;

SELECT * FROM User_Watch_Movie;
SELECT COUNT(*) FROM User_Watch_Movie;
SELECT COUNT(*) FROM Users;
SELECT COUNT(*) FROM Movies;

SELECT
    M.title AS "Judul Film",
    COALESCE(ROUND(AVG(UWM.rating), 2), 0.0) AS "Rata-rata Rating"
FROM
    Movies M
LEFT JOIN User_Watch_Movie UWM ON M.movie_id = UWM.movie_id
GROUP BY
    M.movie_id, M.title
ORDER BY
    "Rata-rata Rating" DESC;
    

SELECT
    user_id,
    username,
    email
FROM
    Users
ORDER BY
    username ASC
LIMIT 5;

SELECT
    title,
    release_year
FROM
    Movies
WHERE
    title LIKE '%Love%';
    
SELECT
    title,
    release_year
FROM
    Movies
WHERE
    release_year = 2023;
    
SELECT
    COUNT(user_id) AS total_users
FROM
    Users;
    
SELECT
    MC.category_name AS "Kategori",
    COUNT(MHC.movie_id) AS "Jumlah Film"
FROM
    Movie_Category MC
LEFT JOIN Movie_Has_Category MHC ON MC.category_id = MHC.category_id
GROUP BY
    MC.category_name
ORDER BY
    "Jumlah Film" DESC;
    
SELECT
    M.title AS "Judul Film",
    ROUND(T1.average_rating, 2) AS "Rata-rata Rating",
    CASE
        WHEN T1.average_rating >= 8.5 THEN 'Top Rated'
        WHEN T1.average_rating >= 7.0 THEN 'Popular'
        ELSE 'Regular'
    END AS "Kategori Rating"
FROM
    Movies M
JOIN (
    SELECT movie_id, AVG(rating) AS average_rating
    FROM User_Watch_Movie
    GROUP BY movie_id
) T1 ON M.movie_id = T1.movie_id
ORDER BY
    T1.average_rating DESC;
    
SELECT
    M.title AS "Judul Film",
    M.release_year AS "Tahun Rilis",
    GROUP_CONCAT(MC.category_name SEPARATOR ', ') AS "Kategori",
    ROUND(AVG(UWM.rating), 2) AS "Rata-rata Rating"
FROM
    Movies M
LEFT JOIN Movie_Has_Category MHC ON M.movie_id = MHC.movie_id
LEFT JOIN Movie_Category MC ON MHC.category_id = MC.category_id
LEFT JOIN User_Watch_Movie UWM ON M.movie_id = UWM.movie_id
GROUP BY 
    M.movie_id, M.title, M.release_year
ORDER BY 
    M.title;
    
SELECT
    MC.category_name AS "Kategori Tanpa Film"
FROM
    Movie_Category MC
LEFT JOIN Movie_Has_Category MHC ON MC.category_id = MHC.category_id
WHERE
    MHC.category_id IS NULL;