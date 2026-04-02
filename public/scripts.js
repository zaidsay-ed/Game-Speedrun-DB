/*
 * These functions below are for various webpage functionalities. 
 * Each function serves to process data on the frontend:
 *      - Before sending requests to the backend.
 *      - After receiving responses from the backend.
 * 
 * To tailor them to your specific needs,
 * adjust or expand these functions to match both your 
 *   backend endpoints 
 * and 
 *   HTML structure.
 * 
 */


// This function checks the database connection and updates its status on the frontend.
async function checkDbConnection() {
    const statusElem = document.getElementById('dbStatus');
    const loadingGifElem = document.getElementById('loadingGif');

    const response = await fetch('/check-db-connection', {
        method: "GET"
    });

    // Hide the loading GIF once the response is received.
    loadingGifElem.style.display = 'none';
    // Display the statusElem's text in the placeholder.
    statusElem.style.display = 'inline';

    response.text()
    .then((text) => {
        statusElem.textContent = text;
    })
    .catch((error) => {
        statusElem.textContent = 'connection timed out';  // Adjust error handling if required.
    });
}

function showMsg(elementId, text, invalid = false) {
    const element = document.getElementById(elementId);
    element.textContent = text;
    element.style.color = invalid ? 'red' : 'green';
}

function populateTable(tableId, rows) {
    const tbody = document.querySelector(`#${tableId} tbody`);
    tbody.innerHTML = '';
    rows.forEach(row => {
        const tr = tbody.insertRow();
        row.forEach((cell, i) => {
            tr.insertCell(i).textContent = cell !== null ? cell : '-';
        });
    });
}

function populateDeleteGameDropdown(games) {
    document.getElementById('del-gameSelect').innerHTML =
        games.map(([name, releaseDate]) => `<option value="${encodeURIComponent(JSON.stringify({name, releaseDate}))}">${name} (${releaseDate})</option>`).join('');
}

function populateJoinGameDropdown(games) {
    document.getElementById('join-gameSelect').innerHTML =
        games.map(([name]) => `<option value="${name}">${name}</option>`).join('');
}

async function fetchGames() {
    const res = await fetch('/games');
    const json = await res.json();
    populateTable('gamesTable', json.data);
    populateDeleteGameDropdown(json.data);
    populateJoinGameDropdown(json.data);
}

async function fetchSpeedruns() {
    const res = await fetch('/speedruns');
    const json = await res.json();
    populateTable('speedrunsTable', json.data);
}

async function fetchUsers() {
    const res = await fetch('/website-users');
    const json = await res.json();
    populateTable('usersTable', json.data);
}

function refreshAllTables() {
    fetchGames();
    fetchSpeedruns();
    fetchUsers();
}

async function loadInsertFormData() {
    const res = await fetch('/form-data');
    const json = await res.json();
    if (!json.success) return;

    const { speedrunners, users, categories, platforms } = json.data;

    document.getElementById('ins-speedrunnerID').innerHTML =
        speedrunners.map(([id, name]) => `<option value="${id}">${name}</option>`).join('');

    // tbh I should probably make this its own function like join/delete game dropdowns but it works like this already so... todo?
    document.getElementById('upd-userID').innerHTML =
        users.map(([id, name]) => `<option value="${id}">${name}</option>`).join('');
        
    // todo is there a better way to do this? encodeURIComponent(JSON.stringify()) seems excessive tbh
    document.getElementById('ins-category').innerHTML =
        categories.map(([gameName, gameReleaseDate, categoryName]) => `<option value="${encodeURIComponent(JSON.stringify({gameName, gameReleaseDate, categoryName}))}">${gameName} - ${categoryName}</option>`).join('');


    document.getElementById('ins-platformID').innerHTML = 
        `<option value="">None</option>` + 
        platforms.map(([id, name]) => `<option value="${id}">${name}</option>`).join('');

}

