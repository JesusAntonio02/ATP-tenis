
SELECT
    "surface",
    COUNT(*) AS total_matches
FROM atp_tennis_raw
GROUP BY "surface"
ORDER BY total_matches DESC;