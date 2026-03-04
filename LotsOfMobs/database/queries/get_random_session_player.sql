SELECT pc.id, pc.name, pc.ac, pc.hp
FROM player_sessions s
         JOIN session_players sp ON sp.session_id = s.id
         JOIN player_characters pc ON pc.id = sp.player_id
WHERE s.is_active = 1
  AND sp.excluded = 0
ORDER BY RANDOM()
LIMIT 1;