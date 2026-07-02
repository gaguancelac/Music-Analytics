import sqlite3

conn = sqlite3.connect('data/spotify.db')

queries = [
    # 1. Top 15 genres by popularity
    """SELECT track_genre, COUNT(*) AS track_count, ROUND(AVG(popularity), 1) AS avg_popularity
    FROM tracks GROUP BY track_genre HAVING COUNT(*) >= 200
    ORDER BY avg_popularity DESC LIMIT 15""",

    # 2. Bottom 15 genres by popularity
    """SELECT track_genre, COUNT(*) AS track_count, ROUND(AVG(popularity), 1) AS avg_popularity
    FROM tracks GROUP BY track_genre HAVING COUNT(*) >= 200
    ORDER BY avg_popularity ASC LIMIT 15""",

    # 3. Audio features by popularity tier
    """SELECT CASE WHEN popularity = 0 THEN '0 unreleased'
    WHEN popularity BETWEEN 1 AND 25 THEN '1-25 low'
    WHEN popularity BETWEEN 26 AND 50 THEN '26-50 moderate'
    WHEN popularity BETWEEN 51 AND 75 THEN '51-75 popular'
    ELSE '76-100 chart-topping' END AS popularity_tier,
    COUNT(*) AS track_count,
    ROUND(AVG(danceability), 3) AS avg_danceability,
    ROUND(AVG(energy), 3) AS avg_energy,
    ROUND(AVG(valence), 3) AS avg_valence,
    ROUND(AVG(loudness), 2) AS avg_loudness_db
    FROM tracks GROUP BY popularity_tier ORDER BY MIN(popularity)""",

    # 4. Most prolific artists
    """SELECT artists, COUNT(*) AS track_count, ROUND(AVG(popularity), 1) AS avg_popularity
    FROM tracks GROUP BY artists ORDER BY track_count DESC LIMIT 15""",

    # 5. Highest average popularity artists (min 5 tracks)
    """SELECT artists, COUNT(*) AS track_count, ROUND(AVG(popularity), 1) AS avg_popularity
    FROM tracks GROUP BY artists HAVING COUNT(*) >= 5
    ORDER BY avg_popularity DESC LIMIT 15""",

    # 6. Explicit vs non-explicit
    """SELECT explicit, COUNT(*) AS track_count,
    ROUND(AVG(popularity), 1) AS avg_popularity,
    ROUND(AVG(energy), 3) AS avg_energy
    FROM tracks GROUP BY explicit""",

    # 7. Tempo bands vs popularity
    """SELECT CASE WHEN tempo < 80 THEN 'Slow under 80 BPM'
    WHEN tempo BETWEEN 80 AND 119 THEN 'Mid 80-119 BPM'
    WHEN tempo BETWEEN 120 AND 149 THEN 'Upbeat 120-149 BPM'
    ELSE 'Fast 150+ BPM' END AS tempo_band,
    COUNT(*) AS track_count, ROUND(AVG(popularity), 1) AS avg_popularity
    FROM tracks GROUP BY tempo_band ORDER BY avg_popularity DESC""",

    # 8. Top 10 loudest genres
    """SELECT track_genre, ROUND(AVG(loudness), 2) AS avg_loudness_db,
    ROUND(AVG(energy), 3) AS avg_energy, COUNT(*) AS track_count
    FROM tracks GROUP BY track_genre HAVING COUNT(*) >= 200
    ORDER BY avg_loudness_db DESC LIMIT 10""",
]

titles = [
    "Top 15 genres by popularity",
    "Bottom 15 genres by popularity",
    "Audio features by popularity tier",
    "Most prolific artists",
    "Highest avg popularity artists",
    "Explicit vs non-explicit",
    "Tempo bands vs popularity",
    "Top 10 loudest genres",
]

for i, (title, stmt) in enumerate(zip(titles, queries), 1):
    print(f"\n{'='*60}")
    print(f"Query {i}: {title}")
    print('='*60)
    cur = conn.execute(stmt)
    cols = [d[0] for d in cur.description]
    rows = cur.fetchall()
    print(' | '.join(cols))
    print('-'*60)
    for r in rows:
        print(' | '.join(str(x) for x in r))

conn.close()
print("\nDone.")