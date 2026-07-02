import sqlite3

conn = sqlite3.connect('data/spotify.db')
sql = open('sql/queries.sql').read()

blocks = [s.strip() for s in sql.split(';') if s.strip() and not s.strip().startswith('--')]

for i, stmt in enumerate(blocks, 1):
    cur = conn.execute(stmt)
    cols = [d[0] for d in cur.description]
    rows = cur.fetchall()
    print(f'--- Query {i} ---')
    print(' | '.join(cols))
    for r in rows:
        print(' | '.join(str(x) for x in r))
    print()

conn.close()