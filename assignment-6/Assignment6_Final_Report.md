
# Assignment 6: Final Report & Documentation

## Group 31: AI Prompt & Model Management System

**Christian Giraldo and Sehaj Grewal**  
**CP363: Database I**  
**Professor: Haytham Qushtom**  
**Wilfrid Laurier University**  
**November 22, 2026**

---

## 1. Introduction

The AI Prompt & Model Management System is a database application designed to manage users, AI providers, models, prompts, conversations, messages, responses, and payments.

The system uses MySQL to store information and Python with Streamlit to provide a user interface.

The goal of this project was to combine the database design and SQL work from previous assignments into a working application.

## 2. ER/EER Diagram

The ER/EER diagram was developed during Assignment 1 and used to create the relational schema in Assignment 2.

The diagram represents the main entities and their relationships, including humans, providers, models, prompts, conversations, messages, responses, and payments.

**The final ER/EER diagram must be inserted here before submission.**

## 3. Final Database Schema

The database is named `ai_prompt_model_db`.

The final schema is implemented in `db-build.sql`, which creates the database tables, relationships, views, functions, procedures, and indexes.

The schema separates different entities into related tables to reduce unnecessary duplication and improve data consistency.

Primary keys identify individual records, while foreign keys connect related records.

The database normalization was documented in Assignment 4, where functional dependencies, candidate keys, and normal forms were examined.

**The complete final schema is provided in `db-build.sql`.**

## 4. Application Functionality

The application was developed using Streamlit and connects to the MySQL database.

It includes three main tabs.

### Queries

The Queries tab allows users to select and execute SQL queries developed in previous assignments.

The results are displayed directly in the application.

![AI Prompt & Model Management System ER/EER Diagram](references/er-diagram.png)

### Tables

The Tables tab allows users to view records from the database.

It also supports inserting, updating, and deleting records.

![Human Table](references/human_table.png)

### Procedures

The Procedures tab allows users to execute stored procedures.

These procedures perform database operations and return results.

![Human Report Procedure](references/human_report.png)

## 5. Database Operations and Constraints

The application supports Create, Read, Update, and Delete operations.

### Insert

Users can add records to the database.

Invalid records may be rejected when they violate required constraints.

![Invalid Insert](references/adding_human_wrong.png)

A valid record can be inserted successfully.

![Successful Insert](references/adding_human.png)

### Update

Users can modify existing records through the application.

![Original Record](references/human_before_change.png)

![Updated Record](references/human_after_change.png)

### Delete

The database uses foreign key constraints to protect related records.

An attempt to delete a referenced record may fail.

![Invalid Delete](references/deleting_human_wrong.png)

Records without conflicting references can be deleted.

![Successful Delete](references/deleting_human.png)

These operations demonstrate how database constraints help maintain data consistency.

## 6. Views and Functions

The application also demonstrates database views and stored functions.

Views allow information from the database to be displayed using predefined SQL statements.

![Billing View](references/billing_view.png)

Stored functions perform calculations using database values.

For example, the `conversationCost` function calculates the cost associated with a conversation.

![Conversation Cost](references/conversation_cost.png)

## 7. Relational Algebra and Optimization

The SQL queries used by the application are documented in:

`Sehaj.relational-algebra-optimization.md`

This file includes the original relational algebra expressions, optimized expressions, and explanations of the optimization techniques.

The techniques discussed include applying selections earlier, projecting required columns before joins, and reducing unnecessary intermediate results.

## 8. Database Integration and Consistency

The database integration and consistency work is documented in:

`Sehaj.database-integration-consistency.md`

This documentation explains the database connection, CRUD operations, normalization, relationships, constraints, and testing.

The application uses MySQL constraints to help prevent invalid data from being stored.

The sample data includes realistic examples of AI prompts, conversations, model responses, and payments.

## 9. Instructions for Running the Application

### Step 1: Set Up the Database

Install MySQL and run the database build script.

The script is named:

`db-build.sql`

It creates the database and loads the required sample data.

### Step 2: Install Python Dependencies

Open a terminal and navigate to the `assignment-6/gui` folder.

Run:

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

### Step 3: Start the Application

Run:

```bash
streamlit run main.py
```

The application should open in a browser at:

`http://localhost:8501`

### Step 4: Use the Application

Users can:

- Run SQL queries through the Queries tab.
- View, insert, update, and delete records through the Tables tab.
- Execute stored procedures through the Procedures tab.

The database connection uses the MySQL root account by default. If a password is required, the application asks the user to enter it.

More detailed setup instructions are available in `assignment-6/README.md`.

## 10. Design Experience and Conclusion

This project allowed us to apply database concepts learned throughout CP363 to a working application.

We used relational database design, SQL queries, normalization, primary keys, foreign keys, views, functions, and stored procedures.

One important part of the project was connecting the database to a user interface. This allowed us to see how database operations work in an application rather than only through SQL commands.

We also learned the importance of database constraints. Testing insertions, updates, and deletions showed how constraints help protect data consistency.

Overall, the project helped us better understand how database design, SQL, and application development work together to create a functional system.

---

