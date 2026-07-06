
-- WHERE clause--
--helps restrict rows--
--If the condition is true, the row will be included--

--The following can all be used fo the WHERE clause as a relational coparison operator:
-- = equality
-- <> inequality
-- > greater than
-- less than
-- <= less than or equal to
-- >= greater than or equal to
--------------------------------------------------
--E.g.1 
--If we want to retrieve film details where the runtime is less than 150 minutes--
SELECT * 
FROM vod_film 
WHERE dbRunTime < 150;
--------------------------------------------------
--E.g.2 
--If you want film details for only filmId 5 then:--
SELECT *
FROM vod_film
WHERE dbFilmId = 5;
--------------------------------------------------
--E.g.3
--actor ID and names for all actors with an actor ID greater than or equal to 5--
SELECT dbActorId, dbFirstname, dbLastname
FROM vod_actor
WHERE dbActorId >= 5;
--Although the prder of rows is not important, ORDER By function may be used if needed--
--------------------------------------------------

--Exercise 3.1--
--1.Find the firstname and lastname of actorId 2--
SELECT dbActorId, dbFirstname, dbLastname
FROM vod_actor
WHERE dbActorId = 2;

--2.Find all English actors--
SELECT *
FROM vod_actor
WHERE dbNationality = 'English';

--------------------------------------------------

--WHERE with logical AND, OR & NOT--
-- More than one search condition can be given with WHERE clause--
--This is through the logical AND, or a logical OR function--

--E.g If we wanted actor details for actors whose IDs are either 3 or 5--
SELECT *
FROm vod_actor
WHERE dbActorId = '3' OR dbActorId = '5';

--When using AND, all conditions have to be met.
--When using OR, at least one of the conditions has to be met
--E.g. 
WHERE dbActorId = '3' OR dbActorId = '5';
WHERE dbRuntime > 120 AND dbRuntime < 180;

--The following may also be used--
SELECT *
FROM vod_actor
WHERE dbActorId = '3'
AND dbNationality = 'American';
--An actor can be ActorId 3 and American at the same time--

--------------------------------------------------------------------
--Similarly, following will be used to find all actors' names who were neither ActorId 3 nor 5--
SELECT dbFirstname, dbLastname
FROM vod_actor
WHERE NOT (dbActorId = '3' OR dbActorId = '5');

--The following are equivalent to the above and return same results
SELECT dbFirstname, dbLastname
FROM vod_actor
WHERE dbActorId <> '3'
AND dbActorId <> '5';

--Or--
SELECT dbFirstname, dbLastname
FROM vod_actor
WHERE NOT (dbActorId = '3')
AND NOT (dbActorId = '5');

--Exercise 3.2--
--1.Find all films that are classified U or are a comedy--
SELECT *
FROM vod_film
WHERE dbClass ='U' OR dbGenre ='Comedy';

--2.Find all films released before 01-JAN-2000 and are classified as 15 or 18--
SELECT *
FROM vod_film
WHERE dbUKReleaseDate < '01-JAN-2000'
AND (dbClass= '15' OR dbClass= '18');
-----------------------------------------------------------------------

--BETWEEN (range matching)--
--A value is in a specified range of values--
--E.g.--
SELECT *
FROM vod_role
WHERE dbFirstAppearance BETWEEN 1800 AND 5400;

--Above condition is EQUIVALENT and EASIER way of saying...--
SELECT *
FROM vod_role
WHERE dbFirstAppearance >= 1800 AND dbFirstAppearance <= 5400;

--Exercise 3.3--
--1.List all films with a runtime between 100 and 200 minutes--
SELECT *
FROM vod_film
WHERE dbRunTime BETWEEN 100 AND 200;

--2.List those films released in the UK between 2000 and 2005 (inclusive)--
SELECT *
FROM vod_film
WHERE dbUKReleaseDate BETWEEN '01-JAN-2000' AND '01-JAN-2005';
-------------------------------------------------------------------------

