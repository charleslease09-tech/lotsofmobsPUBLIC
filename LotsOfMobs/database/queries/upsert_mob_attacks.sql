-- Goblin with a Short Sword: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Short Sword'
WHERE m.name = 'Goblin';

-- Goblin with a shortbow: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, range_results, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    printf('%d / %d', a.normal_range_value, a.long_range_value) AS range_results,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Short Bow'
WHERE m.name = 'Goblin';

-- Goblin with a Sling: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, range_results, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    printf('%d / %d', a.normal_range_value, a.long_range_value) AS range_results,
    a.die_size
FROM mobs m
         JOIN attacks a
            ON a.name = 'Sling'
WHERE m.name = 'Goblin';

-- Goblin Hexer with a Sling: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, range_results, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    printf('%d / %d', a.normal_range_value, a.long_range_value) AS range_results,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Sling'
WHERE m.name = 'Goblin Hexer';

-- Goblin Warrior with a Scimitar: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Scimitar'
WHERE m.name = 'Goblin Warrior';

-- Goblin Warrior with a shortbow: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, range_results, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    printf('%d / %d', a.normal_range_value, a.long_range_value) AS range_results,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Short Bow'
WHERE m.name = 'Goblin Warrior';

-- Goblin Boss with a Scimitar: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Scimitar'
WHERE m.name = 'Goblin Boss';

-- Goblin Boss with a shortbow: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, range_results, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    printf('%d / %d', a.normal_range_value, a.long_range_value) AS range_results,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Short Bow'
WHERE m.name = 'Goblin Boss';

-- Orc with a Greataxe: STR
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.str_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Greataxe'
WHERE m.name = 'Orc';

-- Orc with a Javelin: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, range_results, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    printf('%d / %d', a.normal_range_value, a.long_range_value) AS range_results,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Javelin'
WHERE m.name = 'Orc';

-- Orc Warrior Greataxe: STR
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.str_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Greataxe'
WHERE m.name = 'Orc War Chief';

-- Orc Warrior Spear: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Spear'
WHERE m.name = 'Orc War Chief';

-- Zombie Slam Attack: STR
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.str_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    8
FROM mobs m
        JOIN attacks a
            ON a.name = 'Slam'
WHERE m.name = 'Zombie';

