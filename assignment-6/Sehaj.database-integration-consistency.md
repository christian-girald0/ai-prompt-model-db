
# Database Integration & Data Consistency

**CP363 – Assignment 6 | Group 31**  
**AI Prompt & Model Management System**

## 1. Database Integration

Our application uses MySQL to store and manage data for the AI Prompt & Model Management System.

The application was developed using Python and Streamlit. It connects to the `ai_prompt_model_db` database.

The main files used for database integration are:

- `db-build.sql` – Creates the database, tables, views, functions, procedures, indexes, and sample data.
- `gui/db.py` – Handles the database connection and SQL execution.
- `gui/main.py` – Runs the Streamlit application.
- `gui/queries.py` – Contains the SQL queries used by the application.
- `gui/views.py` – Contains the database views.
- `gui/tables_edit.py` – Contains functions for adding, editing, and deleting records.

These files allow the user interface to communicate with the database and display the results.

## 2. CRUD Operations

Our application supports the four main database operations: Create, Read, Update, and Delete.

### Create

Users can add new records to database tables through the application.

The database checks whether the entered values satisfy the table constraints before accepting them.

### Read

Users can select a table and view its records.

The application also allows users to execute SQL queries and display the results.

### Update

Users can edit existing records through the application.

The updated values are stored in the database when the operation succeeds.

### Delete

Users can delete records when doing so does not violate database constraints.

For example, deleting a human record that is still referenced by another table can fail because of foreign key constraints.

## 3. Database Normalization

Our database design follows the normalization work completed in Assignment 4.

Normalization helps reduce unnecessary duplication and prevents data inconsistencies.

The design uses separate tables for different entities, including:

- `human`
- `provider`
- `model`
- `prompt`
- `prompt_category`
- `prompt_version`
- `conversation`
- `message`
- `response`
- `payment`
- `payment_method`

These tables represent different parts of the AI Prompt & Model Management System.

Assignment 4 documents the functional dependencies, candidate keys, and normal forms used to evaluate the database design.

The final database should be checked against that work to confirm that it continues to satisfy the required 3NF/BCNF design.

## 4. Primary Keys and Foreign Keys

Primary keys uniquely identify records in a table.

Foreign keys connect related tables and help maintain referential integrity.

Examples of relationships in our database include:

- A model belongs to a provider.
- A conversation belongs to a human.
- A message belongs to a conversation.
- A response is associated with a message.
- A payment is associated with a payment method.
- A prompt version belongs to a prompt.

These relationships allow data to be stored in separate tables while maintaining connections between records.

## 5. Data Consistency and Constraints

Database constraints help prevent invalid or inconsistent data from being stored.

Our application demonstrates how constraints affect database operations.

For example:

1. Attempting to insert a record without a required value can produce an error.
2. Inserting a record with valid values can succeed.
3. Attempting to delete a referenced human record can fail because of database constraints.
4. Deleting an unreferenced record can succeed.
5. Updating an existing record can change the stored information.

These examples are demonstrated in the application's screenshots.

## 6. Sample Data

The `db-build.sql` file contains sample records used to test the database and application.

The sample data includes humans, prompts, prompt versions, conversations, messages, and other records.

The examples cover different uses of an AI system, such as:

- SQL assignment help
- Python programming
- Lecture review
- Budget planning
- Marketing ideas
- Database concepts
- Java debugging
- Exam preparation

These records allow the application to demonstrate queries and database operations using meaningful examples.

## 7. Testing and Verification

The application demonstration includes screenshots showing the following operations:

| Test | Expected Behaviour |
|---|---|
| Display table records | Records appear in the application |
| Execute a SQL query | Query results are displayed |
| Insert a valid record | Record is added successfully |
| Insert an invalid record | Database rejects the operation |
| Update a record | Stored values are changed |
| Delete an unreferenced record | Record is deleted |
| Delete a referenced record | Database prevents invalid deletion |
| Execute a stored procedure | Procedure results are displayed |

The screenshots in `Assignment 6 - Application Demonstration & Documentation.md` provide evidence of these operations.

## 8. Conclusion

The AI Prompt & Model Management System connects a Streamlit application to a MySQL database and supports CRUD operations, SQL queries, and stored procedures.

The database uses relationships and constraints to help maintain data consistency. The application demonstrations show that valid operations can succeed while invalid operations may be rejected.

The database design is based on the previous assignments, with the final schema requiring verification against the normalization requirements.

---

