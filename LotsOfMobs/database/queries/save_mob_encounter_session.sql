UPDATE encounter_mobs
SET session_id = :new_session_id,
    session_name = :session_name
WHERE session_id = 0;