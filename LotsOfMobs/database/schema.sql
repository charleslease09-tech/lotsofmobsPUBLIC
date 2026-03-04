PRAGMA foreign_keys = ON;
PRAGMA journal_mode = WAL;

-- Player characters (manual entry from GUI)
CREATE TABLE IF NOT EXISTS player_characters (
    id        INTEGER PRIMARY KEY AUTOINCREMENT,
    name      TEXT NOT NULL,
    hp        INTEGER NOT NULL,
    ac        INTEGER NOT NULL,
    UNIQUE(name)
);

CREATE INDEX IF NOT EXISTS idx_player_characters_name ON player_characters(name);

-- Session tables: current party for targeting
CREATE TABLE IF NOT EXISTS player_sessions (
    id         INTEGER PRIMARY KEY AUTOINCREMENT,
    created_at TEXT NOT NULL DEFAULT (datetime('now')),
    is_active  INTEGER NOT NULL DEFAULT 1 CHECK (is_active IN (0, 1))
);

CREATE INDEX IF NOT EXISTS idx_player_sessions_active ON player_sessions(is_active);

-- players in current session
CREATE TABLE IF NOT EXISTS session_players (
    session_id INTEGER NOT NULL,
    player_id  INTEGER NOT NULL,
    excluded   INTEGER NOT NULL DEFAULT 0 CHECK (excluded IN (0, 1)),
    PRIMARY KEY (session_id, player_id),
    FOREIGN KEY (session_id) REFERENCES player_sessions(id) ON DELETE CASCADE,
    FOREIGN KEY (player_id)  REFERENCES player_characters(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_session_players_session ON session_players(session_id);

CREATE TABLE IF NOT EXISTS encounter_mobs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,

    -- which mob template this instance came from
    mob_id INTEGER NOT NULL,

    -- snapshot / runtime values
    random_name TEXT Default 'Dale',
    max_hp INTEGER NOT NULL,
    current_hp INTEGER NOT NULL,
    armor_class INTEGER NOT NULL,
    notes TEXT,

    session_id INTEGER NOT NULL DEFAULT 0,
    session_name TEXT DEFAULT 'For a more descriptive session, please rename this encounter.',

    FOREIGN KEY (mob_id) REFERENCES mobs(id) ON DELETE RESTRICT
);

CREATE INDEX IF NOT EXISTS idx_encounter_mobs_mob_id ON encounter_mobs(mob_id);

-- Core mobs
CREATE TABLE IF NOT EXISTS mobs (
    id               INTEGER PRIMARY KEY AUTOINCREMENT,
    name             TEXT NOT NULL UNIQUE,
    armor_class      INTEGER NOT NULL,
    hit_points       INTEGER NOT NULL,
    size             TEXT NOT NULL CHECK (size IN ('Tiny','Small','Medium','Large','Huge','Gargantuan')) DEFAULT 'Medium',
    monster_type     TEXT NOT NULL CHECK (monster_type IN ('Aberration' , 'Beast' , 'Celestial' , 'Construct' , 'Dragon' ,
                                                           'Elemental' , 'Fey' , 'Fiend' , 'Giant' , 'Humanoid' , 'Monstrosity' , 'Ooze' , 'Plant', 'Undead')) DEFAULT 'Beast',
    movement_speed   INTEGER NOT NULL DEFAULT 30,
    initiative_bonus INTEGER NOT NULL DEFAULT 0,
    str_score        INTEGER NOT NULL DEFAULT 10,
    dex_score        INTEGER NOT NULL DEFAULT 10,
    con_score        INTEGER NOT NULL DEFAULT 10,
    int_score        INTEGER NOT NULL DEFAULT 10,
    wis_score        INTEGER NOT NULL DEFAULT 10,
    cha_score        INTEGER NOT NULL DEFAULT 10,
    proficiency_bonus INTEGER NOT NULL DEFAULT 0,
    challenge_rating FLOAT NOT NULL DEFAULT .25,
    exp              INTEGER NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_mobs_name ON mobs(name);
CREATE INDEX IF NOT EXISTS idx_mobs_type ON mobs(monster_type);
CREATE INDEX IF NOT EXISTS idx_mobs_cr ON mobs(challenge_rating);

-- States definitions only (e.g. "Exhausted", "Charmed", "Frightened")
CREATE TABLE IF NOT EXISTS state_definitions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE,          -- 'Blinded', 'Advantage', 'Disadvantage'
    description TEXT
);

CREATE INDEX IF NOT EXISTS idx_states_name ON state_definitions(name);

CREATE TABLE IF NOT EXISTS state_effects (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    state_id INTEGER NOT NULL,

    -- what kind of effect is it?
    effect_kind TEXT NOT NULL CHECK (effect_kind IN (
        'STAT_ADD',          -- add to a numeric stat
        'STAT_SET',          -- override stat
        'ROLL_ADVANTAGE',    -- advantage on a roll category
        'ROLL_DISADVANTAGE', -- disadvantage on a roll category
        'ROLL_CANNOT',       -- cannot make this roll/category
        'MOVE_CANNOT',       -- Set movement speed to 0
        'ATTACK_CANNOT',     -- Set its attack to NONE (e,g, for a flying mob)
        'CAST_CANNOT'        -- Cannot cast spells (e,g, Ran out of spells, in Silence Aura)
     )),

    -- what does it target?
     target TEXT NOT NULL,  -- e,g, 'ac', 'to_hit', 'attack_roll', 'dex_save', 'perception_check'

    -- numeric payload for STAT_* effects
     value INTEGER,         -- e,g, +2, -10, set-to value, etc.

     FOREIGN KEY (state_id) REFERENCES state_definitions(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_state_effects_state ON state_effects(state_id);

CREATE TABLE IF NOT EXISTS passives (
    id               INTEGER PRIMARY KEY AUTOINCREMENT,
    passive_name     TEXT NOT NULL,
    description      TEXT NOT NULL,
    UNIQUE (passive_name)
);

CREATE TABLE IF NOT EXISTS mob_passives (
    mob_id     INTEGER NOT NULL,
    passive_id INTEGER NOT NULL,
    PRIMARY KEY (mob_id, passive_id),
    FOREIGN KEY (mob_id) REFERENCES mobs(id) ON DELETE CASCADE,
    FOREIGN KEY (passive_id) REFERENCES passives(id) ON DELETE RESTRICT
);

CREATE INDEX IF NOT EXISTS idx_mob_passives_mob ON mob_passives(mob_id);

CREATE TABLE IF NOT EXISTS immunities (
    id            INTEGER PRIMARY KEY AUTOINCREMENT,
    category      TEXT NOT NULL CHECK (category IN ('Damage', 'Condition', 'Special')),
    immunity_name TEXT NOT NULL,
    UNIQUE (category, immunity_name)
);

CREATE TABLE IF NOT EXISTS mob_immunities (
    mob_id      INTEGER NOT NULL,
    immunity_id INTEGER NOT NULL,
    PRIMARY KEY (mob_id, immunity_id),
    FOREIGN KEY (mob_id) REFERENCES mobs(id) ON DELETE CASCADE,
    FOREIGN KEY (immunity_id) REFERENCES immunities(id) ON DELETE RESTRICT
);

-- Attack catalog: All attacks based on weapons. See upsert_attacks.sql as an example of how to populate this table
CREATE TABLE IF NOT EXISTS attacks (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    name        TEXT NOT NULL UNIQUE,  -- "Shortsword"
    attack_type TEXT NOT NULL CHECK (attack_type IN ('Melee','Ranged')),
    dice_count  INTEGER NOT NULL DEFAULT 1 CHECK (dice_count >= 1),
    die_size    INTEGER NOT NULL CHECK (die_size IN (4, 6, 8, 10, 12)),
    damage_type TEXT NOT NULL CHECK (damage_type IN ('Bludgeoning','Piercing','Slashing', 'Acid', 'Fire', 'Cold',
                                                    'Poison', 'Necrotic', 'Radiant', 'Force', 'Thunder', 'Lightning',
                                                    'Psychic')),
    normal_range_value INTEGER NOT NULL DEFAULT 5,
    long_range_value INTEGER NOT NULL DEFAULT 5,
    enhancement_bonus INTEGER NOT NULL DEFAULT 0
);

CREATE INDEX IF NOT EXISTS idx_attacks_type ON attacks(attack_type);

-- Reusable modifier definition (e.g. "+1 Fire", "Flametongue", "Frost", etc.)
CREATE TABLE IF NOT EXISTS attack_modifiers (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE,

    -- Optional numeric bonuses that apply to the whole attack roll
    to_hit_bonus INTEGER NOT NULL DEFAULT 0,
    flat_damage_bonus INTEGER NOT NULL DEFAULT 0,

    notes TEXT
);

CREATE INDEX IF NOT EXISTS idx_attack_modifiers_name ON attack_modifiers(name);

-- Extra damage that a modifier adds (supports multiple components/types)
CREATE TABLE IF NOT EXISTS attack_modifier_damage_components (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    modifier_id INTEGER NOT NULL,
    sort_order INTEGER NOT NULL DEFAULT 0,

    dice_count INTEGER CHECK (dice_count IS NULL OR dice_count >= 1),
    die_size INTEGER CHECK (die_size IS NULL OR die_size IN (4,6,8,10,12,20)),
    flat_bonus INTEGER NOT NULL DEFAULT 0,

    damage_type TEXT NOT NULL CHECK (damage_type IN (
      'Bludgeoning','Piercing','Slashing',
      'Acid','Fire','Cold','Poison','Necrotic','Radiant','Force','Thunder','Lightning','Psychic'
)),

    FOREIGN KEY (modifier_id) REFERENCES attack_modifiers(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_attack_mod_dmg_components_mod
    ON attack_modifier_damage_components(modifier_id);

-- Mob-specific attacks
CREATE TABLE IF NOT EXISTS mob_attacks(
    id                INTEGER PRIMARY KEY AUTOINCREMENT,
    mob_id            INTEGER NOT NULL,
    attack_id         INTEGER NOT NULL,
    ability_modifier  INTEGER NOT NULL, -- After converted to its + or - value, 10 = 0, 12 = +1, 14 = +2, etc.
    proficiency_bonus INTEGER NOT NULL DEFAULT 0, --Will be overwritten by default.
    to_hit_override   INTEGER NOT NULL DEFAULT 0, --Only used if the DM hates the players.
    range_results TEXT NOT NULL DEFAULT '5 FT', --Will be overwritten by ranged attacks.

    damage_dice_count INTEGER DEFAULT NULL CHECK (damage_dice_count IS NULL OR damage_dice_count >= 1) DEFAULT 1,
    damage_die_size   INTEGER DEFAULT NULL CHECK (damage_die_size IS NULL OR damage_die_size IN (4, 6, 8, 10, 12)),

    FOREIGN KEY (mob_id) REFERENCES mobs(id) ON DELETE CASCADE,
    FOREIGN KEY (attack_id) REFERENCES attacks(id) ON DELETE RESTRICT,
    UNIQUE (mob_id, attack_id)
);

CREATE INDEX IF NOT EXISTS idx_mob_attacks_mob ON mob_attacks(mob_id);

-- Apply modifiers to a specific mob's attack instance
-- (so one goblin can have a fire sword, another just a normal sword)
CREATE TABLE IF NOT EXISTS mob_attack_modifiers (
    mob_attack_id INTEGER NOT NULL,
    modifier_id INTEGER NOT NULL,

    PRIMARY KEY (mob_attack_id, modifier_id),
    FOREIGN KEY (mob_attack_id) REFERENCES mob_attacks(id) ON DELETE CASCADE,
    FOREIGN KEY (modifier_id) REFERENCES attack_modifiers(id) ON DELETE RESTRICT
);

CREATE INDEX IF NOT EXISTS idx_mob_attack_modifiers_modifier
    ON mob_attack_modifiers(modifier_id);

-- Examples (seed these via a separate upsert_*.sql later; kept here as reference)
-- 1) Create a modifier "+1 Fire" that adds +1 to hit, +1 flat damage, and +1d6 Fire damage:
-- INSERT INTO attack_modifiers (name, to_hit_bonus, flat_damage_bonus, notes)
-- VALUES ('+1 Fire', 1, 1, 'Magic weapon: +1 to hit/+1 damage, adds 1d6 fire');
--
-- INSERT INTO attack_modifier_damage_components (modifier_id, sort_order, dice_count, die_size, flat_bonus, damage_type)
-- SELECT id, 0, 1, 6, 0, 'Fire'
-- FROM attack_modifiers
-- WHERE name = '+1 Fire';
--
-- 2) Apply it to an existing mob_attacks row (replace 123 with the mob_attacks.id you want to enchant):
-- INSERT INTO mob_attack_modifiers (mob_attack_id, modifier_id)
-- VALUES (123, (SELECT id FROM attack_modifiers WHERE name = '+1 Fire'));

-- Spells (still many-to-many)
CREATE TABLE IF NOT EXISTS spells (
    id    INTEGER PRIMARY KEY AUTOINCREMENT,
    name  TEXT NOT NULL UNIQUE,
    range_type TEXT NOT NULL CHECK(range_type IN ('Self', 'Touch', 'Distance', 'Cone')),
    range_value INTEGER NOT NULL CHECK(range_value IN (0, 5, 15, 20, 30, 60, 90, 120, 180, 240, 300, 360, 420, 480, 540, 600))
);

CREATE TABLE IF NOT EXISTS mob_spells (
    mob_id   INTEGER NOT NULL,
    spell_id INTEGER NOT NULL,
    notes    TEXT,
    PRIMARY KEY (mob_id, spell_id),
    FOREIGN KEY (mob_id) REFERENCES mobs(id) ON DELETE CASCADE,
    FOREIGN KEY (spell_id) REFERENCES spells(id) ON DELETE RESTRICT
);

-- A named action on a mob stat block (can be an "Attack" action or "Multiattack" or utility action)
CREATE TABLE IF NOT EXISTS mob_actions (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    mob_id      INTEGER NOT NULL,
    name        TEXT NOT NULL,        -- "Multiattack", "Bite", "Nimble Escape"
    action_type TEXT NOT NULL DEFAULT 'action'
       CHECK (action_type IN ('action','bonus_action','reaction','legendary','lair')),

    description TEXT,                 -- freeform text for non-attack actions, or extra rules
    sort_order  INTEGER NOT NULL DEFAULT 0,

    UNIQUE (mob_id, name),
    FOREIGN KEY (mob_id) REFERENCES mobs(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_mob_actions_mob ON mob_actions(mob_id);

-- Connect an action to one or more mob_attacks (and how many times each is used)
CREATE TABLE IF NOT EXISTS mob_action_attacks (
    mob_action_id INTEGER NOT NULL,
    mob_attack_id INTEGER NOT NULL,

    repeat_count  INTEGER NOT NULL DEFAULT 1 CHECK (repeat_count >= 1),
    sort_order    INTEGER NOT NULL DEFAULT 0,

    PRIMARY KEY (mob_action_id, mob_attack_id),
    FOREIGN KEY (mob_action_id) REFERENCES mob_actions(id) ON DELETE CASCADE,
    FOREIGN KEY (mob_attack_id) REFERENCES mob_attacks(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_action_attacks_action ON mob_action_attacks(mob_action_id);