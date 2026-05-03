# Personal Contacts Database - Activity 01

## 🎯 Overview
Build your own personal contacts database from scratch using SQLite and DB Browser for SQLite. Learn the four fundamental CRUD operations: CREATE, READ, UPDATE, DELETE.

## 📋 Files Created
- `personal-contacts.sql` - Complete script with all steps
- `step-by-step.sql` - Separated sections for easier execution
- `reflection.md` - Template for your activity reflection

## 🛠 Setup Instructions

### 1. Install DB Browser for SQLite
1. Visit https://sqlitebrowser.org/dl/
2. Download for your OS (Windows/macOS/Linux)
3. Install with default options
4. Launch the app

### 2. Create Your Database
1. Click **New Database**
2. Save as `contacts.db` (e.g., on Desktop)
3. If "Edit table definition" popup appears, click **Cancel**
4. Click the **Execute SQL** tab

## 📝 Activity Steps

### Step 1: CREATE TABLE (10 min)
Open `step-by-step.sql` and copy the **STEP 1** section into DB Browser, then click **Run**.

**What you're learning:**
- `PRIMARY KEY AUTOINCREMENT` - automatic unique IDs
- `NOT NULL` - required fields
- `DEFAULT CURRENT_TIMESTAMP` - automatic timestamps

### Step 2: INSERT - CREATE (10 min)
Copy and run the **STEP 2** section. This adds 6 contacts including one for you to customize.

**Tiny Challenge:** Replace "YourName" with your actual name or a made-up contact.

### Step 3: SELECT - READ (10 min)
Run each query in **STEP 3** one at a time. Switch to the **Browse Data** tab to see results.

**Key queries to try:**
- `SELECT * FROM contacts;` - see everything
- `SELECT first_name, email FROM contacts;` - specific columns
- `SELECT * FROM contacts WHERE category = 'Friend';` - filtering

### Step 4: UPDATE - UPDATE (5 min)
Run the **STEP 4** section to update Mike's promotion and Sarah's phone.

**⚠️ Safety Tip:** Always test your WHERE clause with SELECT first!

### Step 5: DELETE - DELETE (5 min)
Run **STEP 5** to remove Emma's contact (she moved away).

**⚠️ Critical Warning:** DELETE without WHERE removes ALL rows!

### Step 6: Final Verification (5 min)
Run **STEP 6** to see your final database statistics.

**Expected Results:**
- `total_contacts`: 5 (after deleting Emma)
- `categories_used`: 3 (Friend, Family, Work)
- `contacts_with_email`: 5

## ✅ Success Criteria
You're done when:
- [✅] Created `contacts.db` with contacts table (8 columns)
- [✅] Inserted at least 5 contacts
- [✅] Ran at least 3 different SELECT queries
- [✅] Updated at least 1 row
- [✅] Deleted at least 1 row
- [✅] Saved your database file
- [✅] Completed your reflection in `reflection.md`

## 🚀 Stretch Challenges (Optional)
Choose one and document your attempt in `reflection.md`:

1. **CHECK Constraint**: Add `CHECK(category IN ('Friend', 'Family', 'Work'))`
2. **Foreign Key**: Create a separate notes table
3. **Advanced Search**: Build a LIKE query for partial name matching

## 🪞 Reflection Questions
Complete these in `reflection.md`:
1. What surprised you most about working with SQL?
2. How did you collaborate with AI during this activity?
3. How do you know your code works correctly?

## 💡 Tips & Common Pitfalls
- **WHERE-first habit**: Always run SELECT before UPDATE/DELETE
- **Case sensitivity**: SQLite is case-sensitive by default
- **Auto-increment**: Don't provide `id` values - SQLite handles them
- **Save frequently**: Use Ctrl+S/Cmd+S to save your database

## 🎉 Next Steps
Once complete, you're ready for Activity 02: Multi-table relationships and JOINs!
