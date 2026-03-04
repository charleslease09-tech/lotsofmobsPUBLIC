from __future__ import annotations

from database.create_database import build_database


def main() -> None:
    db = build_database(reset=True)

    # SQLite internal consistency check
    result = db.conn.execute("PRAGMA integrity_check;").fetchone()
    ok = result[0] if result else None
    if ok != "ok":
        raise RuntimeError(f"SQLite integrity_check failed: {ok}")

    # Optionally: ensure changes are flushed and connection is closed (keeps the test “clean”)
    db.conn.commit()
    db.conn.close()

    print(f"DB build OK: {db.path}")


if __name__ == "__main__":
    main()