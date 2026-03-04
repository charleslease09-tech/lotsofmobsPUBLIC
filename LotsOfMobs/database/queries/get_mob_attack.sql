SELECT
    a.name         AS attack_name,
    a.attack_type,
    a.dice_count,
    a.die_size,
    a.damage_type,
    ma.ability_modifier,
    ma.proficiency_bonus,
    ma.to_hit_override,
    ma.range_results
FROM mobs m
         JOIN mob_attacks ma ON ma.mob_id = m.id
         JOIN attacks a      ON a.id = ma.attack_id
WHERE m.name = :mob_name
ORDER BY RANDOM()
LIMIT 1;