-- ================================================
-- W4 Database Fundamentals - Activity 01
-- Contact Manager Database Schema (SQLite Version)
-- ================================================
-- LEARNING GOAL: Understand database structure, data types, and constraints

-- Drop existing table if it exists (fresh start)
DROP TABLE IF EXISTS contacts;

-- ✅ WORKING: Complete schema with all fields and constraints
CREATE TABLE contacts (
    -- Primary Key: Unique identifier for each contact
    id INTEGER PRIMARY KEY AUTOINCREMENT,

    -- Basic Information (Required Fields)
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,

    -- Contact Details
    email TEXT UNIQUE,  -- Prevent duplicate emails
    phone TEXT,

    -- Organization Info
    company TEXT,
    job_title TEXT,

    -- Categorization
    category TEXT CHECK(category IN ('Family', 'Friend', 'Work', 'Client', 'Other')),

    -- Relationship Tracking
    favorite BOOLEAN DEFAULT 0,  -- SQLite uses 0/1 for boolean
    last_contacted DATE,

    -- Additional Information
    notes TEXT,
    linkedin_url TEXT,

    -- Metadata (Automatically managed)
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ✅ WORKING: Indexes for faster searches (Production Best Practice)
CREATE INDEX idx_contacts_email ON contacts(email);
CREATE INDEX idx_contacts_category ON contacts(category);
CREATE INDEX idx_contacts_company ON contacts(company);
CREATE INDEX idx_contacts_name ON contacts(first_name, last_name);

-- ✅ WORKING: Trigger to auto-update updated_at timestamp
CREATE TRIGGER update_contact_timestamp
AFTER UPDATE ON contacts
FOR EACH ROW
BEGIN
    UPDATE contacts SET updated_at = CURRENT_TIMESTAMP WHERE id = NEW.id;
END;

-- Success Message
SELECT 'Database schema created successfully!' as message,
       'You can now insert sample data and run queries!' as next_step;
