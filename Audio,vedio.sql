CREATE DATABASE Media;
use Media;

CREATE TABLE datastore(
FileID INT IDENTITY(100,1) PRIMARY KEY,
Filename NVARCHAR(255),
Filetype NVARCHAR(50),
Filedata VARBINARY(MAX)
);
SELECT * FROM datastore;
INSERT INTO datastore (Filename, Filetype, Filedata)
SELECT
'pexels-devshack-24011685.jpg',
'image/jpg',
BulkColumn
FROM OPENROWSET(BULK 'D:\SQL -audio,vedio\pexels-devshack-24011685.jpg',
SINGLE_BLOB) AS ImageData;
INSERT INTO datastore (Filename, Filetype, Filedata)
SELECT
'pexels-rahela-ulici-2163568006-40591613.jpg',
'image/jpg',
BulkColumn
FROM OPENROWSET(BULK 'D:\SQL -audio,vedio\pexels-rahela-ulici-2163568006-40591613.jpg',
SINGLE_BLOB) AS ImageData;
INSERT INTO datastore (Filename, Filetype, Filedata)
SELECT
'pexels-robert-harutyunyan-93238591-40844283.jpg',
'image/jpg',
BulkColumn
FROM OPENROWSET(BULK 'D:\SQL -audio,vedio\pexels-robert-harutyunyan-93238591-40844283.jpg',
SINGLE_BLOB) AS ImageData;
INSERT INTO datastore (Filename, Filetype, Filedata)
SELECT
'pexels-thomas-simmons-2165192363-40530476.jpg',
'image/jpg',
BulkColumn
FROM OPENROWSET(BULK 'D:\SQL -audio,vedio\pexels-thomas-simmons-2165192363-40530476.jpg',
SINGLE_BLOB) AS ImageData;
INSERT INTO datastore (Filename, Filetype, Filedata)
SELECT
'pexels-couleur-41054672.jpg',
'image/jpg',
BulkColumn
FROM OPENROWSET(BULK 'D:\SQL -audio,vedio\pexels-couleur-41054672.jpg',
SINGLE_BLOB) AS ImageData;


INSERT INTO datastore (Filename, Filetype, Filedata)
SELECT
'transmission.mp3',
'audio/mp3',
BulkColumn
FROM OPENROWSET(BULK '"D:\SQL -audio,vedio\transmission.mp3"',
SINGLE_BLOB) AS AudioData;
INSERT INTO datastore (Filename, Filetype, Filedata)
SELECT
'your-phone-linging-yo-phone-lingin-funny-asian-ringtones-128-made-with-v-62126.mp3',
'audio/mp3',
BulkColumn
FROM OPENROWSET(BULK 'D:\SQL -audio,vedio\your-phone-linging-yo-phone-lingin-funny-asian-ringtones-128-made-with-v-62126.mp3',
SINGLE_BLOB) AS AudioData;
INSERT INTO datastore (Filename, Filetype, Filedata)
SELECT
'0405 (2).MP3.mp3',
'audio/mp3',
BulkColumn
FROM OPENROWSET(BULK 'D:\SQL -audio,vedio\0405 (2).MP3.mp3',
SINGLE_BLOB) AS AudioData;
INSERT INTO datastore (Filename, Filetype, Filedata)
SELECT
'Jana-Gana-Mana-National-Anthem-Original.mp3',
'audio/mp3',
BulkColumn
FROM OPENROWSET(BULK 'D:\SQL -audio,vedio\Jana-Gana-Mana-National-Anthem-Original.mp3',
SINGLE_BLOB) AS AudioData;
INSERT INTO datastore (Filename, Filetype, Filedata)
SELECT
'Morning Roll Call 2.mp3',
'audio/mp3',
BulkColumn
FROM OPENROWSET(BULK 'D:\SQL -audio,vedio\Morning Roll Call 2.mp3',
SINGLE_BLOB) AS AudioData;



INSERT INTO datastore (Filename, Filetype, Filedata)
SELECT
'6824184-uhd_3840_2160_30fps.mp4',
'vedio/mp4',
BulkColumn
FROM OPENROWSET(BULK 'D:\SQL -audio,vedio\6824184-uhd_3840_2160_30fps.mp4',
SINGLE_BLOB) AS VedioData;
INSERT INTO datastore (Filename, Filetype, Filedata)
SELECT
'7346135-uhd_2880_2160_25fps.mp4',
'vedio/mp4',
BulkColumn
FROM OPENROWSET(BULK 'D:\SQL -audio,vedio\7346135-uhd_2880_2160_25fps.mp4',
SINGLE_BLOB) AS VedioData;
INSERT INTO datastore (Filename, Filetype, Filedata)
SELECT
'11874887-hd_1634_1080_24fps.mp4',
'vedio/mp4',
BulkColumn
FROM OPENROWSET(BULK 'D:\SQL -audio,vedio\11874887-hd_1634_1080_24fps.mp4',
SINGLE_BLOB) AS VedioData;
INSERT INTO datastore (Filename, Filetype, Filedata)
SELECT
'14012924-uhd_3840_2160_24fps.mp4',
'vedio/mp4',
BulkColumn
FROM OPENROWSET(BULK 'D:\SQL -audio,vedio\14012924-uhd_3840_2160_24fps.mp4',
SINGLE_BLOB) AS VedioData;
INSERT INTO datastore (Filename, Filetype, Filedata)
SELECT
'16784127_3840_2160_24fps.mp4',
'vedio/mp4',
BulkColumn
FROM OPENROWSET(BULK 'D:\SQL -audio,vedio\16784127_3840_2160_24fps.mp4',
SINGLE_BLOB) AS VedioData;


SELECT FileID, Filename, Filetype,
DATALENGTH(FileData) AS FileSize
FROM datastore;