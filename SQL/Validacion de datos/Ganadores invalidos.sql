
-- 3. Validate match winners

SELECT COUNT(*) AS invalid_winners
FROM atp_tennis_raw
WHERE "winner" <> "player_1"
  AND "winner" <> "player_2";