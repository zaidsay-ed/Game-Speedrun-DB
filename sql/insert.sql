Insert into Franchise values ('The Legend of Zelda', 'Active', 'https://www.igdb.com/franchises/the-legend-of-zelda', 'Nintendo', 1986);
Insert into Franchise values ('Super Mario', 'Active', 'https://www.igdb.com/franchises/super-mario', 'Nintendo', 1985);
Insert into Franchise values ('Call of Duty', 'Active', 'https://www.igdb.com/franchises/call-of-duty', 'Activision', 2003);

INSERT INTO ESRB VALUES ('E', 6, 'Everyone');
INSERT INTO ESRB VALUES ('E10+', 10, 'Everyone 10 and older');
INSERT INTO ESRB VALUES ('M', 17, 'Mature 17+');

INSERT INTO Manufacturer VALUES ('Nintendo', 1889);
INSERT INTO Manufacturer VALUES ('Sony', 1946);
INSERT INTO Manufacturer VALUES ('Microsoft', 1975);

INSERT INTO PlatformConsole VALUES (1, 'Nintendo 64', 'Home Console', 'Nintendo');
INSERT INTO PlatformConsole VALUES (2, 'GameCube', 'Home Console', 'Nintendo');
INSERT INTO PlatformConsole VALUES (3, 'Xbox 360', 'Home Console', 'Microsoft');
INSERT INTO PlatformConsole VALUES (4, 'PlayStation 2', 'Home Console', 'Sony');

INSERT INTO VersionInfo VALUES ('1.0', DATE '1998-11-21');
INSERT INTO VersionInfo VALUES ('1.1', DATE '1999-01-01');
INSERT INTO VersionInfo VALUES ('1.0-COD4', DATE '2007-11-05');

INSERT INTO WebsiteUser VALUES (1, 'Canada', 'RunnerGuy', 'runner1@example.com', DATE '2022-01-10');
INSERT INTO WebsiteUser VALUES (2, 'USA', 'SpeedQueen', 'speedqueen@example.com', DATE '2021-06-05');
INSERT INTO WebsiteUser VALUES (3, 'UK', 'ModMaster', 'modmaster@example.com', DATE '2020-03-12');

INSERT INTO Speedrunner VALUES (1);
INSERT INTO Speedrunner VALUES (2);

INSERT INTO Moderator VALUES (3);

Insert into Game values ('The Legend of Zelda: Ocarina of Time', DATE '1998-11-21', 'Action-adventure', 'Nintendo', 'The Legend of Zelda', 'E10+');
Insert into Game values ('Super Mario 64', DATE '1996-06-23', 'Platformer', 'Nintendo', 'Super Mario', 'E');
Insert into Game values ('Call of Duty 4: Modern Warfare', DATE '2007-11-05', 'First-person shooter', 'Infinity Ward', 'Call of Duty', 'M');

INSERT INTO SpeedrunCategory VALUES ('Super Mario 64', DATE '1996-06-23', 'Any%', 'Community', 'Beat the game as fast as possible', '1.0');
INSERT INTO SpeedrunCategory VALUES ('The Legend of Zelda: Ocarina of Time', DATE '1998-11-21', 'Any%', 'Community', 'Fastest completion', '1.0');
INSERT INTO SpeedrunCategory VALUES ('Call of Duty 4: Modern Warfare', DATE '2007-11-05', 'Campaign Any%', 'Community', 'Fastest campaign completion', '1.0-COD4');

INSERT INTO Speedrun VALUES (1, 3600, DATE '2023-02-10', 'Y', 1, 'Any%', 'Super Mario 64', DATE '1996-06-23', 1);
INSERT INTO Speedrun VALUES (2, 5400, DATE '2023-05-20', 'Y', 2, 'Any%', 'The Legend of Zelda: Ocarina of Time', DATE '1998-11-21', 1);

INSERT INTO Evidence VALUES (1, 'https://youtube.com/run1', 'Full run video', DATE '2023-02-10', 1);
INSERT INTO Evidence VALUES (2, 'https://youtube.com/run2', 'Verified gameplay recording', DATE '2023-05-20', 2);

INSERT INTO OfficiallyReleasedOn VALUES ('Super Mario 64', DATE '1996-06-23', 1);
INSERT INTO OfficiallyReleasedOn VALUES ('The Legend of Zelda: Ocarina of Time', DATE '1998-11-21', 1);
INSERT INTO OfficiallyReleasedOn VALUES ('Call of Duty 4: Modern Warfare', DATE '2007-11-05', 3);

INSERT INTO Review VALUES (1, 'Amazing classic platformer', 10, DATE '2023-01-01', 1, 'Super Mario 64', DATE '1996-06-23');
INSERT INTO Review VALUES (2, 'One of the best games ever made', 10, DATE '2023-01-02', 2, 'The Legend of Zelda: Ocarina of Time', DATE '1998-11-21');

INSERT INTO Oversees VALUES (3, 'Super Mario 64', DATE '1996-06-23');
INSERT INTO Oversees VALUES (3, 'The Legend of Zelda: Ocarina of Time', DATE '1998-11-21');

INSERT INTO Audits VALUES (3, 1);
INSERT INTO Audits VALUES (3, 2);