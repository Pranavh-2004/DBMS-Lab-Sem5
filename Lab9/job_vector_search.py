import psycopg2
from sentence_transformers import SentenceTransformer
import ast
import math

# ---------- DATABASE CONNECTION ----------
conn = psycopg2.connect(
    dbname="job_recommendation",
    user="pranavhemanth",
    password="",  # if you set a password for your postgres user, put it here
    host="localhost",
    port="5432"
)
cur = conn.cursor()

# ---------- LOAD MODEL ----------
model = SentenceTransformer('all-MiniLM-L6-v2')

# ---------- TASK 2: Insert Jobs ----------
jobs = [
    ("Data Analyst", "Analyze data and build dashboards using Python and SQL."),
    ("BI Developer", "Develop Tableau dashboards and data reports."),
    ("ML Engineer", "Build machine learning models in Python."),
    ("Sales Analyst", "Work on Excel sales data and metrics.")
]

for title, desc in jobs:
    emb = model.encode(desc)
    emb_str = "[" + ",".join(f"{x:.8f}" for x in emb.tolist()) + "]"
    cur.execute(
        "INSERT INTO jobs (title, description, embedding) VALUES (%s, %s, %s::vector)",
        (title, desc, emb_str)
    )
conn.commit()
print("Task 2: Jobs inserted successfully.\n")

# ---------- TASK 3: Read and Display All Jobs ----------
cur.execute("SELECT id, title, description FROM jobs;")
rows = cur.fetchall()
print("All Jobs:")
for r in rows:
    print(f"ID: {r[0]} | Title: {r[1]} | Description: {r[2]}")
print()

# ---------- TASK 4: Update Job (id=2) ----------
new_desc = "Design interactive dashboards with Power BI and SQL"
new_emb = model.encode(new_desc)
new_emb_str = "[" + ",".join(f"{x:.8f}" for x in new_emb.tolist()) + "]"
cur.execute(
    "UPDATE jobs SET description=%s, embedding=%s::vector WHERE id=%s",
    (new_desc, new_emb_str, 2)
)
conn.commit()
print("Task 4: Job ID 2 updated.\n")

# ---------- TASK 5: Delete Job (id=4) ----------
cur.execute("DELETE FROM jobs WHERE id=%s", (4,))
conn.commit()
print("Task 5: Job ID 4 deleted.\n")

# ---------- TASK 6: Vector Search (Python-side similarity to avoid DB casting issues) ----------
query = "Looking for data roles with Python and dashboards"
query_emb = model.encode(query)

# Fetch all jobs and their embeddings as text, then compute similarity in Python
cur.execute("SELECT id, title, description, embedding::text FROM jobs;")
rows = cur.fetchall()

def parse_embedding(text):
    # embedding::text yields a string like "[0.0123, -0.0045, ...]"
    try:
        return [float(x) for x in ast.literal_eval(text)]
    except Exception:
        # fallback: strip brackets and split
        s = text.strip().lstrip('[').rstrip(']')
        return [float(x) for x in s.split(',') if x.strip()]

def cosine_sim(a, b):
    # both a and b are iterables of floats
    dot = 0.0
    na = 0.0
    nb = 0.0
    for x, y in zip(a, b):
        dot += x * y
        na += x * x
        nb += y * y
    if na == 0 or nb == 0:
        return 0.0
    return dot / (math.sqrt(na) * math.sqrt(nb))

candidates = []
for r in rows:
    jid, title, desc, emb_text = r
    emb = parse_embedding(emb_text)
    sim = cosine_sim(query_emb.tolist() if hasattr(query_emb, 'tolist') else list(query_emb), emb)
    candidates.append((sim, jid, title, desc))

# Deduplicate identical job postings by description (keep the highest similarity per description)
best_by_desc = {}
for sim, jid, title, desc in candidates:
    key = desc.strip()
    if key not in best_by_desc or sim > best_by_desc[key][0]:
        best_by_desc[key] = (sim, jid, title)

# Convert to a sorted list by similarity (descending)
distinct_results = sorted(
    ((v[0], v[1], k, v[2]) for k, v in best_by_desc.items()),
    reverse=True,
    key=lambda x: x[0]
)

print("Task 6: Top 3 Similar Jobs:\n")
if distinct_results:
    for sim, jid, desc, title in distinct_results[:3]:
        print(f"ID: {jid} | {title} (Similarity: {sim:.4f})\n   {desc}\n")
else:
    print("No results found. Try increasing data or checking embeddings.\n")
# ---------- CLOSE CONNECTION ----------
cur.close()
conn.close()
print("Connection closed successfully.")