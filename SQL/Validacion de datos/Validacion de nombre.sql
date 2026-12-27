

WITH players AS (
    SELECT player_1 AS player
    FROM atp_tennis_raw

    UNION

    SELECT player_2 AS player
    FROM atp_tennis_raw
)
SELECT
    p1.player AS player_a,
    p2.player AS player_b,
    similarity(p1.player, p2.player) AS similarity
FROM players p1
JOIN players p2
    ON p1.player < p2.player
WHERE similarity(p1.player, p2.player) >= 0.7
