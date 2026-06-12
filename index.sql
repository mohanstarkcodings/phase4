CREATE DATABASE company_db;

USE company_db;

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    department VARCHAR(50)
);

INSERT INTO employees VALUES
(1,'Tony','tony@gmail.com','IT'),
(2,'John','john@gmail.com','HR'),
(3,'Banner','banner@gmail.com','IT');

-- Example 1: Search Without Index
SELECT * FROM employees WHERE email = 'banner@gmail.com';

# Example 2: Search With Index
CREATE INDEX idx_email ON employees(email);
SELECT * FROM employees WHERE email = 'banner@gmail.com';
-- idx_email is not a table. It is an index attached to the employees table.
-- Think of it like this:
-- employees  ← Table
-- idx_email  ← Index on email column
-- You always query the table, not the index.
-- Correct Query:
-- SELECT * FROM employees WHERE email = 'banner@gmail.com';
-- wrong query:
-- SELECT * FROM idx_email WHERE email = 'banner@gmail.com';

-- Index on Name
CREATE INDEX idx_name ON employees(name);
SELECT * FROM employees WHERE name = 'Tony';

-- Composite Index (Multiple Columns)
CREATE INDEX idx_dept_name ON employees(department, name);
SELECT * FROM employees WHERE department='IT' AND name='Tony';

-- Example 6: Unique Index
CREATE UNIQUE INDEX idx_unique_email ON employees(email);
INSERT INTO employees VALUES (5,'Peter','tony@gmail.com','Sales');
-- Error: Duplicate entry because email must be unique.

-- Show Existing Indexes
SHOW INDEX FROM employees;

-- Remove Index
DROP INDEX idx_email ON employees;


# When Should You Create an Index?
-- Frequently used in:
-- WHERE
-- JOIN
-- ORDER BY
-- GROUP BY

# Most Important Index Commands




MySQL does internally with and without an index.

Your table:

| id | name   | email                                       |
| -- | ------ | ------------------------------------------- |
| 1  | Tony   | [tony@gmail.com](mailto:tony@gmail.com)     |
| 2  | John   | [john@gmail.com](mailto:john@gmail.com)     |
| 3  | Banner | [banner@gmail.com](mailto:banner@gmail.com) |
| 4  | Stark  | [stark@gmail.com](mailto:stark@gmail.com)   |

```sql
SELECT *
FROM users
WHERE email='stark@gmail.com';

# Without Index

MySQL has no shortcut.

It performs a **Full Table Scan**.

### Step 1

Check Row 1

| id | email                                   |
| -- | --------------------------------------- |
| 1  | [tony@gmail.com](mailto:tony@gmail.com) |

Compare

### Step 2

Check Row 2

| id | email                                   |
| -- | --------------------------------------- |
| 2  | [john@gmail.com](mailto:john@gmail.com) |

Compare

### Step 3

Check Row 3

| id | email                                       |
| -- | ------------------------------------------- |
| 3  | [banner@gmail.com](mailto:banner@gmail.com) |

Compare

### Step 4

Check Row 4

| id | email                                     |
| -- | ----------------------------------------- |
| 4  | [stark@gmail.com](mailto:stark@gmail.com) |

Compare:
✅ Found

# Create Index

```sql
CREATE INDEX idx_email ON users(email);

MySQL creates a special data structure (usually a B-Tree).

Conceptually it looks like:

```text
banner@gmail.com -> Row 3

john@gmail.com -> Row 2

stark@gmail.com -> Row 4

tony@gmail.com -> Row 1
```

Notice that the emails are stored in sorted order.

# With Index

Now MySQL does not scan every row.

Instead it searches the index.

Think of searching a word in a dictionary.

You don't start at page 1.

You jump near the correct section.

### Step 1
MySQL checks the index tree.

```text
banner@gmail.com
john@gmail.com
stark@gmail.com
tony@gmail.com
```

### Step 2
It quickly navigates through the tree.

```text
Is it before john?
No

Is it after john?
Yes

Go right

Found stark@gmail.com

### Step 3
Index tells MySQL:
```text
stark@gmail.com -> Row 4
```

### Step 4
MySQL jumps directly to Row 4.

Result:

| id | name  | email                                     |
| -- | ----- | ----------------------------------------- |
| 4  | Stark | [stark@gmail.com](mailto:stark@gmail.com) |


# Visual Comparison

Without Index:

```text
Row 1 → Row 2 → Row 3 → Row 4
```
Sequential search.

With Index:

```text
Index Tree
      john
     /    \
 banner   stark
             \
             tony
```

Jump directly to the correct branch.