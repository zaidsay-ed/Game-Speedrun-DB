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

async function fetchGames() {
    const res = await fetch('/games');
    const json = await res.json();
    populateTable('gamesTable', json.data);
    populateDeleteGameDropdown(json.data);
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

    document.getElementById('upd-userID').innerHTML =
        users.map(([id, name]) => `<option value="${id}">${name}</option>`).join('');
        
    // todo is there a better way to do this? encodeURIComponent(JSON.stringify()) seems excessive tbh - rob
    document.getElementById('ins-category').innerHTML =
        categories.map(([gameName, gameReleaseDate, categoryName]) => `<option value="${encodeURIComponent(JSON.stringify({gameName, gameReleaseDate, categoryName}))}">${gameName} - ${categoryName}</option>`).join('');


    document.getElementById('ins-platformID').innerHTML = 
        `<option value="">None</option>` + 
        platforms.map(([id, name]) => `<option value="${id}">${name}</option>`).join('');

}

async function insertSpeedrun(event) {
    event.preventDefault();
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
        showMsg('insertSpeedrunMsg', 'Insert failed.', true);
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

function populateDeleteGameDropdown(games) {
    document.getElementById('del-gameSelect').innerHTML =
        games.map(([name, releaseDate]) => `<option value="${encodeURIComponent(JSON.stringify({name, releaseDate}))}">${name} (${releaseDate})</option>`).join('');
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

// ---------------------------------------------------------------
// Initializes the webpage functionalities.
// Add or remove event listeners based on the desired functionalities.
window.onload = function() {
    checkDbConnection();
    refreshAllTables();
    loadInsertFormData();
    document.getElementById('insertSpeedrunForm').addEventListener('submit', insertSpeedrun);
    document.getElementById('updateUserForm').addEventListener('submit', updateWebsiteUser);
    document.getElementById('deleteGameBtn').addEventListener('click', deleteGame);
};
