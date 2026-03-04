SELECT name, challenge_rating
FROM mobs
WHERE challenge_rating <= :remaining
ORDER BY RANDOM()
LIMIT 1