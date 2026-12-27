
SELECT
    EXTRACT(YEAR FROM "date") AS year,
    COUNT(*) AS total_matches
FROM atp_tennis_raw
GROUP BY year
ORDER BY year;