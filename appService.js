const oracledb = require('oracledb');
const loadEnvFile = require('./utils/envUtil');

const envVariables = loadEnvFile('./.env');

// Database configuration setup. Ensure your .env file has the required database credentials.
const dbConfig = {
    user: envVariables.ORACLE_USER,
    password: envVariables.ORACLE_PASS,
    connectString: `${envVariables.ORACLE_HOST}:${envVariables.ORACLE_PORT}/${envVariables.ORACLE_DBNAME}`,
    poolMin: 1,
    poolMax: 3,
    poolIncrement: 1,
    poolTimeout: 60
};

// initialize connection pool
async function initializeConnectionPool() {
    try {
        await oracledb.createPool(dbConfig);
        console.log('Connection pool started');
    } catch (err) {
        console.error('Initialization error: ' + err.message);
    }
}

async function closePoolAndExit() {
    console.log('\nTerminating');
    try {
        await oracledb.getPool().close(10); // 10 seconds grace period for connections to finish
        console.log('Pool closed');
        process.exit(0);
    } catch (err) {
        console.error(err.message);
        process.exit(1);
    }
}

initializeConnectionPool();

process
    .once('SIGTERM', closePoolAndExit)
    .once('SIGINT', closePoolAndExit);


// ----------------------------------------------------------
// Wrapper to manage OracleDB actions, simplifying connection handling.
async function withOracleDB(action) {
    let connection;
    try {
        connection = await oracledb.getConnection(); // Gets a connection from the default pool 
        return await action(connection);
    } catch (err) {
        console.error(err);
        throw err;
    } finally {
        if (connection) {
            try {
                await connection.close();
            } catch (err) {
                console.error(err);
            }
        }
    }
}


// ----------------------------------------------------------
// Core functions for database operations
// Modify these functions, especially the SQL queries, based on your project's requirements and design.
async function testOracleConnection() {
    return await withOracleDB(async (connection) => {
        return true;
    }).catch(() => {
        return false;
    });
}

async function fetchAllGamesFromDB() {
    return await withOracleDB(async (connection) => {
        const result = await connection.execute(
            `SELECT name, TO_CHAR(releaseDate,'YYYY-MM-DD'), genre, developer FROM Game ORDER BY name`
        );
        return result.rows;
    }).catch(() => {
        return [];
    });
}

async function fetchAllSpeedrunsFromDB() {
    return await withOracleDB(async (connection) => {
        const result = await connection.execute(
            `SELECT runID, gameName, categoryName, time, TO_CHAR(submissionDate,'YYYY-MM-DD'), verified, userID, platformID FROM Speedrun ORDER BY runID`
        );
        return result.rows;
    }).catch(() => {
        return [];
    });
}

async function fetchAllWebsiteUsersFromDB() {
    return await withOracleDB(async (connection) => {
        const result = await connection.execute(
            `SELECT userID, displayName, country, email, TO_CHAR(joinDate,'YYYY-MM-DD') FROM WebsiteUser ORDER BY userID`
        );
        return result.rows;
    }).catch(() => {
        return [];
    });
}

// afaik, the easiest way to avoid sanitization issues is to just present the user with a limited selection of valid options
// plus it makes it easier for the user to interface with the query
// for example, if their game/category isnt present in the database, its immediately obvious, rather than returning failure at submission time
async function getSubmissionFormData() {
    return await withOracleDB(async (connection) => {
        const [speedrunners, users, categories, platforms] = await Promise.all([
            connection.execute( // fetching the website users that are speedrunners? maybe there's a better way
                `SELECT wu.userID, wu.displayName
                FROM WebsiteUser wu
                WHERE wu.userID IN (SELECT userID FROM Speedrunner)
                ORDER BY wu.userID`
            ),
            connection.execute(
                `SELECT userID, displayName
                FROM WebsiteUser
                ORDER BY userID`
            ),
            connection.execute(
                `SELECT gameName, TO_CHAR(gameReleaseDate,'YYYY-MM-DD'), name 
                FROM SpeedrunCategory 
                ORDER BY gameName, name`
            ),
            connection.execute(
                `SELECT platformID, name
                FROM PlatformConsole 
                ORDER BY name`
            )
        ]);
        return {
            speedrunners: speedrunners.rows,
            users: users.rows,
            categories: categories.rows,
            platforms: platforms.rows
        }
    }).catch(() => {
        return [];
    });
}

