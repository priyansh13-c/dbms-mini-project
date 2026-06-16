# Online Quiz System - DBMS Mini Project

A lightweight, minimal, and beginner-friendly Online Quiz System built with Node.js, Express, MySQL, and Vanilla web technologies. This project is specifically designed to demonstrate core DBMS concepts such as table relationships, CRUD operations, transactions, and JOIN queries.

## Tech Stack
* **Frontend:** HTML5, CSS3, Vanilla JavaScript
* **Backend:** Node.js, Express.js
* **Database:** MySQL
* **Authentication:** Session-based (`express-session`)

## Project Structure
* `public/` - Contains static assets (CSS, JS).
* `views/` - Contains HTML pages for the user interface.
* `routes/` - Express routing definitions for Auth, User, and Admin.
* `controllers/` - Logic for processing requests and database interaction.
* `database/` 
  * `db.js` - MySQL connection pool configuration.
  * `schema.sql` - Core SQL schema definitions (CREATE tables).
  * `seed.sql` - Dummy data generation script to populate the database.
* `app.js` - Main entry point of the server.

## Features
* **User Portal**: Register, Login, attempt available quizzes, and view past scores.
* **Admin Portal**: Login, view total users/quizzes, create new quizzes, add questions/options using SQL transactions, and monitor all student attempts.
* **DBMS Demonstration**: Includes a dedicated "DBMS Queries" page explaining the vital SQL queries used in the application.

## Database Schema

The database consists of the following 6 relational tables:

1. **`users`**: Stores student information.
   * `user_id` (PK), `name`, `email`, `password`, `created_at`
2. **`admins`**: Stores administrator credentials.
   * `admin_id` (PK), `username`, `password`
3. **`quizzes`**: Stores quiz metadata.
   * `quiz_id` (PK), `title`, `description`, `created_by` (FK -> admins.admin_id), `created_at`
4. **`questions`**: Stores quiz questions.
   * `question_id` (PK), `quiz_id` (FK -> quizzes.quiz_id), `question_text`
5. **`options`**: Stores 4 multiple-choice options per question.
   * `option_id` (PK), `question_id` (FK -> questions.question_id), `option_text`, `is_correct`
6. **`quiz_attempts`**: Stores the scores achieved by students.
   * `attempt_id` (PK), `user_id` (FK -> users.user_id), `quiz_id` (FK -> quizzes.quiz_id), `score`, `attempted_at`

## Setup Instructions

### 1. Database Setup
1. Ensure you have MySQL Server installed and running locally.
2. The default credentials in `database/db.js` are:
   - User: `root`
   - Password: `123456`
   - Database: `quiz_system`
   *(Update these in `database/db.js` if your local configuration differs)*
3. Run the `database/schema.sql` script to create the database and tables.
4. Run the `database/seed.sql` script to populate the database with realistic dummy data (quizzes, questions, test users).

### 2. Install Dependencies
Run the following command in the terminal to install all necessary Node packages:
```bash
npm install
```

### 3. Start the Server
Run the following command to start the Express server:
```bash
node app.js
```

### 4. Access the Application
Open your web browser and navigate to:
[http://localhost:3000](http://localhost:3000)

## MySQL Terminal Commands

If you want to connect to your project's database directly through the MySQL command-line client, use the following commands:

**1. Connect to MySQL Server:**
```bash
mysql -u root -p
```
*(Enter your password when prompted. For example, `123456`)*

**2. Select the Project Database:**
```sql
USE quiz_system;
```

**3. Run Demonstration Queries (Examples):**
```sql
-- View all tables
SHOW TABLES;

-- See all seeded users
SELECT * FROM users;

-- See scores of all attempts using JOIN
SELECT u.name, q.title, qa.score 
FROM quiz_attempts qa 
JOIN users u ON qa.user_id = u.user_id 
JOIN quizzes q ON qa.quiz_id = q.quiz_id;
```

## Default Credentials
**Admin Portal**
* Username: `admin`
* Password: `admin123`

## Notable SQL Operations Demonstrated
* **Transactions**: Used when adding a new question and its options simultaneously to ensure data integrity.
* **JOINs**: Used extensively to aggregate user attempts, names, quiz titles, and scores.
* **Cascading Deletes**: Configured in foreign keys so that deleting a quiz removes its questions and options automatically.
