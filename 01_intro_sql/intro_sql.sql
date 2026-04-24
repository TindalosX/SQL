#-> Ways to add comments <-
# This is a Comment
-- This is a Comment
/* This is a Comment */
/* This is a 
	multi-line.
    Comment
    ...
 */

# Intro to SQL in MySQL, basic commands and queries.
# The database used is Sakila from MySQL.
# This SQL script was created with MySQL Workbench.

-- USE: selects the database
USE sakila;

# Show the tables of the database.
SHOW TABLES;

-- DESCRIBE: obtains information about a table structure.
DESCRIBE film;

-- SELECT: retrieves the columns selected rows from one or more tables.
-- *: (wildcard) is used to select all the available columns.
-- FROM: indicates tha table o tables from which to retrieve rows.
-- LIMIT: is used to limit the number of rows returned by a SELECT query.
SELECT * FROM film LIMIT 5;

/* This query specifies the columns of information to retrieve
and limits the number of rows returned to 5. */
SELECT last_name, first_name FROM actor LIMIT 5;

# Retrieve data that match a given condition.
-- WHERE filters the result by applying a condition.
-- = is the equality comparison operator; it checks that the operands are equal. 

# Retrive the last name and first name of an actor with the Id 21.
SELECT last_name, first_name FROM actor WHERE actor_id = 21;

# Aliases for columns.
-- AS is used to assign temporary names to tables, columns and even subqueries.
# Assign an alias to the columns last_name and first_name.
SELECT last_name AS "Last Name",
	   first_name AS "First Name"
FROM actor LIMIT 5;

# Aliases for tables.
# A table alias is defined right after the table name in the FROM clause.
# The keyword AS is optional. 
/* NOTE: Once the alias has been defined, the canonical table name 
cannot be used. */
SELECT c.category_id, c.name 
FROM category c;