--LIKE(pattern matching)
--A value matches a character string with wildcards--
SELECT *
FROM vod_actor
WHERE dbLastname LIKE 'B%';

--% (percentage symbol) is a string pattern value indicating any sequence of characters--
-- _ (underscore symbol) is a also a pattern value which indicates any single character--

--E.g. 'B%' looks for any character string starting with B followed by zero or more characters--
--     '%M%' looks for any character string with M somewhere in it--
--     '_R- looks for a character string of length 2, the second letter being a R'

--Exercise 3.4--
--1.Find all directors whose first initial is ‘j’--
SELECT *
FROM vod_film
WHERE dbDirectorFirstname LIKE 'j%';

--2.Find the filenames of all ‘Lord of the rings’ films. The search must not be case sensitive--
SELECT *
FROM vod_film
WHERE dbTitle LIKE 'Lord%';
------------------------------------------------------------------------

--IN and NOT IN clause--
--A value is a member of a set, or not a member of a set--
--These are set operators--

--Following looks for British actors--
SELECT *
FROM vod_actor
WHERE dbNationality IN ('Englsih', 'Welsh', 'Scottish');

--Same can be done for numbers--

--NOT IN returns the reverse of IN statement--
--Following looks for actors who are not British--
SELECT *
FROM vod_actor
WHERE dbNationality NOT IN ('Englsih', 'Welsh', 'Scottish');

--Excersise 3.5--
--Retrieve the same details in the two actor retrieval statements given above, without using the set operators (IN & NOT IN);
-- i.e. use OR, AND, etc. instead.--
SELECT *
FROM vod_actor
WHERE dbNationality = 'English', AND dbNationality = 'Welsh', AND dbNationality = 'Scottish';
----------------------------------------------------------------------

--Finding Nothing--
--In some occasions, particular attributes are unknown--
--E.g. If a film's details is being added, some data may not be assigned yet making it NULL--
--To select all the films with no classification, we can formulate a query such as--
SELECT dbFilmId, dbTitle
FROM vod_film,
WHERE dbClass IS NULL;

--IS NOT NULL is used to find films with known classifications
SELECT dbFilmId, dbTitle
FROM vod_film
WHERE dbClass IS NOT NULL;
----------------------------------------------------------------------

--Update--
--Used to update and alter data already in the database--
UPDATE vod_actor
SET dbDateOfBirth = '20-Oct-1958',
    dbNationality = 'American'
WHERE dbActorId = 7;

--Better to SELECT...WHERE statement before updating database to ensure the right data is being changed

--Exercise 3.6--
--1.Change the title and filename of Toy Story 3 to ‘Toy Story Three’ and ‘ToyStoryThree.mpg’ respectively--
UPDATE vod_film
SET dbTitle = 'Toy Story Three',
    dbFilename = 'ToyStoryThree.mpg'
WHERE dbFilmId = 1;


--DELETE--
DELETE FROM vod_film
WHERE dbDirector_Lastname = 'jackson';
--The above statement would delete all rows in the film table where the director's lastname is jackson--

--If the WHERE clause was not used, all rows would have been deleted--
--As a consequence of deleting all the rows, the foreign key in other tables (filmID) will reference non-existent films.
--This will be a violation to referential integrity.
--For this reseaon additional clauses can be added to delete all rows linked to the table.
--ON DELETE CASCADE
--ON DELETE set
--ON DELETE NULL
--ON DELETE NO ACTION
-------------------------------------------------------------------------

--Exercise 3.7
--1.Delete the actor Nicolas Cage. Check his row in the role table
DELETE FROM vod_actor
WHERE dbLastname = 'Cage';

--2.Delete class ID 12 from the Classification table. Check its values in the film table.
DELETE FROM vod_classification
WHERE dbClassId = '12';

--3.Reinsert the rows which were affected by the previous deletion exercises 
--by running your SQL script file to rebuild your VoD database


