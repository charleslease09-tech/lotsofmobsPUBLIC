INSERT OR IGNORE INTO mob_passives (mob_id, passive_name, description)
SELECT
    m.id,
    v.passive_name,
    v.description
FROM mobs m
         JOIN (
    SELECT 'Nimble Escape',
           'Can take the Disengage or Hide action as a bonus action on each of its turns.'
) v
WHERE m.name = 'Goblin';

