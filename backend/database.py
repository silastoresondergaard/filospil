from fastapi import FastAPI
from pydantic import BaseModel
import sqlite3
import hashlib

app = FastAPI()
DB = "game.db"


def get_db():
    conn = sqlite3.connect(DB)
    conn.row_factory = sqlite3.Row
    return conn


def hash_password(password: str) -> str:
    return hashlib.sha256(password.encode()).hexdigest()


class UserCredentials(BaseModel):
    username: str
    password: str


class ProgressData(BaseModel):
    username: str
    nuværende_level: int
    option_valgt: int
    problem_2_valg: int
    levende: int
    død: int


class UsernameOnly(BaseModel):
    username: str


class MissionData(BaseModel):
    username: str
    mission_id: str


@app.on_event("startup")
def init_db():
    db = get_db()
    db.execute(
        "CREATE TABLE IF NOT EXISTS scores "
        "(id INTEGER PRIMARY KEY, name TEXT, score INTEGER)"
    )
    db.execute(
        "CREATE TABLE IF NOT EXISTS users "
        "(id INTEGER PRIMARY KEY, username TEXT UNIQUE, password TEXT)"
    )
    db.execute(
        "CREATE TABLE IF NOT EXISTS progress "
        "(username TEXT PRIMARY KEY, nuværende_level INTEGER, "
        "option_valgt INTEGER, problem_2_valg INTEGER, levende INTEGER, død INTEGER)"
    )
    db.execute(
        "CREATE TABLE IF NOT EXISTS missions "
        "(username TEXT, mission_id TEXT, PRIMARY KEY (username, mission_id))"
    )
    db.commit()


@app.get("/scores")
def get_scores():
    db = get_db()
    rows = db.execute("SELECT * FROM scores ORDER BY score DESC").fetchall()
    return [dict(r) for r in rows]


@app.post("/scores")
def add_score(name: str, score: int):
    db = get_db()
    db.execute("INSERT INTO scores (name, score) VALUES (?, ?)", (name, score))
    db.commit()
    return {"ok": True}


@app.post("/register")
def register(credentials: UserCredentials):
    db = get_db()
    try:
        db.execute(
            "INSERT INTO users (username, password) VALUES (?, ?)",
            (credentials.username, hash_password(credentials.password)),
        )
        db.commit()
        return {"ok": True}
    except sqlite3.IntegrityError:
        return {"ok": False, "error": "Brugernavn findes allerede"}


@app.post("/login")
def login(credentials: UserCredentials):
    db = get_db()
    row = db.execute(
        "SELECT * FROM users WHERE username = ? AND password = ?",
        (credentials.username, hash_password(credentials.password)),
    ).fetchone()
    if row:
        return {"ok": True, "username": credentials.username}
    return {"ok": False, "error": "Forkert brugernavn eller adgangskode"}


@app.post("/save_progress")
def save_progress(data: ProgressData):
    db = get_db()
    db.execute(
        "INSERT INTO progress (username, nuværende_level, option_valgt, problem_2_valg, levende, død) "
        "VALUES (?, ?, ?, ?, ?, ?) "
        "ON CONFLICT(username) DO UPDATE SET "
        "nuværende_level=excluded.nuværende_level, "
        "option_valgt=excluded.option_valgt, "
        "problem_2_valg=excluded.problem_2_valg, "
        "levende=excluded.levende, "
        "død=excluded.død",
        (data.username, data.nuværende_level, data.option_valgt,
         data.problem_2_valg, data.levende, data.død),
    )
    db.commit()
    return {"ok": True}


@app.get("/load_progress/{username}")
def load_progress(username: str):
    db = get_db()
    row = db.execute(
        "SELECT * FROM progress WHERE username = ?", (username,)
    ).fetchone()
    if row:
        return {"found": True, **dict(row)}
    return {"found": False}


@app.post("/reset_progress")
def reset_progress(data: UsernameOnly):
    db = get_db()
    db.execute("DELETE FROM progress WHERE username = ?", (data.username,))
    db.commit()
    return {"ok": True}


@app.post("/save_mission")
def save_mission(data: MissionData):
    db = get_db()
    db.execute(
        "INSERT OR IGNORE INTO missions (username, mission_id) VALUES (?, ?)",
        (data.username, data.mission_id),
    )
    db.commit()
    return {"ok": True}


@app.get("/load_missions/{username}")
def load_missions(username: str):
    db = get_db()
    rows = db.execute(
        "SELECT mission_id FROM missions WHERE username = ?", (username,)
    ).fetchall()
    return {"missions": [r["mission_id"] for r in rows]}
