-- 1. The top genres by average popularity
SELECT track_genre, COUNT(*) AS track_count, ROUND(AVG(popularity), 1) AS avg_popularity
FROM tracks
GROUP BY track_genre
HAVING COUNT(*) >= 200
ORDER BY avg_popularity DESC
LIMIT 15;