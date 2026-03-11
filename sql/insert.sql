Insert into Franchise values ('The Legend of Zelda', 'Active', 'https://www.igdb.com/franchises/the-legend-of-zelda', 'Nintendo', 1986);
Insert into Franchise values ('Super Mario', 'Active', 'https://www.igdb.com/franchises/super-mario', 'Nintendo', 1985);
Insert into Franchise values ('Call of Duty', 'Active', 'https://www.igdb.com/franchises/call-of-duty', 'Activision', 2003);
Insert into Franchise values ('Halo', 'Active', 'https://www.igdb.com/franchises/halo', 'Microsoft', 2001);
Insert into Franchise values ('Final Fantasy', 'Active', 'https://www.igdb.com/franchises/final-fantasy', 'Square Enix', 1987);

INSERT INTO ESRB VALUES ('E', 6, 'Everyone');
INSERT INTO ESRB VALUES ('E10+', 10, 'Everyone 10 and older');
INSERT INTO ESRB VALUES ('M', 17, 'Mature 17+');
INSERT INTO ESRB VALUES ('T', 13, 'Teen');
INSERT INTO ESRB VALUES ('AO', 18, 'Adults Only');

INSERT INTO Manufacturer VALUES ('Nintendo', 1889);
INSERT INTO Manufacturer VALUES ('Sony', 1946);
INSERT INTO Manufacturer VALUES ('Microsoft', 1975);
INSERT INTO Manufacturer VALUES ('Sega', 1960);
INSERT INTO Manufacturer VALUES ('Atari', 1972);

INSERT INTO PlatformConsole VALUES (1, 'Nintendo 64', 'Home Console', 'Nintendo');
INSERT INTO PlatformConsole VALUES (2, 'GameCube', 'Home Console', 'Nintendo');
INSERT INTO PlatformConsole VALUES (3, 'Xbox 360', 'Home Console', 'Microsoft');
INSERT INTO PlatformConsole VALUES (4, 'PlayStation 2', 'Home Console', 'Sony');
INSERT INTO PlatformConsole VALUES (5, 'PlayStation 5', 'Home Console', 'Sony');

INSERT INTO VersionInfo VALUES ('1.0', DATE '1998-11-21');
INSERT INTO VersionInfo VALUES ('1.1', DATE '1999-01-01');
INSERT INTO VersionInfo VALUES ('1.0-COD4', DATE '2007-11-05');
INSERT INTO VersionInfo VALUES ('1.0-SM64', DATE '1996-06-23');
INSERT INTO VersionInfo VALUES ('1.2', DATE '2000-01-01');

INSERT INTO WebsiteUser VALUES (1, 'Canada', 'RunnerGuy', 'runner1@example.com', DATE '2022-01-10');
INSERT INTO WebsiteUser VALUES (2, 'USA', 'SpeedQueen', 'speedqueen@example.com', DATE '2021-06-05');
INSERT INTO WebsiteUser VALUES (3, 'UK', 'ModMaster', 'modmaster@example.com', DATE '2020-03-12');
INSERT INTO WebsiteUser VALUES (4, 'Germany', 'RetroPlayer', 'retro@example.com', DATE '2023-02-15');
INSERT INTO WebsiteUser VALUES (5, 'Japan', 'GlitchHunter', 'glitch@example.com', DATE '2023-04-20');
INSERT INTO WebsiteUser VALUES (6, 'Canada', 'RunnerGuy2', 'runner2@example.com', DATE '2022-01-11');
INSERT INTO WebsiteUser VALUES (7, 'USA', 'SpeedQueen2', 'speedqueen2@example.com', DATE '2021-06-06');
INSERT INTO WebsiteUser VALUES (8, 'UK', 'ModMaster2', 'modmaster2@example.com', DATE '2020-03-13');
INSERT INTO WebsiteUser VALUES (9, 'Germany', 'RetroPlayer2', 'retro2@example.com', DATE '2023-02-16');
INSERT INTO WebsiteUser VALUES (10, 'Japan', 'GlitchHunter2', 'glitch2@example.com', DATE '2023-04-21');
INSERT INTO WebsiteUser VALUES (11, 'Japan', 'boringguy', 'boring@guy.com', DATE '2024-04-21');

INSERT INTO Speedrunner VALUES (1);
INSERT INTO Speedrunner VALUES (2);
INSERT INTO Speedrunner VALUES (4);
INSERT INTO Speedrunner VALUES (5);
INSERT INTO Speedrunner VALUES (6);

INSERT INTO Moderator VALUES (3);
INSERT INTO Moderator VALUES (7);
INSERT INTO Moderator VALUES (8);
INSERT INTO Moderator VALUES (9);




INSERT INTO Moderator VALUES (10);





Insert into Game values ('The Legend of Zelda: Ocarina of Time', DATE '1998-11-21', 'Action-adventure', 'Nintendo', 'The Legend of Zelda', 'E10+');
Insert into Game values ('Super Mario 64', DATE '1996-06-23', 'Platformer', 'Nintendo', 'Super Mario', 'E');
Insert into Game values ('Call of Duty 4: Modern Warfare', DATE '2007-11-05', 'First-person shooter', 'Infinity Ward', 'Call of Duty', 'M');
Insert into Game values ('Halo: Combat Evolved', DATE '2001-11-15', 'First-person shooter', 'Bungie', 'Halo', 'M');
Insert into Game values ('Final Fantasy VII', DATE '1997-01-31', 'RPG', 'Square', 'Final Fantasy', 'T');

