CREATE TABLE Franchise (
    name VARCHAR(30) PRIMARY KEY, 
    activeStatus VARCHAR(10), 
    igdbPage VARCHAR(150) UNIQUE, 
    foundingDeveloper VARCHAR(30), 
    startYear INTEGER NOT NULL
);

CREATE TABLE ESRB (
    esrbRating VARCHAR(10) PRIMARY KEY, 
    esrbMinAge INTEGER, 
    esrbDescription VARCHAR(100)
);

CREATE TABLE Manufacturer (
    manufacturer VARCHAR(30) PRIMARY KEY, 
    manufacturerFoundingYear INTEGER NOT NULL
);

CREATE TABLE PlatformConsole (
    platformID INTEGER PRIMARY KEY, 
    name VARCHAR(30) NOT NULL,  
    type VARCHAR(30), 
    manufacturer VARCHAR(30), 
    FOREIGN KEY (manufacturer) REFERENCES Manufacturer(manufacturer)
        ON DELETE SET NULL
    -- ON UPDATE CASCADE
);

CREATE TABLE WebsiteUser (
    userID INTEGER PRIMARY KEY,  
    country VARCHAR(30), 
    displayName VARCHAR(30), 
    email VARCHAR(50) UNIQUE, 
    joinDate DATE
);

CREATE TABLE Speedrunner ( 
    userID INTEGER PRIMARY KEY, 
    FOREIGN KEY (userID) REFERENCES 
    WebsiteUser(userID)
        ON DELETE CASCADE
--  ON UPDATE CASCADE
);

CREATE TABLE Moderator ( 
    userID INTEGER PRIMARY KEY, 
    FOREIGN KEY (userID) REFERENCES
        WebsiteUser(userID)
        ON DELETE CASCADE
--  ON UPDATE CASCADE
);

CREATE TABLE VersionInfo ( 
    version VARCHAR(10) PRIMARY KEY, 
    versionDate DATE
);

CREATE TABLE Game (
    name VARCHAR(100), 
    releaseDate DATE,  
    genre VARCHAR(30), 
    developer VARCHAR(30), 
    franchiseName VARCHAR(30), 
    esrbRating VARCHAR(10), 
    PRIMARY KEY (name, releaseDate), 
    FOREIGN KEY (franchiseName) REFERENCES 
    Franchise(name) 
        ON DELETE SET NULL,
    --  ON UPDATE CASCADE,
    FOREIGN KEY (esrbRating) REFERENCES 
    ESRB(esrbRating)
        ON DELETE SET NULL
    --  ON UPDATE CASCADE
);

CREATE TABLE SpeedrunCategory ( 
    gameName VARCHAR(100) NOT NULL, 
    gameReleaseDate DATE NOT NULL, 
    name VARCHAR(30) NOT NULL, 
    creator VARCHAR(30), 
    rules VARCHAR(500), 
    version VARCHAR(10), 
    PRIMARY KEY (gameName, gameReleaseDate, name), 
    FOREIGN KEY (gameName, gameReleaseDate) REFERENCES 
    Game(name, releaseDate)
        ON DELETE CASCADE,
    --  ON UPDATE CASCADE,
    FOREIGN KEY (Version) REFERENCES 
    VersionInfo(version)
        ON DELETE SET NULL
    --  ON UPDATE CASCADE
);

CREATE TABLE Speedrun (
    runID INTEGER PRIMARY KEY,  
    time INTEGER, 
    submissionDate DATE, 
    verified CHAR(1), 
    userID INTEGER NOT NULL, 
    categoryName VARCHAR(30) NOT NULL, 
    gameName VARCHAR(100) NOT NULL, 
    gameReleaseDate DATE NOT NULL, 
    platformID INTEGER, 
    FOREIGN KEY (userID) REFERENCES 
    Speedrunner(userID)
        ON DELETE CASCADE,
        --  ON UPDATE CASCADE,
    FOREIGN KEY (gameName, gameReleaseDate, categoryName) REFERENCES 
    SpeedrunCategory(gameName, gameReleaseDate, name)
        ON DELETE CASCADE,
        --  ON UPDATE CASCADE,
    FOREIGN KEY (platformID) REFERENCES 
    PlatformConsole(platformID)
        ON DELETE SET NULL
    --  ON UPDATE CASCADE
);

CREATE TABLE OfficiallyReleasedOn (
    gameName VARCHAR(100),
    gameReleaseDate DATE, 
    platformID INTEGER, 
    PRIMARY KEY (gameName, gameReleaseDate, platformID), 
    FOREIGN KEY (gameName, gameReleaseDate) REFERENCES 
    Game(name, releaseDate)
        ON DELETE CASCADE,
    --  ON UPDATE CASCADE,
    FOREIGN KEY (platformID) REFERENCES 
    PlatformConsole(platformID)
        ON DELETE CASCADE
    --  ON UPDATE CASCADE
);