// Query 1 (INSERT)
// Inserts a Speedrun
async function insertSpeedrun(time, userID, categoryName, gameName, gameReleaseDate, platformID, verified = false) {
    // realistically, verified should always be false on initial insertion until a mod reviews it, but for debug purposes, since there is no real moderation, it can be true.
    return await withOracleDB(async (connection) => {
        const result = await connection.execute(
            `INSERT INTO Speedrun (runID, time, submissionDate, verified, userID, categoryName, gameName, gameReleaseDate, platformID) 
            VALUES ((SELECT NVL(MAX(runID), 0) + 1 FROM Speedrun), :time, SYSDATE, :verified, :userID, :categoryName, :gameName, TO_DATE(:gameReleaseDate,'YYYY-MM-DD'), :platformID)`,
            [time, verified, userID, categoryName, gameName, gameReleaseDate, platformID],
            { autoCommit: true }
        );
        return { success: result.rowsAffected > 0 };
    }).catch((err) => ({ success: false, error: err.message }));
};

// Query 2 (UPDATE)
// Updates a WebsiteUser
async function updateWebsiteUser(userID, fields) {
    const allowedFields = ['country', 'displayName', 'email']; // fields that logically would change
    const clauses = [];
    const keys = [];

    for (const key of allowedFields) {
        if (fields[key] !== undefined && fields[key] !== '') {
            clauses.push(`${key} = :${key}`);
            keys.push(fields[key]);
        }
    }

    if (clauses.length === 0) return { success: false };
    keys.push(userID);

    return await withOracleDB(async (connection) => {
        const result = await connection.execute(
            `UPDATE WebsiteUser SET ${clauses.join(', ')} WHERE userID = :userID`,
            keys,
            { autoCommit: true }
        );
        return { success: result.rowsAffected > 0 };
    }).catch((err) => ({ success: false, error: err.message }));
}

// Query 3 (DELETE)
// Delete a Game

async function deleteGame(name, releaseDate) {
    return await withOracleDB(async (connection) => {
        const result = await connection.execute(
            `DELETE FROM Game
            WHERE name = :name AND releaseDate = TO_DATE(:releaseDate,'YYYY-MM-DD')`,
            { name, releaseDate },
            { autoCommit: true }
        );
        return { success: result.rowsAffected > 0 };
    }).catch((err) => ({ success: false, error: err.message }));
}

// Query 4 (SELECTION)
// this'll probably be for speedruns, given that there's simply the most unique attributes to filter on 

// Query 5 (PROJECTION)
// this'll probably be for games, given that it has multiple columns a user could reasonably be assumed to want to reorder

// Query 6 (JOIN)
// many options here, speedruns + websiteusers probably makes the most sense (find the name of every speedrunner who runs this game)

// Hard-coded Queries
// Query 7 (Aggregation with GROUP BY)
// grouping Review by gameName to get average rating, highest rating, lowest rating, and review count
async function showReviewStats() {
    return await withOracleDB(async (connection) => {
        const result = await connection.execute(
            `Select  GAMENAME, 
            Max(RATING) as maxRating,
            MIN(RATING) as minRating, 
            Count(REVIEWID) as reviewCount,
            AVG(RATING) as avgRating
            FROM REVIEW
            GROUP BY GAMENAME`
        );
        return result.rows;
    }).catch((err) => ({ success: false, error: err.message }));
}


// Query 8 (Aggregation with HAVING)
// grouping Speedrun by gameName, releaseDate and genre, filtering with HAVING COUNT(*) > 1 on verified runs only 
async function fetchVerifiedGames() {
    return await withOracleDB(async (connection) => {
        const result = await connection.execute(
            `SELECT GAMENAME, GENRE, GAMERELEASEDATE from SPEEDRUN
            JOIN GAME
                ON name = GAMENAME 
                AND RELEASEDATE = GAMERELEASEDATE
            WHERE VERIFIED = 'Y'
            GROUP BY GAMENAME, GENRE, GAMERELEASEDATE
            HAVING count(*) > 1`
        );

        return result.rows;
    }).catch((err) => ({ success: false, error: err.message }));
}

// Query 9 (Nested aggregation with GROUP BY)
// finds games whose total run count exceeds the average run count across all games

// Query 10 (Division)
// finds moderators who oversee every single game in the database

/* 
relations only touched tangentially by queries:
- evidence (cascade deleted with Speedrun in Q3)
- audits (cascade deleted with Moderator/Evidence in Q3)
- officiallyreleasedon (cascade deleted with Game in Q3)
- versioninfo (referenced by SpeedrunCategory, added for normalization exercise in M2)
- manufacturer (referenced by PlatformConsole, added for normalization exercise in M2)
*/

module.exports = {
    testOracleConnection,

    // show functions
    fetchAllGamesFromDB,
    fetchAllWebsiteUsersFromDB,
    fetchAllSpeedrunsFromDB,

    getSubmissionFormData,
    // query 1
    insertSpeedrun,
    // query 2
    updateWebsiteUser,
    // query 3
    deleteGame,

    //query 7
    showReviewStats,
    //query 8
    fetchVerifiedGames
};