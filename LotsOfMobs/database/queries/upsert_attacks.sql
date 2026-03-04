-- normal melee attacks
INSERT INTO attacks (name, attack_type, die_size, damage_type)
VALUES ('Shortsword', 'Melee', 6, 'Slashing'),
       ('Longsword', 'Melee', 8, 'Slashing'),
       ('Dagger', 'Melee', 4, 'Piercing'),
       ('Club', 'Melee', 4, 'Bludgeoning'),
       ('Greatclub', 'Melee', 8, 'Bludgeoning'),
       ('Mace', 'Melee', 6, 'Bludgeoning'),
       ('Axe', 'Melee', 6, 'Slashing'),
       ('Greataxe', 'Melee', 12, 'Slashing'),
       ('Spear', 'Melee', 6, 'Piercing'),
       ('Staff', 'Melee', 4, 'Bludgeoning'),
       ('Scimitar', 'Melee', 6, 'Slashing'),
       ('Ritual Sickle', 'Melee', 4, 'Slashing')
;

-- +1 normal melee attacks
INSERT INTO attacks (name, attack_type, die_size, damage_type, enhancement_bonus)
VALUES ('Shortsword +1', 'Melee', 6, 'Slashing', 1),
       ('Longsword +1', 'Melee', 8, 'Slashing', 1),
       ('Dagger +1', 'Melee', 4, 'Piercing', 1),
       ('Club +1', 'Melee', 4, 'Bludgeoning', 1),
       ('Greatclub +1', 'Melee', 8, 'Bludgeoning', 1),
       ('Mace +1', 'Melee', 6, 'Bludgeoning', 1),
       ('Axe +1', 'Melee', 6, 'Slashing', 1),
       ('Greataxe +1', 'Melee', 12, 'Slashing', 1),
       ('Spear +1', 'Melee', 6, 'Piercing', 1),
       ('Staff +1', 'Melee', 4, 'Bludgeoning', 1),
       ('Scimitar +1', 'Melee', 6, 'Slashing', 1)
;

-- +2 normal melee attacks
INSERT INTO attacks (name, attack_type, die_size, damage_type, enhancement_bonus)
VALUES ('Shortsword +2', 'Melee', 6, 'Slashing', 2),
       ('Longsword +2', 'Melee', 8, 'Slashing', 2),
       ('Dagger +2', 'Melee', 4, 'Piercing', 2),
       ('Club +2', 'Melee', 4, 'Bludgeoning', 2),
       ('Greatclub +2', 'Melee', 8, 'Bludgeoning', 2),
       ('Mace +2', 'Melee', 6, 'Bludgeoning', 2),
       ('Axe +2', 'Melee', 6, 'Slashing', 2),
       ('Greataxe +2', 'Melee', 12, 'Slashing', 2),
       ('Spear +2', 'Melee', 6, 'Piercing', 2),
       ('Staff +2', 'Melee', 4, 'Bludgeoning', 2),
       ('Scimitar +2', 'Melee', 6, 'Slashing', 2)
;

-- +3 normal melee attacks
INSERT INTO attacks (name, attack_type, die_size, damage_type, enhancement_bonus)
VALUES ('Shortsword +3', 'Melee', 6, 'Slashing', 3),
       ('Longsword +3', 'Melee', 8, 'Slashing', 3),
       ('Dagger +3', 'Melee', 4, 'Piercing', 3),
       ('Club +3', 'Melee', 4, 'Bludgeoning', 3),
       ('Greatclub +3', 'Melee', 8, 'Bludgeoning', 3),
       ('Mace +3', 'Melee', 6, 'Bludgeoning', 3),
       ('Axe +3', 'Melee', 6, 'Slashing', 3),
       ('Greataxe +3', 'Melee', 12, 'Slashing', 3),
       ('Spear +3', 'Melee', 6, 'Piercing', 3),
       ('Staff +3', 'Melee', 4, 'Bludgeoning', 3),
       ('Scimitar +3', 'Melee', 6, 'Slashing', 3)
;

-- Melee that roll 2 attack die
INSERT INTO attacks (name, attack_type, die_size, dice_count, damage_type)
VALUES ('Greatsword', 'Melee', 6, 2,'Slashing'),
       ('Maul' , 'Melee', 6, 2,'Bludgeoning')
;

-- +1 Melee that roll 2 attack die
INSERT INTO attacks (name, attack_type, die_size, dice_count, damage_type, enhancement_bonus)
VALUES ('Greatsword +1', 'Melee', 6, 2,'Slashing', 1),
       ('Maul +1' , 'Melee', 6, 2,'Bludgeoning', 1)
;

-- +2 Melee that roll 2 attack die
INSERT INTO attacks (name, attack_type, die_size, dice_count, damage_type, enhancement_bonus)
VALUES ('Greatsword +2', 'Melee', 6, 2,'Slashing', 2),
       ('Maul +2' , 'Melee', 6, 2,'Bludgeoning', 2)
;