CREATE TABLE Evidence (
    evidenceID INTEGER PRIMARY KEY,  
    URL VARCHAR(150) UNIQUE, 
    description VARCHAR(300), 
    uploadDate DATE, 
    runID INTEGER NOT NULL, 
    FOREIGN KEY (runID) REFERENCES 
    Speedrun(runID)
        ON DELETE CASCADE
    --  ON UPDATE CASCADE
);

CREATE TABLE Review (
    reviewID INTEGER PRIMARY KEY,
    reviewText VARCHAR(500),
    rating INTEGER,
    reviewTime DATE,
    authorID INTEGER NOT NULL,
    gameName VARCHAR(100) NOT NULL,
    gameReleaseDate DATE NOT NULL,
    FOREIGN KEY (authorID) REFERENCES WebsiteUser(userID)
        ON DELETE CASCADE,
    --  ON UPDATE CASCADE,
    FOREIGN KEY (gameName, gameReleaseDate) REFERENCES 
    Game(name, releaseDate)
        ON DELETE CASCADE
    --  ON UPDATE CASCADE
);

CREATE TABLE Oversees (
    userID INTEGER, 
    gameName VARCHAR(100), 
    gameReleaseDate DATE, 
    PRIMARY KEY (userID, gameName, gameReleaseDate), 
    FOREIGN KEY (userID) REFERENCES Moderator(userID)
        ON DELETE CASCADE,
    --  ON UPDATE CASCADE,
    FOREIGN KEY (gameName, gameReleaseDate) REFERENCES 
    Game(name, releaseDate)
        ON DELETE CASCADE
    --  ON UPDATE CASCADE
);

CREATE TABLE Audits (
    userID INTEGER, 
    evidenceID INTEGER, 
    PRIMARY KEY (userID, evidenceID), 
    FOREIGN KEY (userID) REFERENCES Moderator(userID)
        ON DELETE CASCADE,
    --  ON UPDATE CASCADE,
    FOREIGN KEY (evidenceID) REFERENCES Evidence(evidenceID)
        ON DELETE CASCADE
    --  ON UPDATE CASCADE
);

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
INSERT INTO PlatformConsole VALUES (6, 'Nintendo Switch', 'Home Console', 'Nintendo');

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
INSERT INTO WebsiteUser VALUES (12, 'France', 'minaflash', 'mina@example.com', DATE '2024-05-02');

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
INSERT INTO SpeedrunCategory VALUES ('Super Mario 64', DATE '1996-06-23', 'Mario%', 'Community', 'Reach the secret Mario room as fast as possible', '1.0');
INSERT INTO SpeedrunCategory VALUES ('Super Mario 64', DATE '1996-06-23', 'Glitchless%', 'Community', 'Beat the game as fast as possible (with no glitches)', '1.0');
INSERT INTO SpeedrunCategory VALUES ('The Legend of Zelda: Ocarina of Time', DATE '1998-11-21', 'Any%', 'Community', 'Fastest completion', '1.0');
INSERT INTO SpeedrunCategory VALUES ('Call of Duty 4: Modern Warfare', DATE '2007-11-05', 'Campaign Any%', 'Community', 'Fastest campaign completion', '1.0-COD4');
INSERT INTO SpeedrunCategory VALUES ('Halo: Combat Evolved', DATE '2001-11-15', 'Any%', 'Community', 'Fastest campaign completion', '1.0');
INSERT INTO SpeedrunCategory VALUES ('Halo: Combat Evolved', DATE '2001-11-15', 'Masterchief%', 'Community', 'Fastest campaign completion of all missions', '1.0');
INSERT INTO SpeedrunCategory VALUES ('Final Fantasy VII', DATE '1997-01-31', 'Any%', 'Community', 'Fastest story completion', '1.0');

