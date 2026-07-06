GRANT SELECT ON mms_album TO mms_web@localhost;
GRANT SELECT ON mms_track TO mms_web@localhost;
GRANT SELECT ON mms_recording TO mms_web@localhost;
GRANT SELECT, INSERT ON mms_song TO mms_web@localhost;

DROP TABLE mmsdb.mms track;

SHOW GRANTS;

-----------------------------
--Database developer
REVOKE SELECT ON mms_recording FROM mms_web@localhost;
GRANT SELECT, INSERT On mms_recording TO mms_web@localhost;
-----------------------------
--Database USER
SELECT mms_song.dbtitle AS Song, mms_album.dbtitle AS Album,
mms_track.dbtrackNumber AS track
FROM mms_song, mms_recording, mms_track, mms_album
WHERE mms_song.dbsongId = mms_recording.dbsongId
AND mms_recording.dbrecordingId = mms_track.dbrecordingId
AND mms_track.dbalbumId = mms_album.dbalbumId;
-----------------------------

--Exercise 6.1
--As the database administrator, create an account for song writers with password cyan.
--As the developer, grant them appropriate privileges to the song TABLE
--As the user/song-writer, test the account by selecting songs from the database
--Check if you can access another table without permission as user

--Administrator
CREATE USER mms_web@localhost
IDENTIFIED BY 'cyan';

--Developer
USE mmsdb;
SELECT user, password, host
FROM user;

GRANT SELECT ON mms_song TO mms_SongWriter@localhost;