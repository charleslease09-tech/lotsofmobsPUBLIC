SELECT COALESCE(MAX(session_id), 0) + 1 AS next_session_id
FROM encounter_mobs
WHERE session_id <> 0;