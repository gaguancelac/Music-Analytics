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

-- 5. Artists with highest average popularity (min 5 tracks)
SELECT
    artists,
    COUNT(*) AS track_count,
    ROUND(AVG(popularity), 1) AS avg_popularity
FROM tracks
GROUP BY artists
HAVING COUNT(*) >= 5
ORDER BY avg_popularity DESC
LIMIT 15;

-- 6. Explicit vs non-explicit tracks
SELECT
    explicit,
    COUNT(*) AS track_count,
    ROUND(AVG(popularity), 1) AS avg_popularity,
    ROUND(AVG(energy), 3) AS avg_energy,
    ROUND(AVG(speechiness), 3) AS avg_speechiness
FROM tracks
GROUP BY explicit;

-- 7. Danceability vs energy quadrants
WITH medians AS (
    SELECT
        (SELECT danceability FROM tracks ORDER BY danceability LIMIT 1
            OFFSET (SELECT COUNT(*) FROM tracks) / 2) AS median_dance,
        (SELECT energy FROM tracks ORDER BY energy LIMIT 1
            OFFSET (SELECT COUNT(*) FROM tracks) / 2) AS median_energy
)
SELECT
    CASE WHEN danceability >= (SELECT median_dance FROM medians)
        THEN 'High Dance' ELSE 'Low Dance' END AS dance_level,
    CASE WHEN energy >= (SELECT median_energy FROM medians)
        THEN 'High Energy' ELSE 'Low Energy' END AS energy_level,
    COUNT(*) AS track_count,
    ROUND(AVG(popularity), 1) AS avg_popularity
FROM tracks
GROUP BY dance_level, energy_level
ORDER BY avg_popularity DESC;

-- 8. Genre diversity: does spanning more genres help popularity?
SELECT
    genre_count,
    COUNT(*) AS num_artists,
    ROUND(AVG(avg_popularity), 1) AS avg_popularity_of_group
FROM (
    SELECT
        artists,
        COUNT(DISTINCT track_genre) AS genre_count,
        AVG(popularity) AS avg_popularity
    FROM tracks
    GROUP BY artists
    HAVING COUNT(*) >= 3
) artist_stats
GROUP BY genre_count
ORDER BY genre_count;

-- 9. Top 10 loudest genres
SELECT
    track_genre,
    ROUND(AVG(loudness), 2) AS avg_loudness_db,
    ROUND(AVG(energy), 3) AS avg_energy,
    COUNT(*) AS track_count
FROM tracks
GROUP BY track_genre
HAVING COUNT(*) >= 200
ORDER BY avg_loudness_db DESC
LIMIT 10;

-- 10. Tempo bands vs popularity
SELECT
    CASE
        WHEN tempo < 80 THEN 'Slow (<80 BPM)'
        WHEN tempo BETWEEN 80 AND 119 THEN 'Mid (80-119 BPM)'
        WHEN tempo BETWEEN 120 AND 149 THEN 'Upbeat (120-149 BPM)'
        ELSE 'Fast (150+ BPM)'
    END AS tempo_band,
    COUNT(*) AS track_count,
    ROUND(AVG(popularity), 1) AS avg_popularity
FROM tracks
GROUP BY tempo_band
ORDER BY avg_popularity DESC;