-- 1. The top 15 genres by average popularity
SELECT 
    track_genre, 
    COUNT(*) AS track_count, 
    ROUND(AVG(popularity), 1) AS avg_popularity
FROM tracks
GROUP BY track_genre
HAVING COUNT(*) >= 200
ORDER BY avg_popularity DESC
LIMIT 15;

-- 2. The bottom 15 genres by average popularity
SELECT
    track_genre,
    COUNT(*) AS track_count,
    ROUND(AVG(popularity), 1) AS avg_popularity
FROM tracks
GROUP BY track_genre
HAVING COUNT(*) >= 200
ORDER BY avg_popularity ASC
LIMIT 15;