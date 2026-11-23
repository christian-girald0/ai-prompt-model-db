
# Assignment 6: Application Demonstration & Final Report

## Group 31: AI Prompt & Model Management System

**Christian Giraldo**  
**Sehaj Grewal**

**CP363: Database I**  
**Professor: Haytham Qushtom**  
**Wilfrid Laurier University**  
**November 22, 2026**

---

## 1. Introduction

The AI Prompt & Model Management System is a database application designed to manage AI prompts, models, conversations, messages, responses, and payments.

The purpose of Assignment 6 was to combine the database design and SQL work completed in Assignments 1–5 into a working application.

Our application uses MySQL to store data and Python with Streamlit to provide a user interface. Users can view database records, run SQL queries, insert new records, update existing records, delete records, and execute stored procedures.

The application demonstrates how database concepts such as normalization, primary keys, foreign keys, constraints, joins, views, and stored procedures work together in a practical system.

---

## 2. ER/EER Diagram – Assignment 1

In Assignment 1, we developed an ER/EER diagram to represent the entities and relationships in our AI Prompt & Model Management System.

The diagram includes entities such as HUMAN, PROVIDER, MODEL, PROMPT, PROMPT_VERSION, CONVERSATION, MESSAGE, RESPONSE, PAYMENT_METHOD, and PAYMENT.

The diagram also shows the relationships between these entities and their cardinalities.

For example:

- One provider can provide multiple models.
- One human can create multiple prompts and conversations.
- One conversation can contain multiple messages.
- One payment method can be associated with multiple payments.
- One prompt can have multiple versions.

PROMPT_VERSION is a weak entity because it depends on PROMPT. It uses the combination of prompt_id and version_number as its primary key.

The ER/EER diagram served as the foundation for creating the relational database schema.

### ER/EER Diagram

![AI Prompt & Model Management System ER/EER Diagram](references/er-diagram%20%281%29.png)

---

## 3. Relational Schema – Assignment 2

In Assignment 2, we converted the ER/EER model into a relational database schema.

Each major entity became a table, and relationships were implemented using primary keys and foreign keys.

Our database is named `ai_prompt_model_db`.

The main tables include:

| Table | Purpose |
|---|---|
| human | Stores user information |
| provider | Stores AI provider information |
| model | Stores AI models and pricing |
| prompt_category | Organizes prompts into categories |
| prompt | Stores saved prompts |
| prompt_version | Stores different versions of prompts |
| conversation | Stores user conversations |
| message | Stores messages within conversations |
| response | Stores AI response information |
| payment_method | Stores user payment methods |
| payment | Stores payment transactions |

Primary keys uniquely identify records, while foreign keys connect related tables.

For example, `model.provider_id` references `provider.provider_id`, and `conversation.human_id` references `human.human_id`.

Constraints such as NOT NULL, UNIQUE, CHECK, and FOREIGN KEY help prevent invalid data from being stored.

The complete final database schema, including primary keys, foreign keys, constraints, and table definitions, is available in [db-build.sql](db-build.sql).

---

## 4. Database Construction and Sample Data – Assignment 3

In Assignment 3, we created the database tables and inserted sample data using SQL.

This data was used to test database relationships and execute SQL queries.

The sample records include AI providers, models, humans, prompts, conversations, messages, responses, and payments.

Examples of conversations include SQL Assignment Help, Python Programming, Lecture Review, Budget Planning, Database Concepts, Java Debugging, and Exam Preparation.

These records represent realistic examples of how someone might use an AI prompt and model management application.

The sample data also allows us to test joins, filtering, grouping, aggregations, and database constraints.

For Assignment 6, the database build script creates and populates the database so that the application can be demonstrated.

---

## 5. Database Normalization – Assignment 4

In Assignment 4, we examined functional dependencies, candidate keys, and normal forms to evaluate the database design.

The goal of normalization was to reduce unnecessary duplication and prevent insertion, update, and deletion anomalies.

We evaluated the tables using normalization concepts including First Normal Form (1NF), Second Normal Form (2NF), Third Normal Form (3NF), and Boyce-Codd Normal Form (BCNF).

Separating information into related tables helps maintain data consistency.

For example, provider information is stored separately from model information. A model references its provider through `provider_id` instead of repeating all provider details.

Similarly, prompt versions are stored separately from prompts, allowing multiple versions of the same prompt to be maintained.

The normalization analysis from Assignment 4 provides the basis for checking the final database against the required 3NF/BCNF design.

---

## 6. Advanced SQL – Assignment 5

Assignment 5 introduced more advanced database operations.

Our work included advanced SQL queries, views, stored functions, stored procedures, and query performance analysis.

The queries used techniques such as joins, subqueries, Common Table Expressions (CTEs), aggregation, set operations, and window functions.

We also examined SQL query performance using EXPLAIN and indexes.

The stored functions and procedures from Assignment 5 were incorporated into the final database build and application.

For example, the `conversationCost` function calculates the cost associated with a conversation.

These features allow the application to perform more advanced operations than simply displaying table records.

---

## 7. Application Development – Assignment 6

The final application was developed using Python and Streamlit.

Streamlit provides a web-based interface that communicates with the MySQL database.

The application includes three main tabs: Queries, Tables, and Procedures.

### 7.1 Queries Tab

The Queries tab allows users to select and execute SQL queries developed during previous assignments.

Users select a query from the available options and click Run to display the results.

For example, the Active Models query displays active AI models and their providers.

![Active Models Query](references/active_models.png)

### 7.2 Tables Tab

The Tables tab allows users to select a database table and view its records.

It also supports Create, Read, Update, and Delete (CRUD) operations.

