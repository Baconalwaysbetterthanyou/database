# Personal Contacts Database - Activity 01 Reflection

## What did you learn that you didn't know before?
*(Answer in 2-3 sentences. Pick the most surprising thing - the WHERE-first habit, the way AUTOINCREMENT interacts with id, or anything else.)*

## How did you collaborate with AI?
*(Answer in 2-3 sentences. If you used Claude / ChatGPT / Cursor / Copilot, what did you contribute - the prompt, the verification, the WHERE clause check, the bug fix? If you didn't use AI, what was hardest to figure out alone?)*

## How do you know your code works?
*(Answer in 2-3 sentences. Describe one specific thing you did to confirm - a row count, a manual spot-check of the result, or running the equivalent SELECT before the DELETE.)*

---

## Stretch Challenges (Optional)
*Pick one and note what you tried below:*

### Option 1: Add CHECK constraint for category
```sql
-- Example implementation
CREATE TABLE contacts_with_check (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name TEXT NOT NULL,
    last_name TEXT,
    email TEXT,
    phone TEXT,
    category TEXT CHECK(category IN ('Friend', 'Family', 'Work')),
    notes TEXT,
    date_added TEXT DEFAULT CURRENT_TIMESTAMP
);
```

### Option 2: Create a separate notes table with foreign key
```sql
-- Example implementation
CREATE TABLE contact_notes (
    note_id INTEGER PRIMARY KEY AUTOINCREMENT,
    contact_id INTEGER,
    note_text TEXT,
    note_date TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (contact_id) REFERENCES contacts(id)
);
```

### Option 3: Build a search query with LIKE
```sql
-- Example implementation
SELECT first_name, last_name, email
FROM contacts
WHERE first_name LIKE '%search_term%' OR last_name LIKE '%search_term%';
```

## What I tried for the stretch challenge:
*(Describe your approach and results here)*
