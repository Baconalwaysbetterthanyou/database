-- ================================================
-- W4 Database Fundamentals - Activity 01
-- Query Practice: From Basic to Advanced
-- ================================================
-- INSTRUCTIONS:
-- - Queries 1-7 are WORKING (run these first to understand the pattern)
-- - Queries 8-10 are TODOs for you to complete
-- - Each TODO has clear Success Criteria

-- ============================================
-- ✅ QUERY 1: View All Contacts (WORKING)
-- ============================================
-- PURPOSE: Basic SELECT to see all data
-- LEARNING: Understanding SELECT * and table structure

SELECT
    id,
    first_name,
    last_name,
    email,
    phone,
    category,
    company
FROM contacts
ORDER BY first_name, last_name;


-- ============================================
-- ✅ QUERY 2: Find Favorite Contacts (WORKING)
-- ============================================
-- PURPOSE: Filter data with WHERE clause
-- LEARNING: Boolean conditions and filtering

SELECT
    first_name || ' ' || last_name AS full_name,
    email,
    phone,
    category
FROM contacts
WHERE favorite = 1  -- SQLite uses 1 for TRUE
ORDER BY first_name;


-- ============================================
-- ✅ QUERY 3: Search by Category (WORKING)
-- ============================================
-- PURPOSE: Filter contacts by relationship type
-- LEARNING: WHERE with text comparison

SELECT
    first_name,
    last_name,
    company,
    job_title,
    email
FROM contacts
WHERE category = 'Work'
ORDER BY company, last_name;


-- ============================================
-- ✅ QUERY 4: Search by Company (WORKING)
-- ============================================
-- PURPOSE: Find all contacts from specific company
-- LEARNING: Filtering text fields

SELECT
    first_name || ' ' || last_name AS full_name,
    job_title,
    email,
    phone
FROM contacts
WHERE company = 'Google'
ORDER BY job_title;


-- ============================================
-- ✅ QUERY 5: Partial Name Search (WORKING)
-- ============================================
-- PURPOSE: Find contacts with partial matches
-- LEARNING: LIKE operator for pattern matching

SELECT
    first_name,
    last_name,
    email,
    company,
    category
FROM contacts
WHERE first_name LIKE '%e%' OR last_name LIKE '%e%'
ORDER BY last_name;


-- ============================================
-- ✅ QUERY 6: Contacts Needing Follow-Up (WORKING)
-- ============================================
-- PURPOSE: Identify contacts you haven't spoken to recently
-- LEARNING: Date comparisons and CASE statements

SELECT
    first_name || ' ' || last_name AS full_name,
    category,
    last_contacted,
    CASE
        WHEN last_contacted IS NULL THEN 'Never contacted'
        WHEN julianday('now') - julianday(last_contacted) > 180 THEN 'Contact urgently (6+ months)'
        WHEN julianday('now') - julianday(last_contacted) > 90 THEN 'Contact soon (3+ months)'
        ELSE 'Recently contacted'
    END AS follow_up_status
FROM contacts
ORDER BY last_contacted ASC NULLS LAST;


-- ============================================
-- ✅ QUERY 7: Count Contacts by Category (WORKING)
-- ============================================
-- PURPOSE: Get summary statistics
-- LEARNING: GROUP BY and aggregate functions (COUNT)

SELECT
    category,
    COUNT(*) AS contact_count,
    COUNT(CASE WHEN email IS NOT NULL THEN 1 END) AS contacts_with_email,
    COUNT(CASE WHEN phone IS NOT NULL THEN 1 END) AS contacts_with_phone,
    COUNT(CASE WHEN favorite = 1 THEN 1 END) AS favorites
FROM contacts
GROUP BY category
ORDER BY contact_count DESC;


-- ============================================
-- TODO 8: Contacts with both email and phone
-- ============================================
-- Return contacts that have a non-NULL email AND a non-NULL phone.
-- Output columns: full_name (first + last), email, phone, category.
-- Order by category, then last_name.
-- Verify: every output row has both email and phone populated.

SELECT
    first_name || ' ' || last_name AS full_name,
    email,
    phone,
    category
FROM contacts
WHERE email IS NOT NULL AND phone IS NOT NULL
ORDER BY category, last_name;


-- ============================================
-- TODO 9: Companies with 2 or more contacts
-- ============================================
-- Return company name + count of contacts, only where the count is >= 2,
-- ordered with the largest count first.
-- Verify: every output row has count >= 2.

SELECT
    company,
    COUNT(*) AS contact_count
FROM contacts
WHERE company IS NOT NULL
GROUP BY company
HAVING COUNT(*) >= 2
ORDER BY contact_count DESC;


-- ============================================
-- TODO 10: Contact summary stats (single row)
-- ============================================
-- One row with three numbers: total_contacts, email_percentage, favorite_percentage.
-- Both percentages are rounded to 1 decimal place.
-- Verify: total_contacts equals SELECT COUNT(*) FROM contacts; both percentages are between 0 and 100.

SELECT
    COUNT(*) AS total_contacts,
    ROUND(COUNT(CASE WHEN email IS NOT NULL THEN 1 END) * 100.0 / COUNT(*), 1) AS email_percentage,
    ROUND(COUNT(CASE WHEN favorite = 1 THEN 1 END) * 100.0 / COUNT(*), 1) AS favorite_percentage
FROM contacts;


-- ============================================
-- Stretch (optional, ungraded)
-- ============================================
-- - Find contacts whose email ends in @gmail.com.
-- - List contacts by created_at, newest first.
-- - Find contacts with no notes.
-- - Build a one-column "full contact card" string by concatenating fields.


-- ============================================
-- 🎉 COMPLETION CHECKLIST
-- ============================================
-- [ ] Ran all 7 working queries successfully
-- [ ] Completed TODO 8: Complete information query
-- [ ] Completed TODO 9: Duplicate companies query
-- [ ] Completed TODO 10: Contact analysis query
-- [ ] (Optional) Attempted bonus challenges
-- [ ] Tested queries return expected results
-- [ ] Code is clean and commented

-- SUCCESS MESSAGE
-- Once you complete all TODOs, you've mastered basic SQL querying!
-- Next Activity: Multi-table relationships and JOINs
