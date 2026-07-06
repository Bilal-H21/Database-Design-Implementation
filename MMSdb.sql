
-- A music and Media Society database for song recording and album tracks

USE mmsdb;

DROP TABLE IF EXISTS mms_track;
DROP TABLE IF EXISTS mms_album;
DROP TABLE IF EXISTS mms_recording;
DROP TABLE IF EXISTS mms_song;

CREATE TABLE mms_song (
dbSongId    INTEGER NOT NULL,
dbTitle     VARCHAR(50) NOT NULL,
dbLyrics    TEXT,
dbScore     VARCHAR(50),
CONSTRAINT mms_song_PK PRIMARY KEY (dbSongId)
)ENGINE=MyISAM;

CREATE TABLE mms_album (
dbAlbumId           INTEGER NOT NULL,
dbTitle             VARCHAR(50) NOT NULL,
dbFirstRelease      DATE,
dbFirstLabel        VARCHAR(100),
dbFrontCoverImage   VARCHAR(50),
dbCoverStory        TEXT,
CONSTRAINT mms_album_PK PRIMARY KEY (dbAlbumId)
)ENGINE=MyISAM;

CREATE TABLE mms_recording (
dbRecordingId    INTEGER NOT NULL,
dbSongId         INTEGER NOT NULL,
dbStartDate      DATE NOT NULL,
dbEndDate        DATE,
dbAudioSource    VARCHAR(50),
dbDuration       INTEGER,
dbDataSize       NUMERIC(6,2),
CONSTRAINT mms_recordingId_PK PRIMARY KEY (dbRecordingId),
CONSTRAINT mms_recording_song_FK FOREIGN KEY (dbSongId) REFERENCES mms_song(dbSongId) 
ON DELETE CASCADE -- recording captures a song
)ENGINE=MyISAM;

CREATE TABLE mms_track (
dbAlbumId      INTEGER NOT NULL,
dbRecordingId  INTEGER NOT NULL,
dbCdNumber     SMALLINT NOT NULL,
dbTrackNumber  SMALLINT NOT NULL,
CONSTRAINT mms_track_PK PRIMARY KEY (dbAlbumId, dbRecordingId),
CONSTRAINT mms_track_album_FK FOREIGN KEY (dbAlbumId) REFERENCES mms_album(dbAlbumId)
ON DELETE CASCADE, -- track is part of an album
CONSTRAINT mms_track_recording_FK FOREIGN KEY (dbRecordingId) REFERENCES mms_recording(dbRecordingId) -- track is a release of a recording
)ENGINE=MyISAM;

COMMIT;
