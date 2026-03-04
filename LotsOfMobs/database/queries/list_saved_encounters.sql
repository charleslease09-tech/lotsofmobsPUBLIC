SELECT
    session_id,
    MAX(session_name) AS session_name,
    COUNT(*) AS mob_count
FROM encounter_mobs
WHERE session_id <> 0
GROUP BY session_id
ORDER BY session_id DESC;