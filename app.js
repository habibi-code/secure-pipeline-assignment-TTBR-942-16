const express = require("express");
const { DatabaseSync } = require("node:sqlite");

const app = express();
const db = new DatabaseSync(":memory:");

db.exec("CREATE TABLE users (id INTEGER, username TEXT)");
db.exec("INSERT INTO users VALUES (1, 'admin')");

app.get("/user", (req, res) => {
    try {
        const userId = req.query.id;

        const query = db.prepare(
            "SELECT * FROM users WHERE id = ?"
        );

        const rows = query.all(userId);
        res.json(rows);
    } catch (error) {
        res.status(500).send("Database error");
    }
});

app.listen(3000, "127.0.0.1", () => {
    console.log("Application running on port 3000");
});