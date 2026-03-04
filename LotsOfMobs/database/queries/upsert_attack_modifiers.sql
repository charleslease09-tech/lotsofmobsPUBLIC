--Update both inserts for sanity's sake! Keep them together as well, +1/2/3 Fire right next to each other.
--Non-elemental damaging attacks are stored in upsert_attacks.sql

-- +1 Fire
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+1 Fire', 1, 1,
        'Magic weapon: +1 to hit/+1 damage, adds 1d6 fire');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 1, 6, 0, 'Fire'
FROM attack_modifiers am
WHERE am.name = '+1 Fire'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 1
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Fire'
);

-- +2 Fire
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+2 Fire', 2, 2,
        'Magic weapon: +2 to hit/+2 damage, adds 2d6 fire');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 2, 6, 0, 'Fire'
FROM attack_modifiers am
WHERE am.name = '+2 Fire'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 2
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Fire'
);

-- +3 Fire
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+3 Fire', 3, 3,
        'Magic weapon: +3 to hit/+3 damage, adds 3d6 fire');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 3, 6, 0, 'Fire'
FROM attack_modifiers am
WHERE am.name = '+3 Fire'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 3
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Fire'
);

-- +1 Cold
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+1 Cold', 1, 1,
        'Magic weapon: +1 to hit/+1 damage, adds 1d6 Cold');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 1, 6, 0, 'Cold'
FROM attack_modifiers am
WHERE am.name = '+1 Cold'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 1
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Cold'
);

-- +2 Cold
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+2 Cold', 2, 2,
        'Magic weapon: +2 to hit/+2 damage, adds 2d6 Cold');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 2, 6, 0, 'Cold'
FROM attack_modifiers am
WHERE am.name = '+2 Cold'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 2
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Cold'
);

-- +3 Cold
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+3 Cold', 3, 3,
        'Magic weapon: +3 to hit/+3 damage, adds 3d6 Cold');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 3, 6, 0, 'Cold'
FROM attack_modifiers am
WHERE am.name = '+3 Cold'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 3
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Cold'
);

-- +1 Radiant
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+1 Radiant', 1, 1,
        'Magic weapon: +1 to hit/+1 damage, adds 1d6 Radiant');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 1, 6, 0, 'Radiant'
FROM attack_modifiers am
WHERE am.name = '+1 Radiant'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 1
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Radiant'
);

-- +2 Radiant
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+2 Radiant', 2, 2,
        'Magic weapon: +2 to hit/+2 damage, adds 2d6 Radiant');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 2, 6, 0, 'Radiant'
FROM attack_modifiers am
WHERE am.name = '+2 Radiant'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 2
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Radiant'
);

-- +3 Radiant
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+3 Radiant', 3, 3,
        'Magic weapon: +3 to hit/+3 damage, adds 3d6 Radiant');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 3, 6, 0, 'Radiant'
FROM attack_modifiers am
WHERE am.name = '+3 Radiant'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 3
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Radiant'
);

-- +1 Acid
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+1 Acid', 1, 1,
        'Magic weapon: +1 to hit/+1 damage, adds 1d6 Acid');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 1, 6, 0, 'Acid'
FROM attack_modifiers am
WHERE am.name = '+1 Acid'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 1
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Acid'
);

-- +2 Acid
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+2 Acid', 2, 2,
        'Magic weapon: +2 to hit/+2 damage, adds 2d6 Acid');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 2, 6, 0, 'Acid'
FROM attack_modifiers am
WHERE am.name = '+2 Acid'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 2
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Acid'
);

-- +3 Acid
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+3 Acid', 3, 3,
        'Magic weapon: +3 to hit/+3 damage, adds 3d6 Acid');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 3, 6, 0, 'Acid'
FROM attack_modifiers am
WHERE am.name = '+3 Acid'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 3
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Acid'
);

-- +1 Poison
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+1 Poison', 1, 1,
        'Magic weapon: +1 to hit/+1 damage, adds 1d6 Poison');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 1, 6, 0, 'Poison'
FROM attack_modifiers am
WHERE am.name = '+1 Poison'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 1
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Poison'
);

-- +2 Poison
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+2 Poison', 2, 2,
        'Magic weapon: +2 to hit/+2 damage, adds 2d6 Poison');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 2, 6, 0, 'Poison'
FROM attack_modifiers am
WHERE am.name = '+2 Poison'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 2
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Poison'
);

-- +3 Poison
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+3 Poison', 3, 3,
        'Magic weapon: +3 to hit/+3 damage, adds 3d6 Poison');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 3, 6, 0, 'Poison'
FROM attack_modifiers am
WHERE am.name = '+3 Poison'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 3
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Poison'
);

-- +1 Necrotic
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+1 Necrotic', 1, 1,
        'Magic weapon: +1 to hit/+1 damage, adds 1d6 Necrotic');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 1, 6, 0, 'Necrotic'