-- +3 Melee that roll 2 attack die
INSERT INTO attacks (name, attack_type, die_size, dice_count, damage_type, enhancement_bonus)
VALUES ('Greatsword +3', 'Melee', 6, 2,'Slashing', 3),
       ('Maul +3' , 'Melee', 6, 2,'Bludgeoning', 3)
;

--Ranged Weapons
INSERT INTO attacks (name, attack_type, die_size, damage_type, normal_range_value, long_range_value)
VALUES ('Short Bow', 'Ranged',6, 'Piercing',
        80,320),
       ('Long Bow', 'Ranged' , 8, 'Piercing',
        150,600),
       ('Crossbow, Light', 'Ranged', 8, 'Piercing',
        80,320),
       ('Crossbow, Heavy', 'Ranged', 10, 'Piercing',
        100,400),
       ('Javelin', 'Ranged', 6, 'Piercing',
        30,120),
       ('Sling', 'Ranged', 4, 'Piercing',
         30,120)
;

-- +1 Ranged Weapons
INSERT INTO attacks (name, attack_type, die_size, damage_type, normal_range_value, long_range_value, enhancement_bonus)
VALUES ('Short Bow +1', 'Ranged',6, 'Piercing',
        80,320, 1),
       ('Long Bow +1', 'Ranged' , 8, 'Piercing',
        150,600, 1),
       ('Crossbow, Light +1', 'Ranged', 8, 'Piercing',
        80,320,1),
       ('Crossbow, Heavy +1', 'Ranged', 10, 'Piercing',
        100,400,1),
       ('Javelin +1', 'Ranged', 6, 'Piercing',
        30,120,1),
       ('Sling +1', 'Ranged', 4, 'Piercing',
        30,120,1)
;

-- +2 Ranged Weapons
INSERT INTO attacks (name, attack_type, die_size, damage_type, normal_range_value, long_range_value, enhancement_bonus)
VALUES ('Short Bow +2', 'Ranged',6, 'Piercing',
        80,320, 2),
       ('Long Bow +2', 'Ranged' , 8, 'Piercing',
        150,600, 2),
       ('Crossbow, Light +2', 'Ranged', 8, 'Piercing',
        80,320,2),
       ('Crossbow, Heavy +2', 'Ranged', 10, 'Piercing',
        100,400,2),
       ('Javelin +2', 'Ranged', 6, 'Piercing',
        30,120,2),
       ('Sling +2', 'Ranged', 4, 'Piercing',
        30,120,2)
;

-- +3 Ranged Weapons
INSERT INTO attacks (name, attack_type, die_size, damage_type, normal_range_value, long_range_value, enhancement_bonus)
VALUES ('Short Bow +3', 'Ranged',6, 'Piercing',
        80,320, 3),
       ('Long Bow +3', 'Ranged' , 8, 'Piercing',
        150,600, 3),
       ('Crossbow, Light +3', 'Ranged', 8, 'Piercing',
        80,320,3),
       ('Crossbow, Heavy +3', 'Ranged', 10, 'Piercing',
        100,400,3),
       ('Javelin +3', 'Ranged', 6, 'Piercing',
        30,120,3),
       ('Sling +3', 'Ranged', 4, 'Piercing',
        30,120,3)
;

-- Weird weapons
INSERT INTO attacks (name, attack_type, die_size, dice_count,
                     damage_type, normal_range_value, long_range_value)
VALUES ('Hex Stick', 'Ranged' , 8, 2,
        'Psychic', 60, 60)
;
INSERT INTO attacks (name, attack_type, die_size, dice_count,
                     damage_type, normal_range_value, long_range_value)
VALUES ('Tree Club', 'Melee' , 8, 3,
        'Bludgeoning', 10, 10)
;
INSERT INTO attacks (name, attack_type, die_size, dice_count,
                     damage_type, normal_range_value, long_range_value)
VALUES ('Trash Lob', 'Ranged' , 10, 2,
        'Bludgeoning', 60, 240)
;
INSERT INTO attacks (name, attack_type, die_size, dice_count,
                     damage_type, normal_range_value, long_range_value)
VALUES ('Rock Launch', 'Ranged' , 6, 1,
        'Bludgeoning', 60, 60)
;
INSERT INTO attacks (name, attack_type, die_size, dice_count,
                     damage_type)
VALUES ('Burn', 'Melee' , 6, 2,
        'Fire')
;

-- natural attacks *die size is almost ALWAYS overwritten*
-- for natural attacks that do more than 1 die, that is changed in upsert_mob_attacks.sql
INSERT INTO attacks (name, attack_type, die_size, damage_type)
VALUES  ('Slam', 'Melee', 8, 'Bludgeoning'),
        ('Claw', 'Melee', 4, 'Slashing'),
        ('Bite', 'Melee', 4, 'Piercing'),
        ('Tail', 'Melee', 4, 'Bludgeoning'),
        ('Rend', 'Melee', 6, 'Slashing'),
        ('Sting', 'Melee', 4, 'Piercing'),
        ('Gore', 'Melee', 6, 'Piercing'),
        ('Beak', 'Melee', 4, 'Piercing')

;
