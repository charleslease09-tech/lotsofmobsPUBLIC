--encounter_mobs not implemented yet

SELECT current_hp <= (max_hp / 2.0) AS is_bloodied
FROM encounter_mobs
WHERE id = ?;