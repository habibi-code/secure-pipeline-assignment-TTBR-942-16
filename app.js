const express = require("express");
const sqlite3 = require("sqlite3").verbose();

const app = express();
const db = new sqlite3.Database(":memory:");

db.serialize(() => {
    db.run("CREATE TABLE users (id INTEGER, username TEXT)");
    db.run("INSERT INTO users VALUES (1, 'admin')");
});

// Intentionally vulnerable query for security testing
app.get("/user", (req, res) => {
    const userId = req.query.id;
    const query = "SELECT * FROM users WHERE id = " + userId;

    db.all(query, [], (err, rows) => {
        if (err) {
            return res.status(500).send("Database error");
        }

        res.json(rows);
    });
});

app.listen(3000, "127.0.0.1", () => {
    console.log("Application running on port 3000");
});