-- Ogre Zombie Slam Attack: STR
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size, damage_dice_count
)
SELECT
    m.id,
    a.id,
    floor((m.str_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    8,
    2
FROM mobs m
         JOIN attacks a
              ON a.name = 'Slam'
WHERE m.name = 'Ogre Zombie';

-- Kobold with a Sling: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, range_results, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    printf('%d / %d', a.normal_range_value, a.long_range_value) AS range_results,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Sling'
WHERE m.name = 'Kobold';

-- Kobold with a Dagger: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus,  damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Dagger'
WHERE m.name = 'Kobold';

-- Kobold Warrior with a Dagger: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Dagger'
WHERE m.name = 'Kobold Warrior';

-- Kobold Scale Sorcerer with a Dagger: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Dagger'
WHERE m.name = 'Kobold Scale Sorcerer';

-- Cultist with a +1 Necrotic Hand Sickle: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Ritual Sickle'
WHERE m.name = 'Cultist';

INSERT OR IGNORE INTO mob_attack_modifiers (mob_attack_id, modifier_id)
SELECT
    ma.id AS mob_attack_id,
    am.id AS modifier_id
FROM mobs m
         JOIN attacks a
              ON a.name = 'Ritual Sickle'
         JOIN mob_attacks ma
              ON ma.mob_id = m.id AND ma.attack_id = a.id
         JOIN attack_modifiers am
              ON am.name = '+1 Necrotic'
WHERE m.name = 'Cultist';

-- Bandit with a Scimitar: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus,  damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Scimitar'
WHERE m.name = 'Bandit';

-- Bandit with a Light Crossbow: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, range_results, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    printf('%d / %d', a.normal_range_value, a.long_range_value) AS range_results,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Light Crossbow'
WHERE m.name = 'Bandit';

-- Bandit Captain with a Scimitar: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus,  damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Scimitar'
WHERE m.name = 'Bandit Captain';

-- Bandit Captain with a Dagger: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Dagger'
WHERE m.name = 'Bandit Captain';

-- Troll Rend Attack: STR
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size, damage_dice_count
)
SELECT
    m.id,
    a.id,
    floor((m.str_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    6,
    2
FROM mobs m
         JOIN attacks a
              ON a.name = 'Rend'
WHERE m.name = 'Troll';

-- Troll Limb Rend Attack: STR
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size, damage_dice_count
)
SELECT
    m.id,
    a.id,
    floor((m.str_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    4,
    2
FROM mobs m
         JOIN attacks a
              ON a.name = 'Rend'
WHERE m.name = 'Troll Limb';

-- Hill Giant Tree Club: STR
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size, damage_dice_count
)
SELECT
    m.id,
    a.id,
    floor((m.str_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    a.die_size,
    a.dice_count
FROM mobs m
         JOIN attacks a
              ON a.name = 'Tree Club'
WHERE m.name = 'Hill Giant';

-- Hill Giant Trash Lob: STR
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size, damage_dice_count
)
SELECT
    m.id,
    a.id,
    floor((m.str_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    a.die_size,
    a.dice_count
FROM mobs m
         JOIN attacks a
              ON a.name = 'Trash Lob'
WHERE m.name = 'Hill Giant';

-- Skeleton with a Shortsword: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Shortsword'
WHERE m.name = 'Skeleton';

-- Skeleton with a Short Bow: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, range_results, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    printf('%d / %d', a.normal_range_value, a.long_range_value) AS range_results,
    a.die_size
FROM mobs m
         JOIN attacks a
              ON a.name = 'Short Bow'
WHERE m.name = 'Skeleton';

-- Giant Skeleton claw: STR
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size, damage_dice_count
)
SELECT
    m.id,
    a.id,
    floor((m.str_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    6,
    3
FROM mobs m
         JOIN attacks a
              ON a.name = 'Claw'
WHERE m.name = 'Giant Skeleton';

-- Wolf bite attack: STR
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.str_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    6
FROM mobs m
         JOIN attacks a
              ON a.name = 'Bite'
WHERE m.name = 'Wolf';

-- Dire Wolf bite attack: STR
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.str_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    10
FROM mobs m
         JOIN attacks a
              ON a.name = 'Bite'
WHERE m.name = 'Dire Wolf';

-- Imp Sting: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    4
FROM mobs m
         JOIN attacks a
              ON a.name = 'Sting'
WHERE m.name = 'Imp';

INSERT OR IGNORE INTO mob_attack_modifiers (mob_attack_id, modifier_id)
SELECT
    ma.id AS mob_attack_id,
    am.id AS modifier_id
FROM mobs m
         JOIN attacks a
              ON a.name = 'Sting'
         JOIN mob_attacks ma
              ON ma.mob_id = m.id AND ma.attack_id = a.id
         JOIN attack_modifiers am
              ON am.name = 'Imp Sting'
WHERE m.name = 'Imp';

-- Boar Gore attack: STR
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.str_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    6
FROM mobs m
         JOIN attacks a
              ON a.name = 'Gore'
WHERE m.name = 'Boar';

-- Owlbear Beak attack: STR
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.str_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    10
FROM mobs m
         JOIN attacks a
              ON a.name = 'Beak'
WHERE m.name = 'OwlBear';

-- Owlbear Claw attack: STR
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size, damage_dice_count
)
SELECT
    m.id,
    a.id,
    floor((m.str_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    8,
    2
FROM mobs m
         JOIN attacks a
              ON a.name = 'Claw'
WHERE m.name = 'OwlBear';

-- Earth Elemental Slam attack: STR
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size, damage_dice_count
)
SELECT
    m.id,
    a.id,
    floor((m.str_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    8,
    2
FROM mobs m
         JOIN attacks a
              ON a.name = 'Slam'
WHERE m.name = 'Earth Elemental';

-- Earth Elemental Rock Launch attack: STR
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, range_results, damage_die_size
)
SELECT
    m.id,
    a.id,
    floor((m.str_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    printf('%d / %d', a.normal_range_value, a.long_range_value) AS range_results,
    6
FROM mobs m
         JOIN attacks a
              ON a.name = 'Rock Launch'
WHERE m.name = 'Earth Elemental';

-- Water Elemental Slam attack: STR
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size, damage_dice_count
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    8,
    2
FROM mobs m
         JOIN attacks a
              ON a.name = 'Slam'
WHERE m.name = 'Water Elemental';

-- Fire Elemental Burn attack: DEX
INSERT INTO mob_attacks (
    mob_id, attack_id, ability_modifier,
    proficiency_bonus, damage_die_size, damage_dice_count
)
SELECT
    m.id,
    a.id,
    floor((m.dex_score - 10) / 2.0) AS ability_modifier,
    m.proficiency_bonus,
    a.die_size,
    a.dice_count
FROM mobs m
         JOIN attacks a
              ON a.name = 'Burn'
WHERE m.name = 'Fire Elemental';