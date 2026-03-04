from functools import lru_cache
from pathlib import Path


@lru_cache(maxsize=128)
def load_query(name: str) -> str:
    """
    Load a SQL query from LotsOfMobs/database/queries/<name>.sql (cached).

    Usage:
        sql = load_query("upsert_mobs")
        sql = load_query("subfolder/some_query")
    """
    if not name or "\\" in name:
        raise ValueError("Invalid query name")

    parts = [p for p in name.split("/") if p]
    if not parts:
        raise ValueError("Invalid query name")
    if any(p in (".", "..") for p in parts):
        raise ValueError("Invalid query name")

    base_dir = Path(__file__).resolve().parent
    qpath = base_dir / "queries"
    for p in parts:
        qpath = qpath / p
    qpath = qpath.with_suffix(".sql")

    if not qpath.exists():
        raise FileNotFoundError(f"SQL query not found: {qpath}")

    return qpath.read_text(encoding="utf-8")