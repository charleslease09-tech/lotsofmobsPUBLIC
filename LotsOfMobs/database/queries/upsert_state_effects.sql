--Advantage
INSERT INTO state_effects(state_id, effect_kind, target)
SELECT sd.id,
       'ROLL_ADVANTAGE',
       'Roll Advantage'
FROM state_definitions sd
;
--Disadvantage
INSERT INTO state_effects(state_id, effect_kind, target)
SELECT sd.id, 'ROLL_DISADVANTAGE', 'Roll Disadvantage'
FROM state_definitions sd
;