INSERT INTO Speedrun VALUES (1, 3600, DATE '2023-02-10', 'Y', 1, 'Any%', 'Super Mario 64', DATE '1996-06-23', 1);
INSERT INTO Speedrun VALUES (2, 5400, DATE '2023-05-20', 'Y', 2, 'Any%', 'The Legend of Zelda: Ocarina of Time', DATE '1998-11-21', 1);
INSERT INTO Speedrun VALUES (3, 7200, DATE '2023-06-15', 'Y', 4, 'Any%', 'Halo: Combat Evolved', DATE '2001-11-15', 3);
INSERT INTO Speedrun VALUES (4, 14400, DATE '2023-07-10', 'N', 5, 'Any%', 'Final Fantasy VII', DATE '1997-01-31', 4);
INSERT INTO Speedrun VALUES (5, 3500, DATE '2023-08-01', 'Y', 1, 'Any%', 'Super Mario 64', DATE '1996-06-23', 2);
INSERT INTO Speedrun VALUES (6, 5100, DATE '2023-09-01', 'Y', 2, 'Any%', 'The Legend of Zelda: Ocarina of Time', DATE '1998-11-21', 1);
INSERT INTO Speedrun VALUES (7, 4900, DATE '2023-09-15', 'Y', 4, 'Any%', 'The Legend of Zelda: Ocarina of Time', DATE '1998-11-21', 1);
INSERT INTO Speedrun VALUES (8, 13500, DATE '2023-10-10', 'Y', 5, 'Any%', 'Final Fantasy VII', DATE '1997-01-31', 4);
INSERT INTO Speedrun VALUES (9, 12900, DATE '2023-10-20', 'Y', 6, 'Any%', 'Final Fantasy VII', DATE '1997-01-31', 4);
INSERT INTO Speedrun VALUES (10, 12900, DATE '2023-10-24', 'Y', 1, 'Any%', 'Final Fantasy VII', DATE '1997-01-31', 4);
INSERT INTO Speedrun VALUES (11, 1200, DATE '2024-10-24', 'Y', 1, 'Mario%', 'Super Mario 64', DATE '1996-06-23', 1);

INSERT INTO Evidence VALUES (1, 'https://youtube.com/run1', 'Full run video', DATE '2023-02-10', 1);
INSERT INTO Evidence VALUES (2, 'https://youtube.com/run2', 'Verified gameplay recording', DATE '2023-05-20', 2);
INSERT INTO Evidence VALUES (3, 'https://youtube.com/run3', 'Campaign run video', DATE '2023-06-15', 3);
INSERT INTO Evidence VALUES (4, 'https://youtube.com/run4', 'Full gameplay recording', DATE '2023-07-10', 4);
INSERT INTO Evidence VALUES (5, 'https://youtube.com/run5', 'Verified speedrun', DATE '2023-08-01', 5);
INSERT INTO Evidence VALUES (6, 'https://youtube.com/run6', 'OoT second run', DATE '2023-09-01', 6);
INSERT INTO Evidence VALUES (7, 'https://youtube.com/run7', 'OoT third run', DATE '2023-09-15', 7);
INSERT INTO Evidence VALUES (8, 'https://youtube.com/run8', 'FF7 second run', DATE '2023-10-01', 8);
INSERT INTO Evidence VALUES (9, 'https://youtube.com/run9', 'FF7 third run', DATE '2023-10-10', 9);
INSERT INTO Evidence VALUES (10, 'https://youtube.com/run10', 'FF7 fourth run', DATE '2023-10-20', 10);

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
INSERT INTO Review VALUES (6, 'Great campaign pacing and memorable missions', 9,DATE '2023-03-10', 2, 'Call of Duty 4: Modern Warfare', DATE '2007-11-05');
INSERT INTO Review VALUES (7, 'Classic shooter, but some missions feel dated now', 7, DATE '2023-03-12', 6, 'Call of Duty 4: Modern Warfare', DATE '2007-11-05');

INSERT INTO Oversees VALUES (3, 'Super Mario 64', DATE '1996-06-23');
INSERT INTO Oversees VALUES (3, 'The Legend of Zelda: Ocarina of Time', DATE '1998-11-21');
INSERT INTO Oversees VALUES (3, 'Halo: Combat Evolved', DATE '2001-11-15');
INSERT INTO Oversees VALUES (3, 'Final Fantasy VII', DATE '1997-01-31');
INSERT INTO Oversees VALUES (3, 'Call of Duty 4: Modern Warfare', DATE '2007-11-05');
INSERT INTO Oversees VALUES (7, 'The Legend of Zelda: Ocarina of Time', DATE '1998-11-21');
INSERT INTO Oversees VALUES (7, 'Halo: Combat Evolved', DATE '2001-11-15');
INSERT INTO Oversees VALUES (8, 'Halo: Combat Evolved', DATE '2001-11-15');
INSERT INTO Oversees VALUES (8, 'Call of Duty 4: Modern Warfare', DATE '2007-11-05');
INSERT INTO Oversees VALUES (9, 'Final Fantasy VII', DATE '1997-01-31');
INSERT INTO Oversees VALUES (10, 'Call of Duty 4: Modern Warfare', DATE '2007-11-05');

INSERT INTO Audits VALUES (3, 1);
INSERT INTO Audits VALUES (7, 2);
INSERT INTO Audits VALUES (8, 3);
INSERT INTO Audits VALUES (9, 4);
INSERT INTO Audits VALUES (10, 5);
