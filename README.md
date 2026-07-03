# Music Analytics — Spotify Tracks Analysis

A SQL + Python analysis of 114,000 Spotify tracks across 125 genres, exploring
what audio features and genre patterns correlate with track popularity.

## Dataset
**Source:** maharshipandya/spotify-tracks-dataset (Hugging Face / Kaggle)
- 114,000 tracks, 20 columns
- Audio features: danceability, energy, loudness, valence, tempo, acousticness
- Metadata: artists, album, track name, genre, popularity (0-100)

## Tools Used
- **SQL (SQLite)** — 8 analytical queries for pattern discovery
- **Python** — pandas, matplotlib, seaborn
- **Jupyter Notebook** — interactive analysis and charts

## Key Findings
- **pop-film and k-pop** are the highest popularity genres (59.3 and 57.0 avg)
  while iranian and romance score near zero (2.2 and 3.2)
- **Chart-topping tracks are louder and more danceable** — tracks scoring 76-100
  average -6.37 dB loudness vs -8.76 dB for low popularity tracks
- **Acousticness drops sharply** as popularity increases — chart-topping tracks
  are significantly less acoustic than low popularity ones
- **Explicit tracks outscore non-explicit** on average (36.5 vs 32.9 popularity)
  and have noticeably higher energy (0.721 vs 0.634)
- **The Beatles have the most tracks (279)** but Olivia Rodrigo has the highest
  average popularity (87.4) — volume and popularity are completely different lists
- **Tempo barely affects popularity** — all four tempo bands fall within 2 points
  of each other, suggesting tempo alone is not a driver of success