-- ================================================
-- Personal Contacts Database - Activity 01
-- Build Your Own Contacts Database from Scratch
-- ================================================

-- Step 1: CREATE TABLE
-- ================================================
-- Create the contacts table with proper constraints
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

-- Step 2: INSERT - CREATE
-- ================================================
-- Insert the initial 5 sample contacts
INSERT INTO contacts (first_name, last_name, email, phone, category, notes) VALUES
    ('Alice', 'Johnson',  'alice@example.com',  '555-0101', 'Friend', 'Met at photography club'),
    ('John',  'Smith',    'john@example.com',   '555-0102', 'Family', 'Older brother'),
    ('Sarah', 'Davis',    'sarah@example.com',  '555-0103', 'Friend', 'Running partner'),
    ('Mike',  'Wilson',   'mike@example.com',   '555-0104', 'Work',   'Mentor at job'),
    ('Emma',  'Brown',    'emma@example.com',   '555-0105', 'Friend', 'Artist friend');

-- Tiny Challenge: Add one more contact
INSERT INTO contacts (first_name, last_name, email, phone, category, notes) VALUES
    ('David', 'Lee', 'david.lee@company.com', '555-0106', 'Work', 'Colleague from previous job');

-- Step 3: SELECT - READ
-- ================================================

-- Show every column for every contact
-- SELECT * FROM contacts;

-- Show only first name and email
-- SELECT first_name, email FROM contacts;

-- Show only friends
-- SELECT first_name, last_name FROM contacts WHERE category = 'Friend';

-- Show contacts with the letter 'a' in their first name (case sensitive in SQLite by default)
-- SELECT first_name FROM contacts WHERE first_name LIKE '%a%';

-- Count contacts per category
-- SELECT category, COUNT(*) AS count
-- FROM contacts
-- GROUP BY category;

-- Tiny Challenge: Show first name and notes of Family contacts
-- SELECT first_name, notes FROM contacts WHERE category = 'Family';

-- Step 4: UPDATE - UPDATE
-- ================================================

-- Update Mike's notes to reflect his promotion
UPDATE contacts
SET notes = 'Mentor — promoted to Senior Engineer'
WHERE first_name = 'Mike';

-- Tiny Challenge: Update Sarah's phone number
UPDATE contacts
SET phone = '555-9999'
WHERE first_name = 'Sarah';

-- Step 5: DELETE - DELETE
-- ================================================

-- Delete Emma's contact (she moved away)
DELETE FROM contacts WHERE first_name = 'Emma';

-- Step 6: Final Verification
-- ================================================

-- Run final check to see the results
SELECT
    COUNT(*) AS total_contacts,
    COUNT(DISTINCT category) AS categories_used,
    COUNT(CASE WHEN email IS NOT NULL AND email != '' THEN 1 END) AS contacts_with_email
FROM contacts;

-- Show all remaining contacts to verify
-- SELECT * FROM contacts ORDER BY id;
