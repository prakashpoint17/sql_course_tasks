CREATE DATABASE movies_db;

USE movies_db;

TRUNCATE MOVIES;


-- 1.  Display all movie details from the table. 
SELECT * FROM MOVIES;

-- 2.  Display only the movie_name and actor_name for all movies. 
SELECT mov_name,act_name FROM MOVIES;

-- 3.  Show all movies released in the year 2020. 
SELECT mov_name 
FROM MOVIES 
WHERE rel_year = "2020";

-- 4.  Retrieve all movies acted by a specific actor (e.g., “Vijay”). 
SELECT mov_name,act_name
FROM MOVIES 
WHERE act_name = "Rajinikanth";

-- 5.  List movies directed by a particular director. 
SELECT mov_name,dir_name
FROM MOVIES 
WHERE dir_name = "I. V. Sasi";

-- 6.  Show all movies in the Tamil language. 
SELECT *
FROM MOVIES 
WHERE lang IN("Tamil");

-- 7.  Display distinct movie release languages. 
SELECT DISTINCT lang
FROM MOVIES;

-- 8.  Show unique actor names from the table. 
SELECT DISTINCT act_name
FROM MOVIES;

-- 9.  Show all movies whose name starts with the letter ‘K’. 
SELECT * 
FROM MOVIES 
WHERE mov_name LIKE "K%";

-- 10. Display all movies released between 2010 and 2020. 
SELECT * 
FROM MOVIES
WHERE rel_year BETWEEN 2010 AND 2020;

-- B. Filtering & Sorting 
-- 11. Show all movies sorted by release_year in ascending order. 
SELECT *
FROM MOVIES 
ORDER BY rel_year;

-- 12. Show all movies sorted by movie_name in alphabetical order. 
SELECT *
FROM MOVIES 
ORDER BY mov_name;

-- 13. List the latest 10 movies based on release_year. 
SELECT *
FROM MOVIES 
ORDER BY rel_year DESC
LIMIT 10;

-- 14. List old (earliest) 10 movies. 
SELECT *
FROM MOVIES 
ORDER BY rel_year
LIMIT 10;

-- 15. Show movies where actor_name contains the word “Khan”. 
SELECT *
FROM MOVIES 
WHERE act_name LIKE "%Khan%";

-- C. Aggregate Functions 
-- 16. Count the total number of movies in the table. 
SELECT COUNT(*)
FROM MOVIES;

-- 17. Count how many movies are released in each language. 
SELECT lang,COUNT(*)
FROM MOVIES
GROUP BY lang;

-- 18. Find the number of movies acted by each actor. 
SELECT act_name,COUNT(*)
FROM MOVIES
GROUP BY act_name;

-- 19. Find the number of movies directed by each director. 
SELECT dir_name,COUNT(*)
FROM MOVIES
GROUP BY dir_name;

-- 20. Find how many movies were released each year. 
SELECT rel_year,COUNT(*)
FROM MOVIES
GROUP BY rel_year;

-- 21. Identify the year with the highest number of movie releases. 
SELECT rel_year,COUNT(*)
FROM MOVIES
GROUP BY rel_year
ORDER BY COUNT(*) DESC
LIMIT 1;

-- 22. Find the actor who acted in the most movies. 
SELECT act_name,COUNT(*) as mov_count
FROM MOVIES
GROUP BY act_name
ORDER BY mov_count DESC
LIMIT 1;

-- 23. Find the director with the maximum number of films. 
SELECT dir_name,COUNT(*) as mov_count
FROM MOVIES
WHERE dir_name != ""
GROUP BY dir_name
ORDER BY mov_count DESC
LIMIT 1;
 
-- D. GROUP BY + HAVING 
-- 24. List languages that have more than 100 movies. 
SELECT lang,COUNT(*) AS mov_count
FROM MOVIES
GROUP BY lang
HAVING mov_count > 100;

-- 25. List actors who acted in more than 10 movies. 
SELECT act_name,COUNT(*) AS mov_count
FROM MOVIES
GROUP BY act_name
HAVING mov_count > 10;

-- 26. List directors who directed at least 5 movies. 
SELECT dir_name,COUNT(*) AS mov_count
FROM MOVIES
GROUP BY dir_name
HAVING mov_count >= 5;

-- 27. Find years where more than 50 movies were released. 
SELECT rel_year,COUNT(*)
FROM MOVIES 
GROUP BY rel_year
HAVING COUNT(*) > 50;

-- 28. List actors who have worked in more than 3 languages. 
SELECT act_name,COUNT(Distinct lang)
FROM MOVIES 
GROUP BY act_name
HAVING COUNT(Distinct lang) > 3;