SELECT
    em.id              AS encounter_mob_id,
    m.id               AS mob_id,
    m.name             AS mob_name,
    em.random_name     AS random_name,
    em.current_hp      AS current_hp,
    em.max_hp          AS max_hp,
    em.armor_class     AS armor_class,
    m.initiative_bonus AS initiative_bonus,

    m.str_score,
    m.dex_score,
    m.con_score,
    m.int_score,
    m.wis_score,
    m.cha_score,

    em.session_name    AS session_name
FROM encounter_mobs em
         JOIN mobs m ON m.id = em.mob_id
WHERE em.session_id = :session_id
ORDER BY em.id;