async function insertSpeedrun(event) {
    event.preventDefault();
    if (!document.getElementById('ins-time').value || document.getElementById('ins-time').value <= 0) {
        showMsg('insertSpeedrunMsg', 'Please enter a valid time in seconds.', true);
        return;
    }
    const {gameName, gameReleaseDate, categoryName} = JSON.parse(decodeURIComponent(document.getElementById('ins-category').value));
    const body = {
        time: document.getElementById('ins-time').value,
        verified: document.getElementById('ins-verified').value,
        userID: document.getElementById('ins-speedrunnerID').value,
        categoryName, gameName, gameReleaseDate,
        platformID: document.getElementById('ins-platformID').value || null
    };
    const res = await fetch('/insert-speedrun', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(body)
    });
    const data = await res.json();
    if (data.success) {
        showMsg('insertSpeedrunMsg', 'Speedrun inserted successfully!');
        document.getElementById('insertSpeedrunForm').reset();
        refreshAllTables();
    } else {
        showMsg('insertSpeedrunMsg', 'Insert failed: ' + (data.error || 'something went wrong'), true);
    }
}

async function updateWebsiteUser(event) {
    event.preventDefault();
    const body = {
        userID: document.getElementById('upd-userID').value,
        displayName: document.getElementById('upd-displayName').value,
        email: document.getElementById('upd-email').value,
        country: document.getElementById('upd-country').value
    };
    const res = await fetch('/update-website-user', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(body)
    });
    const data = await res.json();
    if (data.success) {
        showMsg('updateUserMsg', 'User updated successfully!');
        refreshAllTables();
        loadInsertFormData();
    } else {
        showMsg('updateUserMsg', 'Update failed.', true);
    }
}

async function deleteGame() {
    const {name, releaseDate} = JSON.parse(decodeURIComponent(document.getElementById('del-gameSelect').value));
    if (!confirm(`Delete "${name}"? This will cascade-delete all related data.`)) return;

    const res = await fetch('/delete-game', {
        method: 'DELETE',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ name, releaseDate })
    });
    const data = await res.json();
    if (data.success) {
        showMsg('deleteGameMsg', `"${name}" deleted.`);
        refreshAllTables();
    } else {
        showMsg('deleteGameMsg', 'Delete failed.', true);
    }
}

// filter
const SELECTION_FIELDS = [
    {value: 'time', label: 'Time (seconds)'},
    {value: 'submissionDate', label: 'Submission Date'},
    {value: 'verified', label: 'Verified (Y/N)'},
    {value: 'gameName', label: 'Game Name'},
    {value: 'categoryName', label: 'Category'},
    {value: 'platformID', label: 'Platform ID'}
];
const SELECTION_OPERATIONS = ['=', '!=', '<', '<=', '>', '>='];
let conditionCount = 0;

function addCondition(connector) {
    conditionCount++;
    const builder = document.getElementById('conditionBuilder');
    const row = document.createElement('div');
    row.id = `condition-${conditionCount}`;
    row.style.marginBottom = '5px';

    const connectorLabel = builder.children.length === 0 ? '<strong>WHERE</strong>' : `<strong>${connector}</strong>`;

    row.innerHTML = 
        `${connectorLabel}
        <select class="cond-field"> ${SELECTION_FIELDS.map(f => `<option value="${f.value}">${f.label}</option>`).join('')} </select>
        <select class="cond-op"> ${SELECTION_OPERATIONS.map(op => `<option value="${op}">${op}</option>`).join('')} </select>
        <input type="text" class="cond-value" placeholder="eg Y, Super Mario 64, 5000">
        <button type="button" style="padding:4px 8px; font-size:12px;" onclick="document.getElementById('condition-${conditionCount}').remove()">✕</button>`;
    row.dataset.connector = connector;
    builder.appendChild(row);
}

function clearConditions() {
    document.getElementById('conditionBuilder').innerHTML = '';
    document.getElementById('selectionResults').innerHTML = '';
    conditionCount = 0;
}

async function runSelectionQuery() {
    const rows = document.querySelectorAll('#conditionBuilder div');
    if (rows.length === 0) {
        showMsg('selectionMsg', 'Add at least one filter condition.', true);
        return;
    }
    const conditions = Array.from(rows).map((row, i) => ({
        connector: i === 0 ? 'AND' : row.dataset.connector,
        field: row.querySelector('.cond-field').value,
        operator: row.querySelector('.cond-op').value,
        value: row.querySelector('.cond-value').value
    }));

    const res = await fetch('/select-speedruns', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ conditions })
    });

    const data = await res.json();

    if (data.success) {
        showMsg('selectionMsg', `${data.rows.length} result(s) found.`);
        renderResultTable('selectionResults', data.columns, data.rows);
    } else {
        showMsg('selectionMsg', 'Query failed: ' + (data.error || 'something went wrong'), true);
    }
}

