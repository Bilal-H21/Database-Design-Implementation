--CREATE VIEW--
--Used to create something that looks and behaves like a table
--Doesn't have data in i all the TIME

--Instead of writing this:
SELECT dbsongid, dbtitle, dbscore
FROM mms_song;

--OR
SELECT *
FROM mms_song;
--This also retrives the lyrics column whihc we don't want
--------------------------
--Solution
--define a view that retrieves desired columns (as a developer)
CREATE VIEW mms_music AS
    SELECT dbSongId, dbTitle, dbScore
	FROM mms_song;
	
Select *
FROM mms_music;
--mms_music is treated as a table as a result
--------------------------
--This allows the view to be ordered
SELECT *
FROM mms_music
ORDER BY dbTitle;
--------------------------
-- When you use a View, you can refer only to those columns named in the view definition. 
-- That is, you cannot refer to a column that is not part of the view. For example, lyrics are not known to
mms_music:
SELECT *
FROM mms_music
WHERE dblyrics IS NULL;

--The column names for a View by default are those named in the output column list of its 
-- SELECT statement. To provide column names explicitly, add a list of names in 
-- parentheses following the View name in the View definition:
DROP VIEW mms_music;

CREATE VIEW mms_music (Id, Tl, Sc) AS
SELECT dbSongId, dbTitle, dbScore
FROM mms_song; 

-- To View it -- 
SELECT Id, Tl, Sc
FROM mms_music; 

-- The use of a view simplifies data manipulation. For example, suppose we want to 
-- restrict songs to just instrumental pieces without lyrics: 
CREATE VIEW mms_instrumental (Id, Tl, Sc) AS
SELECT dbSongId, dbTitle, dbScore
FROM mms_song
WHERE dbLyrics IS NULL; 

-- To View it -- 
SELECT *
FROM mms_instrumental;
--------------------------------

--Exercise 7.1
-- 1. As a developer, create a view called mms_songrecording that consists of the join on 
--    song ID of the song and recording tables (excluding duplicate columns). 
--    Compare the query on the base tables with the query on the view needed to find the song ID, 
--    title, and duration for song ID 1.
CREATE VIEW mms_songrecording(dbSong, dbTitle, dbRuntime) as
SELECT DISTINCT mms_song.dbSongId, dbTitle, dbDuration
FROM mms_song, mms_recording;

--2. From the standpoint of logical data independence in DBMS
-- is it better to query views or base tables?
--It is better to use base table
---------------------------------
--Using Views for security
--GRANT statement can be used for tables as well as views
--This means permission can be granted to a part of a table or view

--For example, if an artist is responsible for designing the front covers of album
--only nned access the the ID, title and front cover image of albums
--To do so, Front Cover Artisits must be given an account by a Database Administrator
CREATE USER mms_fca@localhost
    IDENTIFIED BY 'yellow';

--A view is then created by database developer:
CREATE VIEW mms_albumFrontCover (dbId, dbTitle, dbFrontCover) as
    SELECT dbAlbumId, dbTitle, dbFrontCoverImage
	FROM mms_album;
	
--Front Cover Artisit is then given SELECT and UPDATE privileges by database developer for view
GRANT SELECT, UPDATE ON mmsdb.mms_albumFrontCover TO mms_fca@localhost;

--Front COver Artisit will then log in as mms_fca@localhost
--Should only be able to gain access to albumFrontCover view
USE mmsdb;

SELECT *
FROM mms_albumFrontCover;
--------------------------------
--Front Cover Artist is able to update the view due to privileges
--E.g.
UPDATE mms_albumFrontCover
SET dbTitle = 'Live From Brixton Academy',
    dbFrontCover = 'kasbian_live_Brixton.jpg'
WHERE dbId = 3;
--------------------------------
--However, some views are not updateable
--This is because it may invole a summary calculated using an aggregate function
--As a result, each row of the view may be based on multiple base table ROWS
--This means that it it is not possible to determine which base table row should be updated
---------------------------------
--Exercise 7.2
--1. Setup and test an account for a Recording Engineer.
--The engineer is only responsible for creating the audio source of a recording and logging its duration and data size
--Schedule for recording managed by OTHERS
CREATE USER mms_RE@localhost
    IDENTIFIED BY 'black';
	
CREATE VIEW mms_RecordingEngineer (dbId, dbSource, dbDuration, dbDataSize) as
    SELECT dbRecordingId, dbAudioSource, dbDuration, dbDataSize
	FROM mms_recording;
	
GRANT SELECT, UPDATE ON mmsdb.mms_RecordingEngineer TO mms_RE@localhost;

SELECT *
FROM mms_RecordingEngineer;

--2.SQL imposes several restrictions on view updating. What are these restrictions?
--This is because it may invole a summary calculated using an aggregate function
--As a result, each row of the view may be based on multiple base table ROWS
--This means that it it is not possible to determine which base table row should be updated	

--3.Define and explain the term: “Excessive Privilege Abuse”.
--The fraudulent activity of utilizing a privileged account, or account with enhanced privileges,
-- to gain access to, take advantage of, or harm private commercial enterprises 