INSERT INTO SpeedrunCategory VALUES ('Super Mario 64', DATE '1996-06-23', 'Any%', 'Community', 'Beat the game as fast as possible', '1.0');
INSERT INTO SpeedrunCategory VALUES ('The Legend of Zelda: Ocarina of Time', DATE '1998-11-21', 'Any%', 'Community', 'Fastest completion', '1.0');
INSERT INTO SpeedrunCategory VALUES ('Call of Duty 4: Modern Warfare', DATE '2007-11-05', 'Campaign Any%', 'Community', 'Fastest campaign completion', '1.0-COD4');
INSERT INTO SpeedrunCategory VALUES ('Halo: Combat Evolved', DATE '2001-11-15', 'Any%', 'Community', 'Fastest campaign completion', '1.0');
INSERT INTO SpeedrunCategory VALUES ('Final Fantasy VII', DATE '1997-01-31', 'Any%', 'Community', 'Fastest story completion', '1.0');

INSERT INTO Speedrun VALUES (1, 3600, DATE '2023-02-10', 'Y', 1, 'Any%', 'Super Mario 64', DATE '1996-06-23', 1);
INSERT INTO Speedrun VALUES (2, 5400, DATE '2023-05-20', 'Y', 2, 'Any%', 'The Legend of Zelda: Ocarina of Time', DATE '1998-11-21', 1);
INSERT INTO Speedrun VALUES (3, 7200, DATE '2023-06-15', 'Y', 4, 'Any%', 'Halo: Combat Evolved', DATE '2001-11-15', 3);
INSERT INTO Speedrun VALUES (4, 14400, DATE '2023-07-10', 'N', 5, 'Any%', 'Final Fantasy VII', DATE '1997-01-31', 4);
INSERT INTO Speedrun VALUES (5, 3500, DATE '2023-08-01', 'Y', 1, 'Any%', 'Super Mario 64', DATE '1996-06-23', 2);

INSERT INTO Evidence VALUES (1, 'https://youtube.com/run1', 'Full run video', DATE '2023-02-10', 1);
INSERT INTO Evidence VALUES (2, 'https://youtube.com/run2', 'Verified gameplay recording', DATE '2023-05-20', 2);
INSERT INTO Evidence VALUES (3, 'https://youtube.com/run3', 'Campaign run video', DATE '2023-06-15', 3);
INSERT INTO Evidence VALUES (4, 'https://youtube.com/run4', 'Full gameplay recording', DATE '2023-07-10', 4);
INSERT INTO Evidence VALUES (5, 'https://youtube.com/run5', 'Verified speedrun', DATE '2023-08-01', 5);

INSERT INTO OfficiallyReleasedOn VALUES ('Super Mario 64', DATE '1996-06-23', 1);
INSERT INTO OfficiallyReleasedOn VALUES ('The Legend of Zelda: Ocarina of Time', DATE '1998-11-21', 1);
INSERT INTO OfficiallyReleasedOn VALUES ('Call of Duty 4: Modern Warfare', DATE '2007-11-05', 3);
INSERT INTO OfficiallyReleasedOn VALUES ('Halo: Combat Evolved', DATE '2001-11-15', 3);
INSERT INTO OfficiallyReleasedOn VALUES ('Final Fantasy VII', DATE '1997-01-31', 4);

INSERT INTO Review VALUES (1, 'Amazing classic platformer', 10, DATE '2023-01-01', 1, 'Super Mario 64', DATE '1996-06-23');
INSERT INTO Review VALUES (2, 'One of the best games ever made', 10, DATE '2023-01-02', 2, 'The Legend of Zelda: Ocarina of Time', DATE '1998-11-21');
INSERT INTO Review VALUES (3, 'Legendary FPS campaign', 9, DATE '2023-02-01', 4, 'Halo: Combat Evolved', DATE '2001-11-15');
INSERT INTO Review VALUES (4, 'Classic RPG masterpiece', 10, DATE '2023-02-05', 5, 'Final Fantasy VII', DATE '1997-01-31');
INSERT INTO Review VALUES (5, 'Still fun to replay', 8, DATE '2023-03-01', 1, 'Super Mario 64', DATE '1996-06-23');

INSERT INTO Oversees VALUES (3, 'Super Mario 64', DATE '1996-06-23');
INSERT INTO Oversees VALUES (7, 'The Legend of Zelda: Ocarina of Time', DATE '1998-11-21');
INSERT INTO Oversees VALUES (8, 'Halo: Combat Evolved', DATE '2001-11-15');
INSERT INTO Oversees VALUES (9, 'Final Fantasy VII', DATE '1997-01-31');
INSERT INTO Oversees VALUES (10, 'Call of Duty 4: Modern Warfare', DATE '2007-11-05');

INSERT INTO Audits VALUES (3, 1);
INSERT INTO Audits VALUES (7, 2);
INSERT INTO Audits VALUES (8, 3);
INSERT INTO Audits VALUES (9, 4);
INSERT INTO Audits VALUES (10, 5);