![Human Table](references/human_table.png)

### 7.3 Procedures Tab

The Procedures tab allows users to execute stored procedures.

For example, the `getHumanReport` procedure retrieves conversation information for a selected human.

![Human Report Procedure](references/human_report.png)

---

## 8. CRUD Operations and Data Consistency

Our application supports the four main CRUD operations.

### 8.1 Create

Users can insert new records through the application.

When a user enters invalid information, the database may reject the insertion because of its constraints.

The following screenshot demonstrates an unsuccessful insertion.

![Invalid Insert](references/adding_human_wrong.png)

When valid information is entered, the record can be added successfully.

![Successful Insert](references/adding_human.png)

The updated table shows the inserted record.

![Human After Insertion](references/human_after_insertion.png)

### 8.2 Read

Users can view records from the database using the Tables tab.

The application also allows users to retrieve information through SQL queries and views.

### 8.3 Update

Users can modify existing records through the application.

The following screenshots show a record before and after an update.

**Before:**

![Before Update](references/human_before_change.png)

**After:**

![After Update](references/human_after_change.png)

### 8.4 Delete

Users can delete records when doing so does not violate database constraints.

For example, deleting a human record that is referenced by another table may fail because of foreign key constraints.

![Invalid Delete](references/deleting_human_wrong.png)

Deleting a record without conflicting references can succeed.

![Successful Delete](references/deleting_human.png)

These examples demonstrate how database constraints help maintain referential integrity and prevent inconsistent data.

---

## 9. Database Views and Stored Functions

The application also supports database views and stored functions.

Views provide predefined SQL results and can simplify the retrieval of information from multiple tables.

For example, the billing view displays billing-related information.

![Billing View](references/billing_view.png)

Stored functions perform calculations using database values.

The `conversationCost` function calculates the cost associated with a conversation.

![Conversation Cost](references/conversation_cost.png)

These features demonstrate how SQL can be used to perform more complex database operations.

---

## 10. Relational Algebra and Query Optimization

For Assignment 6, the SQL queries used by the application were also represented using relational algebra.

The relational algebra documentation includes:

1. The original SQL query.
2. The original relational algebra expression.
3. An optimized relational algebra expression.
4. An explanation of the optimization technique.

Optimization techniques include applying selections earlier, projecting only necessary columns, and reducing unnecessary intermediate results.

The relational algebra work is documented separately in:

[Relational Algebra & Optimization](Sehaj.relational-algebra-optimization.md)

This file provides the detailed expressions and explanations for the application's SQL queries.

---

## 11. Database Integration and Data Consistency

The application connects to the MySQL database and allows users to interact with stored records.

The database uses primary keys, foreign keys, and other constraints to help maintain consistency.

The application demonstrates that valid database operations can succeed while operations that violate constraints may be rejected.

The database integration and consistency documentation is available in:

[Database Integration & Data Consistency](Sehaj.database-integration-consistency.md)

The database design is based on the earlier assignments, and the final implementation is provided in `db-build.sql`.

---

## 12. Application Files and Code Structure

The Assignment 6 folder contains the database build script, application source code, screenshots, and documentation.

The main application files are:

| File | Purpose |
|---|---|
| db-build.sql | Creates and populates the database |
| gui/db.py | Handles database connections and SQL execution |
| gui/main.py | Runs the Streamlit application |
| gui/queries.py | Contains application SQL queries |
| gui/views.py | Contains database views |
| gui/tables_edit.py | Handles adding, editing, and deleting records |
| gui/requirements.txt | Lists required Python packages |

The application separates database connections, queries, and table editing into different files.

This organization makes the code easier to read, understand, and maintain.

---

## 13. Instructions for Running the Application

### Step 1: Install Requirements

Make sure MySQL and Python are installed on the computer.

### Step 2: Create and Load the Database

Open a terminal and navigate to the `assignment-6` folder.

Make sure the `db-build.sql` file is inside this folder.

Run the following command:

```bash
mysql -u root -p < db-build.sql
```

Enter the MySQL root password when prompted.

This script creates the database and loads the required tables, data, and database objects.

### Step 3: Set Up Python

From the `assignment-6` folder, navigate to the GUI folder:

```bash
cd gui
```

Create a Python virtual environment:

```bash
python3 -m venv .venv
```

Activate the environment on macOS or Linux:

```bash
source .venv/bin/activate
```

Install the required packages:

```bash
pip install -r requirements.txt
```

### Step 4: Run the Application

Start Streamlit:

```bash
streamlit run main.py
```

The application will open in a web browser at:

`http://localhost:8501`

If the MySQL root account requires a password, the application will prompt the user to enter it.

### Step 5: Test the Application

Once the application is running, users can:

- Select and execute SQL queries.
- View database tables.
- Insert new records.
- Update existing records.
- Delete records.
- Execute stored procedures.

To stop the application, press Ctrl + C in the terminal.

---

## 14. Design Experience and Conclusion

This project allowed us to apply the database concepts learned throughout CP363 to a working application.

Starting with the ER/EER model in Assignment 1, we developed a relational schema, created tables, inserted sample data, examined normalization, and implemented advanced SQL features.

Assignment 6 brought these components together through a Streamlit application connected to MySQL.

One important part of the project was understanding how database constraints affect application operations. Testing insertions, updates, and deletions demonstrated how primary keys, foreign keys, and other constraints help maintain data consistency.

We also gained experience organizing SQL and Python code into separate files and creating an interface that allows users to interact with a relational database.

Overall, the project helped us understand how database design, SQL, normalization, and application development work together to create a functional database management system.

---


