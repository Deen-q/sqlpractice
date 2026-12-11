# sqlpractice
SQL = Structured Query Language, the language used to talk to relational databases.

<details>
<summary><b>Chapter 1: Introduction</b></summary>
 
- **Selecting columns**: `SELECT` picks which columns to get back from a table.
- **SQL vs NoSQL**: SQL databases store data in tables with fixed columns. NoSQL ("Not Only SQL") databases use other shapes (documents, key-value) with looser structure.
 
</details>
 
<details>
<summary><b>Chapter 2: Tables</b></summary>
 
- **Creating tables**: `CREATE TABLE` defines a table and its columns.
- **Altering tables**: `ALTER TABLE` adds, removes or changes columns after creation.
- **Migrations**: versioned scripts that change the database structure step by step, so changes are repeatable.
- **SQL data types**: what kind of value a column holds (integer, text, boolean, date, etc.).
 
</details>
 
<details>
<summary><b>Chapter 3: Constraints</b></summary>
 
- **NULL values**: NULL means "no value" (not zero, not empty text).
- **Constraints**: rules a column must follow (`NOT NULL`, `UNIQUE`, etc.).
- **Primary keys**: a column that uniquely identifies each row.
- **Foreign keys**: a column that points to a primary key in another table.
- **Schema**: the blueprint of the database (tables, columns, types, rules).
- **Relational databases**: tables linked together by keys.
- **Relational vs non-relational**: fixed linked tables vs flexible, usually unlinked data.
 
</details>
 
<details>
<summary><b>Chapter 4: CRUD</b></summary>
 
CRUD = Create, Read, Update, Delete, the four basic data operations.
 
- **INSERT statement**: adds new rows.
- **Auto increment**: the database assigns the next ID number automatically.
- **Manual entry**: setting an ID yourself instead.
- **COUNT**: counts rows.
- **WHERE clause**: filters rows by a condition.
- **Finding NULL values**: use `IS NULL` (not `= NULL`).
- **DELETE**: removes rows.
- **UPDATE query**: changes values in existing rows.
- **ORMs**: Object-Relational Mappers, tools that let you use code objects instead of writing raw SQL.
 
</details>
 
<details>
<summary><b>Chapter 5: Basic Queries</b></summary>
 
- **AS clause**: gives a column or table a temporary name (alias).
- **SQL functions**: built-in helpers that transform values.
- **BETWEEN**: matches values inside a range.
- **DISTINCT**: removes duplicate results.
- **Logical operators (AND, OR)**: combine conditions.
- **IN**: matches any value in a list.
- **LIKE**: matches text patterns.
- **Underscore operator (`_`)**: matches exactly one character in a pattern.
- **Wildcards (`%`)**: matches any number of characters in a pattern.
 
</details>
 
<details>
<summary><b>Chapter 6: Structuring</b></summary>
 
- **LIMIT**: caps how many rows come back.
- **ORDER BY**: sorts results (`ASC` ascending, `DESC` descending).
 
</details>
 
<details>
<summary><b>Chapter 7: Aggregations</b></summary>
 
Aggregations squash many rows into one result.
 
- **SUM**: adds values.
- **MAX / MIN**: largest / smallest value.
- **GROUP BY**: splits rows into groups, then aggregates each group.
- **AVG**: average (mean) value.
- **HAVING**: filters groups after aggregating.
- **HAVING vs WHERE**: `WHERE` filters rows before grouping, `HAVING` filters groups after.
- **ROUND**: rounds a number to a set number of decimals.
 
</details>
 
<details>
<summary><b>Chapter 8: Subqueries</b></summary>
 
- **Subqueries**: a query inside another query, whose result feeds the outer one.
- **No tables**: queries can run without a table (e.g. `SELECT 1 + 1`).
 
</details>
 
<details>
<summary><b>Chapter 9: Normalization</b></summary>
 
Normalization = organizing tables to avoid repeated data.
 
- **Table relationships**: how tables connect.
- **One to many**: one row links to many rows in another table (one author, many posts).
- **Many to many**: many link to many, needs a middle "join" table (students and classes).
- **1NF** (First Normal Form): each cell holds one value, no lists.
- **2NF**: 1NF, plus every column depends on the whole primary key.
- **3NF**: 2NF, plus columns depend only on the key, not on other non-key columns.
- **BCNF** (Boyce-Codd Normal Form): a stricter 3NF, where every determining column must be a key.
 
</details>
 
<details>
<summary><b>Chapter 10: Joins</b></summary>
 
- **Namespacing on joins**: write `table.column` so SQL knows which table a column comes from.
- **LEFT JOIN**: all rows from the left table, plus matches from the right.
- **RIGHT JOIN**: all rows from the right table, plus matches from the left.
- **FULL JOIN**: all rows from both tables, matched where possible.
 
</details>
 
<details>
<summary><b>Chapter 11: Performance</b></summary>
 
- **SQL indexes**: a lookup structure that makes searches faster, at the cost of slower writes and extra storage.
- **Multi-column indexes**: one index across several columns, useful when queries filter on them together.
- **Denormalizing for speed**: deliberately repeating data to avoid joins and read faster.
- **SQL injection**: an attack where user input is run as SQL. Prevent it with parameterized queries.
 
</details>