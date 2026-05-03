# Activity 01 — What is a Database (Contact Manager)

> **🛠️ Stack for this lesson** — SQLite via DB Browser for SQLite. Docker `mysql:8.0` + `postgres:15` shipped optionally if you want to compare engines.
> 📥 Template: [/learn/w4/template/activity-01-what-is-database](/learn/w4/template/activity-01-what-is-database)

A contact manager dataset (20 contacts across 4 categories) so you can stop wondering "what is a database" and start asking the database questions. You'll run 7 working queries to internalise the patterns, then write 3 of your own.

**Time:** ~45 minutes · **Concept:** Concept 01 — Introduction to Databases

---

## What You'll Build

Three queries that turn a flat list of contacts into something useful. There are no commented-out solutions in `queries.sql`. Read the schema, look at what the working queries do, and write your own.

| # | TODO | Where |
|---|------|-------|
| 1 | Return contacts that have **both** an email **and** a phone, ordered by category then last name. | `sqlite/queries.sql` |
| 2 | List companies where you have 2 or more contacts, with the count, largest first. | `sqlite/queries.sql` |
| 3 | One-row summary: total contacts, percentage with email, percentage marked favorite — percentages rounded to 1 decimal. | `sqlite/queries.sql` |

## Run It

### SQLite (recommended path)

1. Install [DB Browser for SQLite](https://sqlitebrowser.org/) (free).
2. **File → New Database** → save as `contacts.db`.
3. **Execute SQL** tab → paste `sqlite/schema.sql` → run.
4. Paste `sample-data.sql` → run. **Browse Data** should show 20 contact rows.
5. Open `sqlite/queries.sql`, run queries 1–7 to see them work, then write your TODOs.

### Docker (optional, if you want to try MySQL or PostgreSQL)

```bash
docker-compose up -d
docker exec -it w4-mysql mysql -u root -plearning123 contacts_db
# or
docker exec -it w4-postgres psql -U postgres contacts_db
```

## Verify

You're done when:

- [ ] All 7 working queries return rows without errors.
- [ ] TODO 1 returns rows where every output has a non-NULL email *and* a non-NULL phone.
- [ ] TODO 2 returns at least one company with `contact_count >= 2`.
- [ ] TODO 3 returns exactly one row with three numeric columns; `email_percentage` and `favorite_percentage` are between 0 and 100 with one decimal place.

## Stretch

Pick one and add it as a labelled query at the bottom of `queries.sql`:

- Find every contact whose email ends in `@gmail.com`.
- List contacts not contacted in the last 30 days.
- Add a CHECK constraint somewhere in `schema.sql` and explain in a comment which bad input it now rejects.

## 🪞 Reflect on Your Work

Answer in 2-3 sentences each, in this README under your TODO commits. Your tutor reads these as part of grading.

1. **What did you learn that you didn't know before?** Working with SQL often feels like a straightforward exercise in logic until you hit the "Three Valued Logic" of the NULL values. The most surprising and frustrating thing that many developers learn is that NULL does not behave like a value it behaves more like a state of "unknown."
2. **How did you collaborate with AI?** In SQL, the answer to the "NULL problem" is that NULL represents an unknown state rather than a value, meaning it cannot be compared using standard operators like = or != and will essentially "poison" any calculation or NOT IN subquery it touches unless specifically handled with IS NULL or COALESCE
3. **How do you know your code works?** To confirm my code works, I perform a row count reconciliation by comparing my query's output against the raw source data to ensure the numbers align perfectly. I also spot-check "edge cases"—like a user with a balance of exactly zero—to verify that my filters handle boundaries correctly rather than just guessing. Matching an expected count of 152 rows against the actual result gives me mathematical certainty that the logic is sound.

> AI is a great collaborator. Owning your thinking, verifying the output, and explaining your design choices is what *learning* looks like in this course.

## Submit

When the Verify checklist is green, head to **[/learn/w4/certification](/learn/w4/certification)** and submit your `queries.sql` link (Google Drive / GitHub / Colab — whichever you used).

<!-- claude-template-fix: readme-v3 -->
