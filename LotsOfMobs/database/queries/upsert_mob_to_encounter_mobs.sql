INSERT INTO encounter_mobs(mob_id, max_hp, current_hp, notes, random_name, armor_class)
SELECT m.id, m.hit_points, m.hit_points, m.name, :random_name, m.armor_class
FROM mobs m
WHERE m.name = :name;