-- Just a catalog of names and descriptions for passives

INSERT INTO passives (passive_name, description)
VALUES
('Sunlight Sensitivity',
'While in sunlight, has Disadvantage on ability checks and attack rolls.'),
('Pack Tactics',
 'Has Advantage on an attack roll against a creature if at least one ally is within 5 feet of the ' ||
 'creature and the ally doesn’t have the Incapacitated condition.'),
('Nimble Escape','Can take the Disengage or ' ||
'Hide action as a bonus action on each of its turns.'),
('Jinx', 'Trigger: Uses Reaction action. A creature the goblin can see ' ||
'hits it with an attack roll. Response—Wisdom Saving Throw: DC 13, the triggering creature. ' ||
'Failure: The attack misses instead.'),
('Aggressive', 'As a bonus action, can move up to its speed toward a hostile ' ||
'creature that it can see.'),
('Gruumshs Fury', 'Deals an extra damage dice when it hits with a weapon attack ' ||
'(included in the attacks).'),
('Battle Cry', '(1/Day). Each creature of choice that is within 30 feet of it, ' ||
'can hear it, and not already affected by Battle Cry gain advantage on attack rolls until ' ||
'the start of the war chief’s next turn. The war chief can then make one attack as a bonus action.'),
('Undead Fortitude', 'If damage reduces Hit Points to 0, it makes a Constitution saving ' ||
'throw (DC 5 plus the damage taken) unless the damage is Radiant or from a Critical Hit. On a successful save, ' ||
'the zombie drops to 1 Hit Point instead'),
('Parry', 'adds 2 to its AC against one melee attack that would hit it. ' ||
'To do so, the captain must see the attacker and be wielding a melee weapon.'),
('Loathsome Limb', 'If the troll ends any turn Bloodied and took 15+ Slashing damage during that turn, ' ||
'one of the troll’s limbs is severed, falls into the troll’s space, and becomes a Troll Limb. ' ||
'The limb acts immediately after the troll’s turn. The troll has 1 Exhaustion level for each missing limb, ' ||
'and it grows replacement limbs the next time it regains Hit Points.')
;
