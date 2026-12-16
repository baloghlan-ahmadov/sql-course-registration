# Student Course Registration Database

**Student name:** Baloghlan Ahmadov  
**DBMS:** MySQL 8 (tested on MySQL 8.0.46)

## Purpose

The Registration Office stored all course registrations in one spreadsheet. This caused repeated data and insertion, update and deletion anomalies. This project replaces that spreadsheet with a relational database normalized to Third Normal Form (3NF), loads fictional sample data and answers the office's everyday questions with SQL.

## Database structure

| Table | Description | Primary key | Foreign keys |
|---|---|---|---|
| `departments` | Departments and their buildings | `department_id` | none |
| `instructors` | Instructors | `instructor_id` | `department_id` |
| `students` | Students with unique e-mail addresses | `student_id` | none |
| `student_phones` | One row per phone number | (`student_id`, `phone`) | `student_id` |
| `courses` | Course catalogue | `course_code` | `department_id`, `instructor_id` |
| `enrollments` | Which student took which course, when, and the grade | (`student_id`, `course_code`, `semester`) | `student_id`, `course_code` |

Students and courses have a many-to-many relationship, resolved by `enrollments`. All other relationships are one-to-many. See `er_diagram.png`.

### Business rules enforced by the schema

- Student e-mail addresses are unique.
- Credits must be between 1 and 6.
- Grades must be between 0 and 100. `NULL` means not graded yet.
- A student cannot take the same course twice in the same semester, but may retake it in another one.
- Semesters use the format `Payız YYYY`, `Yaz YYYY` or `Yay YYYY` (Fall, Spring, Summer).

### Design assumption

An instructor belongs to one department but may teach a course owned by another. A course therefore stores both `department_id` and `instructor_id`.

## Files

| File | Content |
|---|---|
| `normalization.pdf` | Anomalies and the 1NF, 2NF and 3NF steps (in Azerbaijani) |
| `er_diagram.png` | ER diagram of the final schema |
| `er_diagram.dbml` | Diagram source for dbdiagram.io |
| `schema.sql` | Creates the database, tables and constraints |
| `data.sql` | 4 departments, 7 instructors, 16 students, 19 phones, 11 courses, 52 enrollments |
| `queries.sql` | Queries Q1 to Q12 |

## How to run

Run the files in this order:

1. `schema.sql`
2. `data.sql`
3. `queries.sql`

> **Warning:** `schema.sql` drops and recreates the project tables in the `course_registration` database.

### MySQL Workbench

1. Open MySQL Workbench and connect to your local MySQL 8 server.
2. Choose **File > Open SQL Script** and select `schema.sql`.
3. Execute the whole script (lightning icon, or `Ctrl+Shift+Enter`).
4. Repeat for `data.sql`, then `queries.sql`.
5. Refresh the **Schemas** panel to see `course_registration`.

### Command line

Run these in Command Prompt from the project folder (add the full path to `mysql.exe` if it is not on your `PATH`):

```bat
mysql -u root -p --default-character-set=utf8mb4 < schema.sql
mysql -u root -p --default-character-set=utf8mb4 < data.sql
mysql -u root -p --default-character-set=utf8mb4 -t < queries.sql
```

## Note on Q11 and Q12

Q11 updates one grade and Q12 deletes one enrollment, each identified by the full primary key. To restore the original data, run `schema.sql` and `data.sql` again.
