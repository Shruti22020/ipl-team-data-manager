<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>IPL Team Data Manager</title>
    <style>
        :root {
            --bg: #0b1020;
            --card: #131b33;
            --card-2: #192444;
            --text: #f1f5f9;
            --muted: #94a3b8;
            --accent: #38bdf8;
            --gold: #f59e0b;
            --danger: #ef4444;
            --success: #22c55e;
            --border: rgba(148, 163, 184, 0.16);
        }
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: "Segoe UI", system-ui, sans-serif; }
        body { background: var(--bg); color: var(--text); padding: 24px; }
        .container { max-width: 1150px; margin: 0 auto; }

        header {
            display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center;
            gap: 16px; margin-bottom: 24px; padding-bottom: 16px; border-bottom: 1px solid var(--border);
        }
        header h1 { font-size: 1.75rem; letter-spacing: 0.3px; }
        header p { color: var(--muted); font-size: 0.92rem; margin-top: 4px; }

        .highlight-banner {
            background: linear-gradient(135deg, rgba(245, 158, 11, 0.16), rgba(56, 189, 248, 0.12));
            border: 1px solid rgba(245, 158, 11, 0.4);
            border-radius: 12px; padding: 14px 18px; min-width: 280px;
        }
        .highlight-label { font-size: 0.75rem; text-transform: uppercase; color: var(--gold); font-weight: 700; letter-spacing: 0.8px; }
        .highlight-value { font-size: 1.05rem; font-weight: 600; margin-top: 4px; }

        .grid { display: grid; grid-template-columns: 340px 1fr; gap: 20px; align-items: start; }
        @media (max-width: 860px) { .grid { grid-template-columns: 1fr; } }

        .card {
            background: var(--card); border: 1px solid var(--border);
            border-radius: 14px; padding: 20px; box-shadow: 0 10px 25px rgba(0, 0, 0, 0.25);
        }
        .card h2 { font-size: 1.1rem; margin-bottom: 14px; }

        .form-group { margin-bottom: 12px; }
        label { display: block; font-size: 0.84rem; color: var(--muted); margin-bottom: 5px; }
        input, select {
            width: 100%; padding: 10px 12px; border-radius: 8px;
            border: 1px solid var(--border); background: var(--card-2); color: var(--text); font-size: 0.95rem;
        }
        input:focus, select:focus { outline: none; border-color: var(--accent); }

        button {
            cursor: pointer; border: none; border-radius: 8px; padding: 10px 14px;
            font-weight: 600; font-size: 0.9rem; transition: opacity 0.15s, transform 0.1s;
        }
        button:hover { opacity: 0.92; }
        button:active { transform: scale(0.99); }
        .btn-primary { width: 100%; background: var(--accent); color: #061322; margin-top: 6px; }
        .btn-secondary { background: var(--card-2); color: var(--text); border: 1px solid var(--border); }
        .btn-danger { background: rgba(239, 68, 68, 0.18); color: #fca5a5; padding: 6px 10px; font-size: 0.8rem; }

        .toolbar {
            display: flex; flex-wrap: wrap; gap: 10px; justify-content: space-between;
            align-items: center; margin-bottom: 14px;
        }
        .filters { display: flex; flex-wrap: wrap; gap: 8px; align-items: center; }
        .filters select { width: auto; min-width: 140px; }

        .table-wrap { overflow-x: auto; }
        table { width: 100%; border-collapse: collapse; }
        th, td { text-align: left; padding: 12px 10px; border-bottom: 1px solid var(--border); font-size: 0.92rem; }
        th { color: var(--muted); font-size: 0.8rem; text-transform: uppercase; letter-spacing: 0.5px; }
        tr:hover td { background: rgba(255, 255, 255, 0.02); }

        .badge {
            display: inline-block; padding: 3px 9px; border-radius: 999px;
            font-size: 0.78rem; font-weight: 700; background: rgba(56, 189, 248, 0.16); color: var(--accent);
        }
        .msg { margin-top: 10px; font-size: 0.85rem; min-height: 18px; }
        .msg.error { color: #f87171; }
        .msg.success { color: #4ade80; }
    </style>
</head>
<body>
<div class="container">
    <header>
        <div>
            <h1>IPL Team Data Manager</h1>
            <p>Manage squads, filter team rosters, and track top run scorers</p>
        </div>
        <div class="highlight-banner">
            <div class="highlight-label">Highest Run Scorer (Orange Cap)</div>
            <div class="highlight-value" id="topScorerText">Loading...</div>
        </div>
    </header>

    <div class="grid">
        <section class="card">
            <h2>Add Player</h2>
            <form id="addPlayerForm">
                <div class="form-group">
                    <label for="name">Player Name</label>
                    <input type="text" id="name" placeholder="e.g., Virat Kohli" required>
                </div>
                <div class="form-group">
                    <label for="team">Team</label>
                    <select id="team" required>
                        <option value="RCB">RCB</option>
                        <option value="MI">MI</option>
                        <option value="CSK">CSK</option>
                        <option value="KKR">KKR</option>
                        <option value="SRH">SRH</option>
                        <option value="DC">DC</option>
                        <option value="RR">RR</option>
                        <option value="GT">GT</option>
                        <option value="LSG">LSG</option>
                        <option value="PBKS">PBKS</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="role">Role</label>
                    <select id="role">
                        <option value="Batsman">Batsman</option>
                        <option value="Bowler">Bowler</option>
                        <option value="All-Rounder">All-Rounder</option>
                        <option value="Wicket-Keeper">Wicket-Keeper</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="runsScored">Runs Scored</label>
                    <input type="number" id="runsScored" min="0" value="0" required>
                </div>
                <div class="form-group">
                    <label for="wicketsTaken">Wickets Taken</label>
                    <input type="number" id="wicketsTaken" min="0" value="0" required>
                </div>
                <button type="submit" class="btn-primary">Save Player</button>
                <div class="msg" id="formMsg"></div>
            </form>
        </section>

        <section class="card">
            <div class="toolbar">
                <h2>Squad &amp; Performance</h2>
                <div class="filters">
                    <select id="teamFilter" onchange="applyFilter()">
                        <option value="ALL">All Teams</option>
                        <option value="RCB">RCB</option>
                        <option value="MI">MI</option>
                        <option value="CSK">CSK</option>
                        <option value="KKR">KKR</option>
                        <option value="SRH">SRH</option>
                        <option value="DC">DC</option>
                        <option value="RR">RR</option>
                        <option value="GT">GT</option>
                        <option value="LSG">LSG</option>
                        <option value="PBKS">PBKS</option>
                    </select>
                    <button type="button" class="btn-secondary" onclick="loadLeaderboard()">Top Run Scorers</button>
                    <button type="button" class="btn-secondary" onclick="resetView()">Reset</button>
                </div>
            </div>

            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Player</th>
                            <th>Team</th>
                            <th>Role</th>
                            <th>Runs</th>
                            <th>Wickets</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody id="playersBody">
                        <tr><td colspan="7">Loading players...</td></tr>
                    </tbody>
                </table>
            </div>
        </section>
    </div>
</div>

<script>
    var API = "/api/players";

    async function loadTopScorer(team) {
        var el = document.getElementById("topScorerText");
        var url = (team && team !== "ALL")
            ? (API + "/top-scorer?team=" + encodeURIComponent(team))
            : (API + "/top-scorer");
        try {
            var res = await fetch(url);
            if (!res.ok) {
                el.textContent = "No players yet";
                return;
            }
            var p = await res.json();
            el.textContent = p.name + " (" + p.team + ") - " + p.runsScored + " runs";
        } catch (err) {
            el.textContent = "Unable to load";
        }
    }

    function renderPlayers(players) {
        var tbody = document.getElementById("playersBody");
        if (!players || players.length === 0) {
            tbody.innerHTML = "<tr><td colspan=\"7\">No matching players found.</td></tr>";
            return;
        }
        var html = "";
        for (var i = 0; i < players.length; i++) {
            var p = players[i];
            html += "<tr>"
                + "<td>" + (i + 1) + "</td>"
                + "<td><strong>" + escapeHtml(p.name) + "</strong></td>"
                + "<td><span class=\"badge\">" + escapeHtml(p.team) + "</span></td>"
                + "<td>" + escapeHtml(p.role) + "</td>"
                + "<td><strong>" + p.runsScored + "</strong></td>"
                + "<td>" + p.wicketsTaken + "</td>"
                + "<td><button class=\"btn-danger\" onclick=\"deletePlayer(" + p.id + ")\">Delete</button></td>"
                + "</tr>";
        }
        tbody.innerHTML = html;
    }

    async function loadPlayers(team) {
        var tbody = document.getElementById("playersBody");
        if (!team) {
            team = "ALL";
        }
        var url = (team === "ALL") ? API : (API + "/team/" + encodeURIComponent(team));
        try {
            var res = await fetch(url);
            if (!res.ok) {
                tbody.innerHTML = "<tr><td colspan=\"7\">Error loading players (HTTP " + res.status + ").</td></tr>";
                loadTopScorer(team);
                return;
            }
            var data = await res.json();
            renderPlayers(data);
            loadTopScorer(team);
        } catch (err) {
            tbody.innerHTML = "<tr><td colspan=\"7\">Failed to reach server.</td></tr>";
            loadTopScorer(team);
        }
    }

    async function loadLeaderboard() {
        var tbody = document.getElementById("playersBody");
        try {
            var res = await fetch(API + "/leaderboard?limit=5");
            if (!res.ok) {
                tbody.innerHTML = "<tr><td colspan=\"7\">Error loading leaderboard (HTTP " + res.status + ").</td></tr>";
                return;
            }
            var data = await res.json();
            renderPlayers(data);
        } catch (err) {
            tbody.innerHTML = "<tr><td colspan=\"7\">Failed to reach server.</td></tr>";
        }
    }

    function applyFilter() {
        var team = document.getElementById("teamFilter").value;
        loadPlayers(team);
    }

    function resetView() {
        document.getElementById("teamFilter").value = "ALL";
        loadPlayers("ALL");
    }

    async function deletePlayer(id) {
        await fetch(API + "/" + id, { method: "DELETE" });
        applyFilter();
    }

    document.getElementById("addPlayerForm").addEventListener("submit", async function(e) {
        e.preventDefault();
        var msg = document.getElementById("formMsg");
        msg.className = "msg";
        msg.textContent = "";

        var payload = {
            name: document.getElementById("name").value.trim(),
            team: document.getElementById("team").value,
            role: document.getElementById("role").value,
            runsScored: Number(document.getElementById("runsScored").value),
            wicketsTaken: Number(document.getElementById("wicketsTaken").value)
        };

        try {
            var res = await fetch(API, {
                method: "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify(payload)
            });

            var data = await res.json();
            if (!res.ok) {
                msg.className = "msg error";
                msg.textContent = data.error || "Could not add player.";
                return;
            }

            msg.className = "msg success";
            msg.textContent = "Added " + data.name + " (" + data.team + ")";
            e.target.reset();
            document.getElementById("runsScored").value = "0";
            document.getElementById("wicketsTaken").value = "0";
            applyFilter();
        } catch (err) {
            msg.className = "msg error";
            msg.textContent = "Failed to save player.";
        }
    });

    function escapeHtml(str) {
        return String(str).replace(/[&<>"']/g, function(m) {
            return {
                "&": "&amp;",
                "<": "&lt;",
                ">": "&gt;",
                '"': "&quot;",
                "'": "&#39;"
            }[m];
        });
    }

    loadPlayers("ALL");
</script>
</body>
</html>