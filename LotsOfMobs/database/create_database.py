from __future__ import annotations

import sqlite3
from dataclasses import dataclass
from pathlib import Path

from database.load_query import load_query


@dataclass(frozen=True)
class LotsOfMobsDatabase:
    path: Path
    conn: sqlite3.Connection


def build_database(*, reset: bool = True) -> LotsOfMobsDatabase:
    """
    Build LotsOfMobs/database/lots_of_mobs.db by running schema.sql + seed scripts.
    """
    base_dir = Path(__file__).resolve().parent  # LotsOfMobs/database
    db_path = base_dir / "lots_of_mobs.db"

    if reset and db_path.exists():
        db_path.unlink()

    conn = sqlite3.connect(db_path)
    try:
        conn.execute("PRAGMA foreign_keys = ON;")
        conn.execute("PRAGMA journal_mode = WAL;")

        schema_sql = (base_dir / "schema.sql").read_text(encoding="utf-8")
        conn.executescript(schema_sql)

        # Order matters (tables referenced by later scripts must exist & be populated)
        seed_scripts = [
            "upsert_mobs",
            "upsert_attacks",
            "upsert_attack_modifiers",
            "upsert_mob_attacks",
            "upsert_state_definitions"
            # add more as you create them, e.g.:
            # "upsert_immunities",
            # "mob_passives",
        ]

        for name in seed_scripts:
            conn.executescript(load_query(name))

        conn.commit()
        return LotsOfMobsDatabase(path=db_path, conn=conn)
    except Exception:
        conn.rollback()
        conn.close()
        raise

def _is_db_sane(conn: sqlite3.Connection) -> bool:
    """
        Lightweight health check:
      - required tables exist
      - mobs table has at least 1 row (seed data present)
    """
    try:
        required_tables = {"mobs", "attacks", "mob_attacks"}

        rows = conn.execute(
            "check_for_valid_tables"
        ).fetchall()
        existing = {r[0] for r in rows}
        if not required_tables.issubset(existing):
            return False

        has_any_mob = conn.execute("SELECT 1 FROM mobs LIMIT 1").fetchone() is not None
        if not has_any_mob:
            return False

        return True
    except sqlite3.Error:
        return False

def open_or_build_database() -> LotsOfMobsDatabase:
    """
    Open the existing DB if present, otherwise build it first.
    """
    base_dir = Path(__file__).resolve().parent  # LotsOfMobs/database
    db_path = base_dir / "lots_of_mobs.db"

    if not db_path.exists():
        return build_database(reset=False)

    conn = sqlite3.connect(db_path)
    conn.execute("PRAGMA foreign_keys = ON;")
    conn.execute("PRAGMA journal_mode = WAL;")
    return LotsOfMobsDatabase(path=db_path, conn=conn)