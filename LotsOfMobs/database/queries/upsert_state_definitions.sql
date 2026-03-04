INSERT INTO state_definitions (name, description)
VALUES ('Advantage', 'Roll an additional d20 and take the higher result'),
       ('Disadvantage', 'Roll an additional d20 and take the lower result'),
       ('Blinded', 'A blinded creature cannot see and automatically fails ' ||
        'any ability check that requires sight. Attack rolls against the creature have advantage, ' ||
        'and the creature''s attack rolls have disadvantage.'),
       ('Charmed', 'A charmed creature cannot attack the charmer or target the charmer with harmful ' ||
        'abilities or magical effects. The charmer has advantage on any ability check to interact socially with the creature.'),
       ('Deafened', 'A deafened creature cannot hear and automatically ' ||
        'fails any ability check that requires hearing.'),
       ('Frightened', 'A frightened creature has disadvantage on ability checks and attack ' ||
        'rolls while the source of its fear is within line of sight. The creature cannot willingly move closer ' ||
        'to the source of its fear.'),
       ('Grappled', 'A grappled creature speed becomes 0, and it cant benefit from any bonus to its speed.'),
       ('Incapacitated', 'An incapacitated creature cannot take actions or reactions'),
       ('Invisible', 'An invisible creature is impossible to see without the aid of magic ' ||
        'or a special sense. For the purpose of hiding, the creature is heavily obscured. The creature location can be ' ||
        'detected by any noise it makes or any tracks it leaves. Attack rolls against the creature have disadvantage, ' ||
        'and the creature''s attack rolls have advantage.'),
       ('Paralyzed', 'A paralyzed creature is incapacitated and cannot move or speak. ' ||
        'The creature automatically fails Strength and Dexterity saving throws. Attack rolls against the creature have advantage.' ||
        'Any attack that hits the creature is a critical hit if the attacker is within 5 feet of the creature.'),
       ('Petrified', 'A petrified creature is transformed, along with any nonmagical object it is ' ||
        'wearing or carrying, into a solid inanimate substance (usually stone). ' ||
        'Its weight increases by a factor of ten, and it ceases aging. The creature is incapacitated, ' ||
        'cannot move or speak, and is unaware of its surroundings. Attack rolls against the creature have advantage.' ||
        'The creature automatically fails Strength and Dexterity saving throws. The creature has resistance to all damage.' ||
        'The creature is immune to poison and disease, although a poison or disease already in its system is suspended, not neutralized.'),
       ('Poisoned', 'A poisoned creature has disadvantage on attack rolls and ability checks.'),
       ('Prone', 'The creature has disadvantage on attack rolls. An attack roll against the creature ' ||
        'has advantage if the attacker is within 5 feet of the creature. Otherwise, the attack roll has disadvantage.'),
       ('Exhaustion 1', 'Disadvantage on ability checks'),
       ('Exhaustion 2', 'Speed halved'),
       ('Exhaustion 3', 'Disadvantage on attack rolls and saving throws'),
       ('Exhaustion 4', 'Hit point maximum halved'),
       ('Exhaustion 5', 'Speed reduced to 0'),
       ('Exhaustion 6', 'Death')

;