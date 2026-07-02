import sqlite3
import pandas as pd
from pathlib import Path

CSV_PATH = Path("data/spotify_tracks.csv")
DB_PATH = Path("data/spotify.db")

def main():
    print(f"Reading {CSV_PATH} ...")
    df = pd.read_csv(CSV_PATH)

    if "Unnamed: 0" in df.columns:
        df = df.drop(columns=["Unnamed: 0"])

    df = df.dropna(subset=["track_name", "artists"])

    print(f"Loaded {len(df):,} rows, {len(df.columns)} columns.")

    conn = sqlite3.connect(DB_PATH)
    df.to_sql("tracks", conn, if_exists="replace", index=False)

    conn.execute("CREATE INDEX IF NOT EXISTS idx_genre ON tracks(track_genre)")
    conn.execute("CREATE INDEX IF NOT EXISTS idx_popularity ON tracks(popularity)")
    conn.execute("CREATE INDEX IF NOT EXISTS idx_artists ON tracks(artists)")
    conn.commit()
    conn.close()

    print(f"Done. Database written to {DB_PATH}")

if __name__ == "__main__":
    main()