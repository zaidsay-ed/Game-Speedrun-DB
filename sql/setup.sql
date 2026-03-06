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

--  Manufacturer ON DELETE is SET NULL because we don’t want a deleted manufacturer to delete all the information about consoles.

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

--  WebsiteUser ON DELETE is CASCADE because this represents an IsA relationship and it’s the only attribute on Speedrunner, so there’s no sense in setting it to null anyways.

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
    name VARCHAR(30), 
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

Insert into Game values ('The Legend of Zelda: Ocarina of Time', '1998-11-21', 'Action-adventure', 'Nintendo', 'The Legend of Zelda', 'E10+');
Insert into Game values ('Super Mario 64', '1996-06-23', 'Platformer', 'Nintendo', 'Super Mario', 'E');
Insert into Game values ('Call of Duty 4: Modern Warfare', '2007-11-05', 'First-person shooter', 'Infinity Ward', 'Call of Duty', 'M');
--  Franchise ON DELETE is SET NULL because we don’t necessarily want to remove every single game in the franchise from the website whenever the franchise data is removed.
--  ESRB ON DELETE is SET NULL because we don’t necessarily want to remove every single game in with a certain esrb rating from the website whenever the we remove/replace the esrb ratings


CREATE TABLE SpeedrunCategory ( 
    gameName VARCHAR(30) NOT NULL, 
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
    gameName VARCHAR(30) NOT NULL, 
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
    gameName VARCHAR(30),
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

--  This represents a many-to-many relationship, so there’s no point maintaining the rows representing relationships to removed Games or Platforms.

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

--  There’s no point storing evidence for speedruns that no longer exist as there would be no way to view them and no purpose either. Thus CASCADE.


CREATE TABLE Review (
    reviewID INTEGER PRIMARY KEY,
    reviewText VARCHAR(500),
    rating INTEGER,
    reviewTime DATE,
    authorID INTEGER NOT NULL,
    gameName VARCHAR(30) NOT NULL,
    gameReleaseDate DATE NOT NULL,
    FOREIGN KEY (authorID) REFERENCES WebsiteUser(userID)
        ON DELETE CASCADE,
    --  ON UPDATE CASCADE,
    FOREIGN KEY (gameName, gameReleaseDate) REFERENCES 
    Game(name, releaseDate)
        ON DELETE CASCADE
    --  ON UPDATE CASCADE
);

--  If the author deletes their account we cascade for privacy, and if the game the review is for gets removed, there’s no longer enough context for the review to make sense, so we also cascade.

CREATE TABLE Oversees (
    userID INTEGER, 
    gameName VARCHAR(30), 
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

--  This represents a many-to-many relationship, so as above, there’s no point maintaining the rows representing relationships to removed Moderators or Games.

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

--  This represents a many-to-many relationship, so as above, there’s no point maintaining the rows representing relationships to removed Moderators or Evidence.


