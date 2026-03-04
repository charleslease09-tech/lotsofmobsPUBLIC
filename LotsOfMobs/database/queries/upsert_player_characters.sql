INSERT INTO player_characters
(name, hp, ac)
VALUES (?, ?, ?)
ON CONFLICT(name) DO UPDATE SET
hp=excluded.hp,
ac=excluded.ac
;
