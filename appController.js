const express = require('express');
const appService = require('./appService');

const router = express.Router();

// ----------------------------------------------------------
// API endpoints
// Modify or extend these routes based on your project's needs.
router.get('/check-db-connection', async (req, res) => {
    const isConnect = await appService.testOracleConnection();
    if (isConnect) {
        res.send('connected');
    } else {
        res.send('unable to connect');
    }
});

router.get('/games', async (req, res) => {
    const tableContent = await appService.fetchAllGamesFromDB();
    res.json({data: tableContent});
});

router.get('/speedruns', async (req, res) => {
    const tableContent = await appService.fetchAllSpeedrunsFromDB();
    res.json({data: tableContent});
});

router.get('/website-users', async (req, res) => {
    const tableContent = await appService.fetchAllWebsiteUsersFromDB();
    res.json({data: tableContent});
});

router.get("/form-data", async (req, res) => {
    const data = await appService.getSubmissionFormData();
    if (data) {
        res.json({ success: true, data });
    } else {
        res.status(500).json({ success: false });
    }
});

// query 1
router.post("/insert-speedrun", async (req, res) => {
    const { time, verified, userID, categoryName, gameName, gameReleaseDate, platformID } = req.body;
    // todo validate fields - rob
    const result = await appService.insertSpeedrun(
        parseInt(time), parseInt(userID), categoryName,
        gameName, gameReleaseDate, platformID ? parseInt(platformID) : null, verified || 'N'
    );
    res.json(result);
});

// query 2
router.post('/update-website-user', async (req, res) => {
    const { userID, country, displayName, email } = req.body;
    if (!userID) return res.status(400).json({ success: false });
    const result = await appService.updateWebsiteUser(
        parseInt(userID), 
        { country, displayName, email }
    );
    res.json(result);
});

// query 3
router.delete('/delete-game', async (req, res) => {
    const { name, releaseDate } = req.body;
    if (!name || !releaseDate) {
        return res.status(400).json({ success: false });
    } 
    const result = await appService.deleteGame( name, releaseDate );
    res.json(result);
});

// query 4
router.post('/select-speedruns', async (req, res) => {
    const { conditions } = req.body;
    const result = await appService.selectSpeedruns(conditions || []);
    res.json(result);
});

// query 5
router.post('/project-game', async (req, res) => {
    const { columns } = req.body;
    const result = await appService.projectGame(columns);
    res.json(result);
});

// query 6
router.post('/runners-by-game', async (req, res) => {
    const { gameName } = req.body;
    const result = await appService.joinRunnersByGame(gameName);
    res.json(result);
});

// query 7
router.post('/review-stats', async (req, res) => {
    const result = await appService.showReviewStats();
    res.json(result);
});

// query 8
router.post('/verified-runs', async (req, res) => {
    const result = await appService.fetchVerifiedGames();
    res.json(result);
});

// query 9
router.post('/above-avg-runs', async (req, res) => {
    const result = await appService.fetchAboveAvgRunGames();
    res.json(result);
});

// query 10
router.post('/mod-every-game', async (req, res) => {
    const result = await appService.fetchModEveryGame();
    res.json(result);
});

module.exports = router;