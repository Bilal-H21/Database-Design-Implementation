-- Cartecsian Product --
--To display the description of the classification already assigned to a film...--
--There must be a link between the two tables--

--There are two ways--

--1.
SELECT dbFilmId, dbTitle, dbClassId, dbDescription
FROM vod_film, vod_classification;
--Above method will display 30 rows but no link between tables--

--2.
SELECT*
FROM vod_film, vod_classification;
--Will display all columns from both tables
------------------------------------------------------------

-- Equi-Join
--Most common join operation, whih combines tables based on matching values in specified columns--

-- Should be used for the previous example of:
-- display the description of the classification already assigned to a film...--
SELECT dbFilmId, dbTitle, dbClassId, dbDescription
FROM vod_film, vod_classification
WHERE vod_film.dbClass = vod_classification.dbClassId;
--dbClassId is the primary key and dbClass is foreign key--So SQL only joins the rows where...
--Primary Key and Foreign Key have the same value.

------------------------------------------------------------

--Exercise 4.1
--Find the actors who play a role in a film. 
--Only show the firstname, lastname and the character name. Film details are not required--
SELECT dbFirstname, dbLastname, dbCharacterName
FROM vod_actor, vod_role
WHERE vod_role.dbActorId = vod_actor.dbActorId;

-----------------------------------------------------------

--Moe than Two tables--
--If we wanted the description of the classificatioon assigned to each film...
--and the characters that play the role in the film...
--Three tables will need to be joined--
--E.g.
SELECT vod_film.dbFilmId, dbTitle, dbClassId,
vod_classification.dbDescription, dbCharacterName
FROM vod_film, vod_classification, vod_role
WHERE vod_film.dbClass = vod_classification.dbClassId
AND vod_role.dbFilmId = vod_film.dbFilmId;

----------------------------------------------------------
--Exercise 4.2
--1.Find the actors who play a role in a film and the title of each film
SELECT dbFirstname, dbLastname, vod_actor.dbActorId,vod_film.dbFilmId, dbTitle
FROM vod_film, vod_actor, vod_role
WHERE vod_role.dbActorId = vod_actor.dbActorId
AND vod_role.dbFilmId = vod_film.dbFilmId;
---------------------------------------------------------


--Alias Names for Table Names
--Two main reasons to change table names:

--1.To make the writing of the SQL statement shorter 
--  (much easier to write c for a table name than, say, vod_classification
--E.g.
SELECT f.dbFilmId, f.dbTitle, c.dbClassId, c.dbDescription
FROM vod_film f, vod_classification c 
WHERE f.dbClass = c.dbClassId
--Alias are made in the FROM clause then used in SELECT and WHERE clause

--2.To refer to two or more instances of the same table in the same query without ambiguity.

---------------------------------------------------------
--Inner Joins
--The equi-join clause used the FROM and WHERE clause to form a join.
-- However the inner-join uses only the FROM clause.
--E.g.
SELECT f.dbFilmId, f.dbTitle, c.dbClassId, c.dbDescription
FROM vod_film f INNER JOIN vod_classification c 
ON f.dbClass = c.dbClassId;
--Above Statement same as first Equi-Join example

--The FROM clause in INNER JOIN can become complicated when there are more than 2 tables
--E.g.
SELECT vod_film.dbFilmId, dbtitle, dbClassId,
vod_classification.dbDescription, dbCharacterName
FROM (vod_film INNER JOIN vod_clasification on
vod_film.dbClass = vod_classification.dbClassId)INNER Join
vod_role ON vod_role.dbFilmId = vod_film.dbFilmId;

--The above is the same the follwing equi-join statement:
SELECT vod_film.dbFilmId, dbTitle, dbClassId,
vod_classification, vod_role, vod_film
WHERE vod_film.dbClass = vod_classification.dbClassId
AND vod_role.dbFilmId = vod_film.dbFilmId;

---------------------------------------------------------
--Excersie 4.3
-- Convert your solutions for exercises 4.1 and 4.2 into equivalent INNER JOINs
SELECT dbFirstname, dbLastname, dbCharacterName
FROM (vod_actor INNER JOIN vod_role ON
vod_role.dbActorId = vod_actor.dbActorId);

SELECT vod_actor.dbActorId, dbFirstname, dbLastname, vod_film.dbFilmId, dbTitle
FROM (vod_actor INNER JOIN vod_role ON 
vod_role.dbActorId = vod_actor.dbActorId) INNER JOIN 
vod_film ON vod_role.dbFilmId = vod_film.dbFilmId;

