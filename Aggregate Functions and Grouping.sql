--Aggregate Functions--
--These functions apply to many rows on a table--

--These include:
--COUNT: total number of rows
--AVG: average of a set of values
--MIN: minimum of a set of values
--MAX: maximum of a set of values
--SUM: sum of a set of values

--E.g.
SELECT COUNT(*)
FROM vod_film;

--This is the same as 
SELECT COUNT(dbClass)
FROM vod_film;
------------------------------------------
--The positioning of the word DISTINCT in these two statements changes the results:
--DISTINCT removes duplicates when counting
SELECT DISTINCT COUNT (dbClass)
FROM vod_film;

--and 

SELECT COUNT(DISTINCT dbClass)
FROM vod_film;
-----------------------------------------

--Aggregate functions cannot appear in WHERE clauses as WHERE clauses only test single rows

-----------------------------------------
--Exercise 5.1
--1.How many actors are in the database?
SELECT COUNT(*)
FROM vod_actor;

--2.How many films are directed by Peter Jackson?
SELECT COUNT(*)
FROM vod_film
WHERE dbDirectorFirstname ='peter'
AND dbDirectorLastname ='jackson';

--3.How many actors are recorded as playing a role in a film?
SELECT COUNT(DISTINCT dbActorId)
FROM vod_role
--------------------------------------
--AVG,MIN,MAX and SUM do not count rows and instead calculate a value from the set of values
--E.g.
SELECT MAX(dbRuntime)
FROM vod_film;
--Will give the longest runtime of a film from the film table 
--------------------------------------
--Exercise 5.2
--1.Find the shortest, longest and average film runtime.
-- Use only one SQL query to do this
SELECT MIN(dbRuntime)
FROM vod_film;

SELECT MAX(dbRuntime)
FROM vod_film;

SELECT AVG(dbRuntime)
FROM vod_film;

--2.How long would it take to watch the “Lord of The Rings” trilogy of films one after the other
SELECT SUM(dbRuntime)
FROM vod_film
WHERE dbTitle LIKE 'Lord of the Rings%'

--OR
SELECT SUM(dbRuntime)
FROM vod_film
WHERE dbDirectorFirstname ='peter'
--------------------------------------
--GROUP BY
--Can be used when grouping films by classification
--GROUP BY clause added to SELECT statement (after WHERE clause, but before ORDER BY clause if it exists)

--E.g.
--the number of films categorised by each classification, 
--rather than simply the total number of films
SELECT dbClass, COUNT(dbFilmId)
FROM vod_film
GROUP BY dbClass;
------------------------------------
--Exercise 5.3
--1. Find the number of films categorised by each genre. 
-- This should tell you how many films are comedies? how many are fantasies etc.?
SELECT dbGenre, COUNT(dbFilmId)
FROM vod_film
GROUP BY dbGenre;

--2.Find the number of actors of each nationality.
SELECT dbNationality, COUNT (dbActorId)
FROM vod_actor
GROUP BY dbNationality;

--3.Find the total runtime for each genre of film.
SELECT dbGenre, SUM(dbRuntime)
FROM vod_film
GROUP BY dbGenre;
---------------------------------
--HAVING clause
--This condition is based on the groups of rows formed after any WHERE clause is evaluated
--Occurs after GROUP BY clause (clause won't work without the GROUP BY clause)
--WHERE clause selects rows while the HAVING clause selects groups

--E.g.
--to retrieve the classifications for films where there is more than one film classified by them
SELECT dbClass, COUNT(dbFilmId)
FROM vod_film
GROUP BY dbClass
HAVING COUNT(dbFilmId)>1;
--------------------------------
--Exercise 5.4
--1.Find the number of actors of each nationality where there is more than one actor.
SELECT dbNationality, COUNT(dbActorId)
FROM vod_actor
GROUP BY dbNationality
HAVING COUNT(dbActorId)>1;

--2.Find the total runtime for each genre of film where the total is more than or equal to 6 hours.
SELECT dbGenre, SUM(dbRuntime)
FROM vod_film
GROUP BY dbGenre
HAVING SUM(dbRuntime)>=360

