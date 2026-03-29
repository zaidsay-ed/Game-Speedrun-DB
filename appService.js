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

// Query 1 (INSERT)
// makes the most sense for this to be inserting a speedrun given the website
// could also be review, but speedrun just feels right

// Query 2 (UPDATE)
// probably makes the most sense for a user or review to be updated
// being an IsA makes it kind of interesting, but I'm pretty confident to change the IsA situation in our current architecture, it would be another INSERT

// Query 3 (DELETE)
// delete could really apply to anything, but Game seems like the most interesting cascade

// Query 4 (SELECTION)
// this'll probably be for speedruns, given that there's simply the most unique attributes to filter on 

// Query 5 (PROJECTION)
// this'll probably be for games, given that it has multiple columns a user could reasonably be assumed to want to reorder

// Query 6 (JOIN)
// many options here, speedruns + websiteusers probably makes the most sense (find the name of every speedrunner who runs this game)

// Hard-coded Queries
// Query 7 (Aggregation with GROUP BY)
// grouping Review by gameName to get average rating, highest rating, lowest rating, and review count

// Query 8 (Aggregation with HAVING)
// grouping Speedrun by gameName, filtering with HAVING COUNT(*) > 1 on verified runs only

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




async function initiateDemotable() {
    return await withOracleDB(async (connection) => {
        try {
            await connection.execute(`DROP TABLE DEMOTABLE`);
        } catch(err) {
            console.log('Table might not exist, proceeding to create...');
        }

        const result = await connection.execute(`
            CREATE TABLE DEMOTABLE (
                id NUMBER PRIMARY KEY,
                name VARCHAR2(20)
            )
        `);
        return true;
    }).catch(() => {
        return false;
    });
}

async function insertDemotable(id, name) {
    return await withOracleDB(async (connection) => {
        const result = await connection.execute(
            `INSERT INTO DEMOTABLE (id, name) VALUES (:id, :name)`,
            [id, name],
            { autoCommit: true }
        );

        return result.rowsAffected && result.rowsAffected > 0;
    }).catch(() => {
        return false;
    });
}

async function updateNameDemotable(oldName, newName) {
    return await withOracleDB(async (connection) => {
        const result = await connection.execute(
            `UPDATE DEMOTABLE SET name=:newName where name=:oldName`,
            [newName, oldName],
            { autoCommit: true }
        );

        return result.rowsAffected && result.rowsAffected > 0;
    }).catch(() => {
        return false;
    });
}

async function countDemotable() {
    return await withOracleDB(async (connection) => {
        const result = await connection.execute('SELECT Count(*) FROM DEMOTABLE');
        return result.rows[0][0];
    }).catch(() => {
        return -1;
    });
}

module.exports = {
    testOracleConnection,
    fetchAllGamesFromDB,
    fetchAllWebsiteUsersFromDB,
    fetchAllSpeedrunsFromDB,
    initiateDemotable, 
    insertDemotable, 
    updateNameDemotable, 
    countDemotable
};