-- ================================================
-- Step-by-Step Personal Contacts Database
-- Run each section separately in DB Browser for SQLite
-- ================================================

-- STEP 1: CREATE TABLE
-- ================================================
-- Copy and paste this section first, then click Run
CREATE TABLE contacts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name TEXT NOT NULL,
    last_name TEXT,
    email TEXT,
    phone TEXT,
    category TEXT,
    notes TEXT,
    date_added TEXT DEFAULT CURRENT_TIMESTAMP
);

-- After running, check Database Structure tab to see your table
-- ================================================


-- STEP 2: INSERT - CREATE
-- ================================================
-- Copy and paste this section next
INSERT INTO contacts (first_name, last_name, email, phone, category, notes) VALUES
    ('Alice', 'Johnson',  'alice@example.com',  '555-0101', 'Friend', 'Met at photography club'),
    ('John',  'Smith',    'john@example.com',   '555-0102', 'Family', 'Older brother'),
    ('Sarah', 'Davis',    'sarah@example.com',  '555-0103', 'Friend', 'Running partner'),
    ('Mike',  'Wilson',   'mike@example.com',   '555-0104', 'Work',   'Mentor at job'),
    ('Emma',  'Brown',    'emma@example.com',   '555-0105', 'Friend', 'Artist friend');

-- Tiny Challenge: Add your own contact
INSERT INTO contacts (first_name, last_name, email, phone, category, notes) VALUES
    ('YourName', 'LastName', 'your.email@example.com', '555-0107', 'Friend', 'Add your own note here');

-- After running, switch to Browse Data tab to see your contacts
-- ================================================


-- STEP 3: SELECT - READ
-- ================================================
-- Run each query one at a time to see the results

-- Show all contacts
SELECT * FROM contacts;

-- Show only first name and email
SELECT first_name, email FROM contacts;

-- Show only friends
SELECT first_name, last_name FROM contacts WHERE category = 'Friend';

-- Find contacts with 'a' in first name
SELECT first_name FROM contacts WHERE first_name LIKE '%a%';

-- Count by category
SELECT category, COUNT(*) AS count
FROM contacts
GROUP BY category;

-- Tiny Challenge solution
SELECT first_name, notes FROM contacts WHERE category = 'Family';
-- ================================================


-- STEP 4: UPDATE - UPDATE
-- ================================================

-- Update Mike's notes (promotion)
UPDATE contacts
SET notes = 'Mentor — promoted to Senior Engineer'
WHERE first_name = 'Mike';

-- Verify the update worked
SELECT first_name, notes FROM contacts WHERE first_name = 'Mike';

-- Tiny Challenge: Update Sarah's phone
UPDATE contacts
SET phone = '555-9999'
WHERE first_name = 'Sarah';

-- Verify Sarah's update
SELECT first_name, phone, notes FROM contacts WHERE first_name = 'Sarah';
-- ================================================


-- STEP 5: DELETE - DELETE
-- ================================================

-- First, let's see who Emma is (safety check)
SELECT * FROM contacts WHERE first_name = 'Emma';

-- Now delete Emma (she moved away)
DELETE FROM contacts WHERE first_name = 'Emma';

-- Verify Emma is gone
SELECT * FROM contacts WHERE first_name = 'Emma';
-- ================================================


-- STEP 6: FINAL VERIFICATION
-- ================================================

-- Final check of the database
SELECT
    COUNT(*) AS total_contacts,
    COUNT(DISTINCT category) AS categories_used,
    COUNT(CASE WHEN email IS NOT NULL AND email != '' THEN 1 END) AS contacts_with_email
FROM contacts;

-- Show all remaining contacts
SELECT * FROM contacts ORDER BY id;
-- ================================================