async function runProjectionQuery() {
    const columns = Array.from(document.querySelectorAll('#columnSelector input:checked')).map(e => e.value);
     if (columns.length === 0) {
        showMsg('projectionMsg', 'Pick at least one column.', true);
        return;
    }
    const res = await fetch('/project-game', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ columns })
    });

    const data = await res.json();

    if (data.success) {
        showMsg('projectionMsg', `Showing ${columns.length} column(s).`);
        renderResultTable('projectionResults', data.columns, data.rows);
    } else {
        showMsg('projectionMsg', 'Query failed.', true);
    }
}

async function runJoinQuery() {
    const gameName = document.getElementById('join-gameSelect').value;

    const res = await fetch('/runners-by-game', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ gameName })
    });

    const data = await res.json();

    if (data.success) {
        showMsg('joinMsg', `${data.rows.length} run(s) found for "${gameName}".`);
        renderResultTable('joinResults', data.columns, data.rows);
    } else {
        showMsg('joinMsg', 'Query failed.', true);
    }
}

async function runReviewStats() {
    const res = await fetch('/review-stats', { method: 'POST' });
    const data = await res.json();
    if (Array.isArray(data)) {
        renderResultTable('queryResults', ['Game', 'Max Rating', 'Min Rating', 'Review Count', 'Avg Rating'], data);
    } else {
        document.getElementById('queryResults').innerHTML = '<p>No results.</p>';
    }
}

async function runVerifiedRuns() {
    const res = await fetch('/verified-runs', { method: 'POST' });
    const data = await res.json();
    if (Array.isArray(data)) {
        renderResultTable('queryResults', ['Game', 'Genre', 'Release Date'], data);
    } else {
        document.getElementById('queryResults').innerHTML = '<p>No results.</p>';
    }
}

async function runAboveAverageRuns() {
    const res = await fetch('/above-avg-runs', { method: 'POST' });
    const data = await res.json();
    if (Array.isArray(data)) {
        renderResultTable('queryResults', ['Game'], data);
    } else {
        document.getElementById('queryResults').innerHTML = '<p>No results.</p>';
    }
}

async function runModeratorsEveryGame() {
    const res = await fetch('/mod-every-game', { method: 'POST' });
    const data = await res.json();
    if (Array.isArray(data)) {
        renderResultTable('queryResults', ['User ID'], data);
    } else {
        document.getElementById('queryResults').innerHTML = '<p>No results.</p>';
    }
}
// pretty generic helper for rendering our results in debug, but I think maybe this should be 
// shifted over to a static table per query table with better tuned formatting for each individual query at some point
function renderResultTable(containerId, columns, rows) {
    const container = document.getElementById(containerId);
    if (!rows || rows.length === 0) {
        container.innerHTML = '<p>No results found.</p>';
        return;
    }
    const table = document.createElement('table');
    table.setAttribute('border', '1');
    const thead = table.createTHead();
    const headerRow = thead.insertRow();
    columns.forEach(col => {
        const th = document.createElement('th');
        th.textContent = col;
        headerRow.appendChild(th);
    });
    const tbody = table.createTBody();
    rows.forEach(row => {
        const tr = tbody.insertRow();
        row.forEach(cell => {
            const td = tr.insertCell();
            td.textContent = cell !== null ? cell : '-';
        });
    });
    container.innerHTML = '';
    container.appendChild(table);
}

// ---------------------------------------------------------------
// Initializes the webpage functionalities.
// Add or remove event listeners based on the desired functionalities.
window.onload = function() {
    checkDbConnection();
    refreshAllTables();
    loadInsertFormData();
    addCondition('AND');
    document.getElementById('insertSpeedrunForm').addEventListener('submit', insertSpeedrun);
    document.getElementById('updateUserForm').addEventListener('submit', updateWebsiteUser);
    document.getElementById('deleteGameBtn').addEventListener('click', deleteGame);
    document.getElementById('runSelectionBtn').addEventListener('click', runSelectionQuery);
    document.getElementById('clearConditionsBtn').addEventListener('click', clearConditions);
    document.getElementById('runProjectionBtn').addEventListener('click', runProjectionQuery);
    document.getElementById('runJoinBtn').addEventListener('click', runJoinQuery);
};
