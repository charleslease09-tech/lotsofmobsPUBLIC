INSERT INTO mobs (
    name, armor_class, hit_points, size, monster_type,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
 'Goblin', 15, 7, 'Small', 'Humanoid',
 8, 14, 10, 10, 8, 8,
 2, 2,  .25, 50
);

INSERT INTO mobs (
    name, armor_class, hit_points, size, monster_type,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Goblin Hexer', 13, 45, 'Small', 'Fey',
8,16,12,16,10,10,
2, 3, 3, 700
);

INSERT INTO mobs (
    name, armor_class, hit_points, size, monster_type,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Goblin Warrior', 15, 10, 'Small', 'Fey',
8,15,10,10,8,8,
2, 2,.25, 50
);

INSERT INTO mobs (
    name, armor_class, hit_points, size, monster_type,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Goblin Boss', 17,21,'Small', 'Fey',
10,15,10,10,8,10,
2, 2,1, 200
);

INSERT INTO mobs (
    name, armor_class, hit_points, monster_type,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
 'Orc', 13, 15, 'Humanoid',
 16, 12, 16, 7, 11, 10,
 2, 1, .5, 100
);

INSERT INTO mobs (
    name, armor_class, hit_points, monster_type,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Orc War Chief', 16, 93, 'Humanoid',
18,12,18,11,11,16,
2, 1, 4, 1100
);

INSERT INTO mobs(
    name, armor_class, hit_points, movement_speed, monster_type,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating,exp
) VALUES (
 'Zombie', 8, 15, 20, 'Undead',
 13, 6, 16, 3, 6, 5,
 2, -2, .25,50
);

INSERT INTO mobs (
    name, armor_class, hit_points, size, monster_type,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Ogre Zombie', 8, 85, 'Large', 'Undead',
19,6,18,3,6,5,
2,-2,2, 450
);

INSERT INTO mobs(
    name, armor_class, hit_points, size,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Kobold', 12, 5, 'Small',
 7, 15, 9 , 8, 7, 8,
 2, 2, .125,25
);

INSERT INTO mobs(
    name, armor_class, hit_points, size,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Kobold Warrior',14,7, 'Small',
7,15,9,8,7,8,
2,2,.125,25
);

INSERT INTO mobs(
    name, armor_class, hit_points, size,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Kobold Scale Sorcerer',15,27,'Small',
7,15,14,10,9,14,
2,2,1,200
);

INSERT INTO mobs(
    name, armor_class, hit_points, monster_type,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Cultist', 12, 9, 'Humanoid',
 11, 12, 10, 10, 11, 10,
1, 1, .125,25
);

INSERT INTO mobs(
    name, armor_class, hit_points, monster_type,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Bandit', 12, 11, 'Humanoid',
11, 12, 12, 10, 10, 10,
1, 1, .125, 25
);

INSERT INTO mobs(
    name, armor_class, hit_points, monster_type,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Bandit Captain', 15, 52, 'Humanoid',
15, 16, 14, 14, 11, 14,
2, 3, 2, 450
);

INSERT INTO mobs(
    name, armor_class, hit_points, monster_type, size,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Troll',15, 94, 'Giant','Large',
18, 13, 20, 7, 9, 7,
3, 1, 5, 1800
);

INSERT INTO mobs(
    name, armor_class, hit_points, monster_type, size, movement_speed,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Troll Limb',13, 14, 'Giant','Small', 20,
18, 12, 10, 1, 9, 1,
2, 1, .5, 100
);

INSERT INTO mobs(
    name, armor_class, hit_points, movement_speed, monster_type, size,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Hill Giant', 13, 105, 40, 'Giant', 'Large',
21, 8, 19, 5, 9, 6,
3, 2, 5, 1800
);

INSERT INTO mobs(
    name, armor_class, hit_points, monster_type,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Skeleton', 14, 13, 'Undead',
10,16,15,6,8,5,
2, 3, .25, 50
);

INSERT INTO mobs(
    name, armor_class, hit_points, monster_type, size,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Giant Skeleton', 14, 13, 'Undead', 'Large',
21,10,20,4,6,6,
3, 0, 7, 2900
);

INSERT INTO mobs(
    name, armor_class, hit_points, movement_speed,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Wolf', 12, 11, 40,
14, 15,12,3,12,6,
2,2,.25, 50
);

INSERT INTO mobs(
    name, armor_class, hit_points, movement_speed, size,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Dire Wolf', 14, 22, 50, 'Large',
17,15,15,3,12,7,
2,2,1, 100
);

INSERT INTO mobs(
    name, armor_class, hit_points, movement_speed, monster_type, size,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Imp',13,10, 20, 'Fiend', 'Small',
6,17,13,11,12,14,
2,3,1, 100
);

INSERT INTO mobs(
    name, armor_class, hit_points, movement_speed,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Boar', 11,13, 40,
13,11,14,2,9,5,
2,0,.25, 50
);

INSERT INTO mobs(
    name, armor_class, hit_points, movement_speed, monster_type, size,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Owlbear',13,59, 40, 'Monstrosity', 'Large',
20,12,17,3,12,7,
2,1,3, 700
);

INSERT INTO mobs(
    name, armor_class, hit_points, monster_type, size,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Earth Elemental', 17,147, 'Elemental', 'Large',
20,8,20,5,10,5,
3,-1,5, 1800
);

INSERT INTO mobs(
    name, armor_class, hit_points, monster_type, size,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Water Elemental', 14,114, 'Elemental', 'Large',
18,14,18,5,10,8,
3,2,5, 1800
);

INSERT INTO mobs(
    name, armor_class, hit_points, movement_speed, monster_type, size,
    str_score, dex_score, con_score, int_score, wis_score, cha_score,
    proficiency_bonus, initiative_bonus, challenge_rating, exp
) VALUES (
'Fire Elemental', 13,93, 50, 'Elemental', 'Large',
10,17,16,6,10,7,
3,3,5, 1800
);