FROM attack_modifiers am
WHERE am.name = '+1 Necrotic'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 1
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Necrotic'
);

-- +2 Necrotic
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+2 Necrotic', 2, 2,
        'Magic weapon: +2 to hit/+2 damage, adds 2d6 Necrotic');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 2, 6, 0, 'Necrotic'
FROM attack_modifiers am
WHERE am.name = '+2 Necrotic'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 2
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Necrotic'
);

-- +3 Necrotic
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+3 Necrotic', 3, 3,
        'Magic weapon: +3 to hit/+3 damage, adds 3d6 Necrotic');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 3, 6, 0, 'Necrotic'
FROM attack_modifiers am
WHERE am.name = '+3 Necrotic'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 3
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Necrotic'
);

-- +1 Thunder
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+1 Thunder', 1, 1,
        'Magic weapon: +1 to hit/+1 damage, adds 1d6 Thunder');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 1, 6, 0, 'Thunder'
FROM attack_modifiers am
WHERE am.name = '+1 Thunder'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 1
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Thunder'
);

-- +2 Thunder
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+2 Thunder', 2, 2,
        'Magic weapon: +2 to hit/+2 damage, adds 2d6 Thunder');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 2, 6, 0, 'Thunder'
FROM attack_modifiers am
WHERE am.name = '+2 Thunder'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 2
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Thunder'
);

-- +3 Thunder
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+3 Thunder', 3, 3,
        'Magic weapon: +3 to hit/+3 damage, adds 3d6 Thunder');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 3, 6, 0, 'Thunder'
FROM attack_modifiers am
WHERE am.name = '+3 Thunder'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 3
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Thunder'
);

-- +1 Lightning
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+1 Lightning', 1, 1,
        'Magic weapon: +1 to hit/+1 damage, adds 1d6 Lightning');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 1, 6, 0, 'Lightning'
FROM attack_modifiers am
WHERE am.name = '+1 Lightning'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 1
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Lightning'
);

-- +2 Lightning
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+2 Lightning', 2, 2,
        'Magic weapon: +2 to hit/+2 damage, adds 2d6 Lightning');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 2, 6, 0, 'Lightning'
FROM attack_modifiers am
WHERE am.name = '+2 Lightning'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 2
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Lightning'
);

-- +3 Lightning
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+3 Lightning', 3, 3,
        'Magic weapon: +3 to hit/+3 damage, adds 3d6 Lightning');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 3, 6, 0, 'Lightning'
FROM attack_modifiers am
WHERE am.name = '+3 Lightning'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 3
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Lightning'
);

-- +1 Psychic
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+1 Psychic', 1, 1,
        'Magic weapon: +1 to hit/+1 damage, adds 1d6 Psychic');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 1, 6, 0, 'Psychic'
FROM attack_modifiers am
WHERE am.name = '+1 Psychic'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 1
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Psychic'
);

-- +2 Psychic
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+2 Psychic', 2, 2,
        'Magic weapon: +2 to hit/+2 damage, adds 2d6 Psychic');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 2, 6, 0, 'Psychic'
FROM attack_modifiers am
WHERE am.name = '+2 Psychic'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 2
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Psychic'
);

-- +3 Psychic
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+3 Psychic', 3, 3,
        'Magic weapon: +3 to hit/+3 damage, adds 3d6 Psychic');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 3, 6, 0, 'Psychic'
FROM attack_modifiers am
WHERE am.name = '+3 Psychic'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 3
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Psychic'
);

-- +1 Force
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+1 Force', 1, 1,
        'Magic weapon: +1 to hit/+1 damage, adds 1d6 Force');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 1, 6, 0, 'Force'
FROM attack_modifiers am
WHERE am.name = '+1 Force'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 1
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Force'
);

-- +2 Force
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+2 Force', 2, 2,
        'Magic weapon: +2 to hit/+2 damage, adds 2d6 Force');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 2, 6, 0, 'Force'
FROM attack_modifiers am
WHERE am.name = '+2 Force'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 2
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Force'
);

-- +3 Force
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('+3 Force', 3, 3,
        'Magic weapon: +3 to hit/+3 damage, adds 3d6 Force');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 3, 6, 0, 'Force'
FROM attack_modifiers am
WHERE am.name = '+3 Force'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 3
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Force'
);

-- Imp Sting
INSERT OR IGNORE INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
VALUES ('Imp Sting', 0, 0,
        'DC 11 CON save or take 3d6 Poison Damage, half on a save');

INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count,
                                               die_size, flat_bonus, damage_type)
SELECT am.id, 0, 3, 6, 0, 'Poison'
FROM attack_modifiers am
WHERE am.name = 'Imp Sting'
  AND NOT EXISTS (
    SELECT 1
    FROM attack_modifier_damage_components c
    WHERE c.modifier_id = am.id
      AND c.sort_order = 0
      AND c.dice_count = 3
      AND c.die_size = 6
      AND c.flat_bonus = 0
      AND c.damage_type = 'Poison'
);