CREATE TABLE distribution_companies 
(id   int,
company_name  varchar(50),
)

CREATE TABLE movies
(id   int,
movie_title  varchar(50),
imdb_rating   int,
year_released  int,
budget      int,
box_office  int,
distribution_company_id  int,
languages  varchar(50),
)


INSERT INTO distribution_companies VALUES
(1, 'Blue Fox Entertainment'),
(2, 'Amazon MGM Studios'),
(3, 'Cohen Media Group'),
(4, 'Paramount Pictures'),
(5, 'Good Deed Entertainment'),
(6, 'Magnolia Pictures'),
(7, 'Lionsgate'),
(8, 'Reel One Entertainment'),
(9, 'MARVEL Entertainment'),
(10, 'Universal Pictures')
SELECT * FROM distribution_companies





INSERT INTO movies VALUES
(101, 'The Godfather', 9.2, 1972, 23.40, 100, 3, 'English, Italian'),
(102, 'The Pickup', 9.0, 2025, 47.90, 600, 4, 'English, Arabic'),
(103, 'Man of Steel', 8.9, 2013, 23.4, 700, 5, 'English'),
(104, 'London Has Fallen',8.0, 2016, 103.0, 800, 2, 'English, French'),
(105, 'Olympus Has Fallen', 8.0, 2012, 94.0, 600, 1, 'English'),
(106, 'Angel Has Fallen', 9.0, 2018, 93.5, 450, 6, 'English, Arabic, Mandarin'),
(107, 'Iron Man', 8.8, 2008, 80.0, 330, 9, 'English, Mandarin'),
(108, 'Mission Impossible', 9.4, 1996, 90.0, 980, 10, 'English, French'),
(109, '365 Days', 8.4, 2021, 60.4, 580, 8, 'Spanish, English'),
(110, 'The Godfather II', 8.8, 1974, 77.8, 169, 7, 'Italian, English')
SELECT * FROM movies


