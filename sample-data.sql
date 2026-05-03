-- ================================================
-- W4 Database Fundamentals - Activity 01
-- Sample Contact Data (20 Realistic Contacts)
-- ================================================
-- INSTRUCTIONS: Run this after creating the schema
-- This provides realistic test data for practicing queries

-- ============================================
-- Insert 20 Sample Contacts
-- ============================================

INSERT INTO contacts (first_name, last_name, email, phone, company, job_title, category, favorite, last_contacted, notes, linkedin_url) VALUES
-- Family Members (4 contacts)
('Sarah', 'Johnson', 'sarah.j@email.com', '+1-555-0101', NULL, NULL, 'Family', 1, '2024-01-15', 'Sister, lives in Seattle. Birthday: March 12th', 'https://linkedin.com/in/sarahjohnson'),
('Michael', 'Johnson', 'mike.johnson@email.com', '+1-555-0102', 'Boeing', 'Aerospace Engineer', 'Family', 1, '2024-01-20', 'Brother-in-law, works at Boeing', NULL),
('Emma', 'Davis', 'emma.davis@email.com', '+1-555-0103', NULL, NULL, 'Family', 1, '2024-01-10', 'Cousin, recently graduated college', 'https://linkedin.com/in/emmadavis'),
('Robert', 'Johnson', 'robert.j.senior@email.com', NULL, 'Retired', 'Retired Teacher', 'Family', 1, '2024-01-25', 'Dad, retired high school teacher', NULL),

-- Work Contacts (8 contacts)
('Alice', 'Chen', 'alice.chen@google.com', '+1-555-0201', 'Google', 'Senior Software Engineer', 'Work', 1, '2024-01-28', 'Team lead, expert in distributed systems', 'https://linkedin.com/in/alicechen'),
('David', 'Martinez', 'david.m@google.com', '+1-555-0202', 'Google', 'Product Manager', 'Work', 0, '2023-12-15', 'PM for Cloud division, helpful mentor', 'https://linkedin.com/in/davidmartinez'),
('Jennifer', 'Taylor', 'jen.taylor@microsoft.com', '+1-555-0203', 'Microsoft', 'DevOps Engineer', 'Work', 0, '2023-11-20', 'Met at tech conference, Azure specialist', 'https://linkedin.com/in/jennifertaylor'),
('James', 'Wilson', 'james.w@amazon.com', '+1-555-0204', 'Amazon', 'Solutions Architect', 'Work', 0, '2023-10-05', 'Former colleague, now at AWS', 'https://linkedin.com/in/jameswilson'),
('Lisa', 'Anderson', 'lisa.a@meta.com', '+1-555-0205', 'Meta', 'Engineering Manager', 'Work', 1, '2024-01-22', 'Hiring manager contact, React team', 'https://linkedin.com/in/lisaanderson'),
('Kevin', 'Brown', 'kevin.brown@google.com', '+1-555-0206', 'Google', 'Staff Engineer', 'Work', 0, NULL, 'Tech lead for search infrastructure', 'https://linkedin.com/in/kevinbrown'),
('Rachel', 'Lee', 'rachel.lee@stripe.com', '+1-555-0207', 'Stripe', 'Backend Developer', 'Work', 0, '2023-09-15', 'API design expert, payment systems', 'https://linkedin.com/in/rachellee'),
('Tom', 'Garcia', 'tom.g@salesforce.com', NULL, 'Salesforce', 'Senior Consultant', 'Work', 0, '2023-08-01', 'CRM specialist, helpful with database design', 'https://linkedin.com/in/tomgarcia'),

-- Friends (5 contacts)
('Sophie', 'Miller', 'sophie.m@email.com', '+1-555-0301', 'Freelance', 'Graphic Designer', 'Friend', 1, '2024-01-18', 'College roommate, amazing designer', NULL),
('Alex', 'Thompson', 'alex.t@email.com', '+1-555-0302', 'Startup', 'Founder', 'Friend', 1, '2024-01-12', 'Running a SaaS startup, looking for devs', 'https://linkedin.com/in/alexthompson'),
('Nina', 'Rodriguez', 'nina.r@email.com', '+1-555-0303', NULL, 'Graduate Student', 'Friend', 0, '2023-12-20', 'PhD candidate in Computer Science', NULL),
('Chris', 'Kim', 'chris.kim@email.com', '+1-555-0304', 'Tesla', 'Mechanical Engineer', 'Friend', 0, '2023-11-10', 'Friend from hiking club, works at Tesla', 'https://linkedin.com/in/chriskim'),
('Olivia', 'White', 'olivia.w@email.com', NULL, 'Teacher', 'High School Teacher', 'Friend', 0, '2023-10-25', 'Friend from volunteer work', NULL),

-- Clients (3 contacts)
('Mark', 'Stevens', 'mark.stevens@techcorp.com', '+1-555-0401', 'TechCorp Inc', 'CTO', 'Client', 1, '2024-01-29', 'Main client contact, renewing contract soon', 'https://linkedin.com/in/markstevens'),
('Patricia', 'Moore', 'patricia.m@innovate.com', '+1-555-0402', 'Innovate Solutions', 'VP Engineering', 'Client', 0, '2024-01-05', 'Potential new client, interested in database services', 'https://linkedin.com/in/patriciamoore'),
('Daniel', 'Clark', 'daniel.clark@startup.io', '+1-555-0403', 'Startup.io', 'CEO', 'Client', 1, '2024-01-26', 'Early-stage startup, needs scalable database', 'https://linkedin.com/in/danielclark');

-- ============================================
-- Verification Query
-- ============================================
-- Check that all data was inserted successfully

SELECT
    'Data Loaded Successfully!' as status,
    COUNT(*) as total_contacts,
    COUNT(CASE WHEN category = 'Family' THEN 1 END) as family_count,
    COUNT(CASE WHEN category = 'Work' THEN 1 END) as work_count,
    COUNT(CASE WHEN category = 'Friend' THEN 1 END) as friend_count,
    COUNT(CASE WHEN category = 'Client' THEN 1 END) as client_count,
    COUNT(CASE WHEN favorite = 1 THEN 1 END) as favorites
FROM contacts;

-- Expected Output:
-- total_contacts: 20
-- family_count: 4
-- work_count: 8
-- friend_count: 5
-- client_count: 3
-- favorites: 10

-- ============================================
-- Quick Sample Queries (Test Your Setup)
-- ============================================

-- View all contacts
-- SELECT * FROM contacts ORDER BY category, last_name;

-- View only favorites
-- SELECT first_name, last_name, company, category FROM contacts WHERE favorite = 1;

-- View work contacts
-- SELECT first_name, last_name, company, job_title FROM contacts WHERE category = 'Work';

-- Ready to practice! Open queries.sql to continue learning.
