--Use code below to select only ClassId from Classification Table--
SELECT dbClassId FROM vod_classification;

--Alternatively use this to show the whole table--
SELECT * FROM vod_classification;

--Exercise 2.1--
--1.	List the full details of all actors --
SELECT * FROM vod_actor;

--2.	List titles and filenames of all films --
SELECT dbTitle, dbFilename FROM vod_film;
-------------------------------------------------------


--------------------------------------------------------
--Eliminate duplicates using DISTINCT function--
SELECT DISTINCT dbClass FROM vod_film; 

--Exercise 2.2--
--1.	List the genres of the current set of films held in the database. Make sure each genre of film appears only once--
SELECT DISTINCT dbGenre FROM vod_film;

--2.	List the nationality of all actors recorded in the database --
SELECT DISTINCT dbNationality FROM vod_actor;
--------------------------------------------------------


--Concatenations--
--tie strings of characters together from separate columns--
SELECT dbDirectorLastname || ',' || dbDirectorFirstname FROM vod_film;

--Rename two columns when they are combined into one--
--AS function when used with SELECt allows columns to be renamed--
SELECT dbDirectorLastname || ',' || dbDirectorFirstname AS Director_Name FROM vod_film;

--Individual columns can also be renamed in the same way--
SELECT dbDirectorFirstname AS Firstname, dbDirectorLastname AS Lastname FROM vod_film;
--------------------------------------------------------------------------------------


--Exercise 2.3--
--1.List all classifications with the class ID and its description combined into one column. Rename the column as “full_classification”--
SELECT dbClassId || ',' || dbDescription AS Full_classification FROM vod_classification;

--2.List all names of actors with their firstname and lastname combined. Give an appropriate alias for the combined column--
SELECT dbFirstname || ',' || dbLastname AS Actor_Fullname FROM vod_actor;
--------------------------------------------------------------------------------------------------------


--Built-In Functions--
--Use UPPER to make whole column Uppercase--
--Use INITCAP to make first letter of each value in column uppercase--
SELECT UPPER(dbDirectorLastname) || ',' || INITCAP(dbDirectorFirstname) FROM vod_film;
----------------------------------------------------------------------------------------


--Exercise 2.4--
--1.For all films calculate the year of release in the UK--
SELECT TO_CHAR (dbUKReleaseDate, 'YYYY') AS Year_of_Release_In_UK FROM vod_film;
--------------------------------------------------------------------------------

--Calculations--
--to convert the runtime of films from minutes to hours, we would divide the value by 60 minutes--
SELECt dbFilmId, ROUND(dbRuntime/60,2) AS hours_runtime FROM vod_film;

--Exercise 2.5--
--1.Calculate the approximate age of each actor [SysDate returns today’s date]--
SELECT dbFirstname || ',' || dbLastname, (ROUND(TO_CHAR(SysDate, 'YYYY'))-TO_CHAR(dbDateOfBirth, 'YYYY')) AS Approx_Age_Of_Actor FROM vod_actor;
------------------------------------------------------------------------------------

--Ordering Data--
--ORDER BY function should be used to sort data--
--Default ORDER BY function is in ascending order--
--E.g. if film details need to be sorted by runtime--
SELECT dbFilmId, dbTitle, dbRuntime FROM vod_film ORDER BY dbRuntime;

--To order in descending order, use DESC after ORDER BY--
SELECT dbFilmId, dbTitle, dbRuntime FROM vod_film ORDER BY dbRuntime DESC;

--Multiple columns can also be ordered--
--E.g film details can be sorted by classification and within each classification by runtime--
SELECT dbFilmId, dbTitle, dbRuntime, dbClass FROM vod_film ORDER BY dbClass, dbRuntime;

--Exercise 2.6--
--1. List the title and filenames of all films in ascending UK date of release--
SELECT dbTitle, dbFilename, dbUKReleaseDate FROM vod_film ORDER BY dbUKReleaseDate;

--2. List the full details of all actors in alphabetical lastname and firstname order--
SELECT * FROM vod_actor ORDER BY dbLastname, dbFirstname;

--3. Repeat the last exercise but list the full details of all actors in reverse alphabetical lastname and firstname order--
SELECT * FROM vod_actor ORDER BY dbLastname DESC;

--Exercise 2.7--
--Complex Query Challenge--

--1.List the director lastname and film title in a single column and display it in lastname and title order.--
--The lastname must be in capital letters and separated from the title by a colon.--
--Rename the column as “directed films”--
--Sort the output in alphabetical lastname and title order.--
SELECT UPPER (dbDirectorLastname) || ',' || dbTitle AS Directed_Films FROM vod_film ORDER BY dbDirectorLastname, dbTitle;

--2.List the fullnames and ages of all actors--
--Display the oldest first--
--The fullname must be a combination of the lastname and firstname of the actor--
--Name all the columns appropriately. You can sort by these alias names.--
SELECT dbFirstname || ',' || dbLastname AS Fullname, (ROUND(TO_CHAR(SysDate, 'YYYY'))-TO_CHAR(dbDateOfBirth, 'YYYY')) AS Age FROM vod_actor ORDER BY Age;