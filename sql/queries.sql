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

-- 3. Audio feature averages by popularity tier
SELECT
    CASE
        WHEN popularity = 0 THEN '0 (unreleased/no plays)'
        WHEN popularity BETWEEN 1 AND 25 THEN '1-25 (low)'
        WHEN popularity BETWEEN 26 AND 50 THEN '26-50 (moderate)'
        WHEN popularity BETWEEN 51 AND 75 THEN '51-75 (popular)'
        ELSE '76-100 (chart-topping)'
    END AS popularity_tier,
    COUNT(*) AS track_count,
    ROUND(AVG(danceability), 3) AS avg_danceability,
    ROUND(AVG(energy), 3) AS avg_energy,
    ROUND(AVG(valence), 3) AS avg_valence,
    ROUND(AVG(acousticness), 3) AS avg_acousticness,
    ROUND(AVG(loudness), 2) AS avg_loudness_db,
    ROUND(AVG(tempo), 1) AS avg_tempo_bpm
FROM tracks
GROUP BY popularity_tier
ORDER BY MIN(popularity);

-- 4. Artists with the most tracks (volume leaders)
SELECT
    artists,
    COUNT(*) AS track_count,
    ROUND(AVG(popularity), 1) AS avg_popularity
FROM tracks
GROUP BY artists
ORDER BY track_count DESC
LIMIT 15;