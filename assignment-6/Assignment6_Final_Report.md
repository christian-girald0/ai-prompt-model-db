
# Assignment 6: Application Demonstration & Final Report

## Group 31: AI Prompt & Model Management System

Christian Giraldo - 169110771  
Sehaj Grewal - 169091023

CP363: Database I  
Professor: Haytham Qushtom

Wilfrid Laurier University  
November 22, 2026

---

## 1. Introduction

This database supports a program that offers AI prompt and model management as a paid service.

Our database is called `ai_prompt_model_db`. The program allows access to models from different providers through the use of APIs. As is common in the industry, providers may charge on a per token-basis. That's why each model stores its input and output price per million tokens.

Humans pay to use the service. That's why we store their payment methods and payments.

Every AI reply is stored as a message, and the more elaborate details of the API call (like tokens, response time and cost) are saved in a response.

Humans are able to save prompts to reuse at a later time, if they please. Every edit made to a prompt is kept as a new version.

Finally, paying providers is out of scope for this intended database.

For Assignment 6, we used Streamlit as an app connected to our `ai_prompt_model_db` database. This lets us run the queries developed in previous assignments and work with the database through an interface.

---

## 2. ER/EER Diagram – Assignment 1

The ER/EER model that was created in Assignment 1 was used to create relational tables through MySQL.

The diagram includes the entities HUMAN, PROVIDER, MODEL, PROMPT_CATEGORY, PROMPT, PROMPT_VERSION, CONVERSATION, MESSAGE, RESPONSE, PAYMENT_METHOD and PAYMENT.

The relationships show how the entities connect. For example, a provider can provide multiple models, a human can start multiple conversations, and a conversation can contain multiple messages.

PROMPT_VERSION is a weak entity because each version belongs to a prompt. Its key includes the prompt ID and version number.

### ER/EER Diagram

![AI Prompt & Model Management System ER/EER Diagram](references/er-diagram%20%281%29.png)

---

## 3. Relational Schema – Assignment 2

The ER/EER model that was created in Assignment 1 was used to create relational tables through MySQL. The original design has been represented such that each entity is a table, and the relationships between the entities are implemented through foreign keys.

The final database contains tables for humans, providers, models, levels of effort, prompt categories, prompts, versions of prompts, conversations, messages, responses, payment methods and payments.

The main tables are:

| Table | Purpose |
|---|---|
| human | Human accounts and information |
| provider | AI providers |
| model | Models offered by providers |
| effort_level | Effort levels supported by models |
| prompt_category | Categories for saved prompts |
| prompt | Prompts saved by humans |
| prompt_version | Versions of saved prompts |
| conversation | Conversations started by humans |
| message | Messages within conversations |
| response | Details of AI responses |
| payment_method | Payment methods belonging to humans |
| payment | Payments made through payment methods |

### Referential Integrity

In our `ai_prompt_model_db`, MySQL rejects new or updated rows when their foreign key points to a missing parent. This way, no row can reference a parent that no longer exists or does not exist.

Some examples from Assignment 2 are:

- `model.provider_id` references `provider.provider_id`. Every model in our database belongs to a provider.
- `effort_level.model_id` references `model.model_id`. Every effort level registered in our database belongs to a model.
- `prompt.human_id` references `human.human_id`. Every prompt created belongs to a human.
- `prompt_version.prompt_id` references `prompt.prompt_id`. Every prompt version belongs to a prompt.
- `conversation.human_id` references `human.human_id`. Every conversation created belongs to a human.
- `message.conversation_id` references `conversation.conversation_id`. Every message belongs to a conversation.
- `response.message_id` references `message.message_id`. Every response references a message. Being a UNIQUE key, it prevents multiple responses for the same message.
- `payment_method.human_id` references `human.human_id`. Every payment method used belongs to a human.
- `payment.payment_method_id` references `payment_method.payment_method_id`. Every payment processed references a payment method.

The complete final schema, including the table definitions and constraints, is in [db-build.sql](db-build.sql).

---

## 4. Database Construction and Sample Data – Assignment 3

In Assignment 3, we used the relational schema to create and populate our database.

The database includes sample records for humans, providers, models, prompts, conversations, messages, responses and payments.

These records were used to run queries and test the relationships between the tables.

For Assignment 6, the database can be created and loaded using `db-build.sql`.

This script creates the `ai_prompt_model_db` database, its tables, views, functions, procedures, indexes and fills out sample data.

---


## 5. Normalization – Assignment 4

In assignment four, we identified the functional dependencies and candidate keys for each of our tables to identify their normal forms. We analyzed each table for partial dependencies, transitive dependencies, and determinants.

In our normalization work, we looked at the following tables as examples:

### Model

`model(model_id, provider_id, name, version, context_window, released_on, input_price_per_million_tokens, output_price_per_million_tokens, status)`

The candidate key for this table is `model_id`.

This table is in 1NF since every attribute has only one value and `model` has a primary key. The multivalued `effort_level` attribute was moved into its own table.

This table is in 2NF since it is in 1NF and all non-key columns depend entirely upon each candidate key.

This table is in 3NF since it is in 2NF and does not contain any transitive dependencies.

This table is in BCNF since every determinant in this table is a candidate key.

Therefore, decomposition is not necessary for this table.

### Effort Level

`effort_level(model_id, effort_level)`

The candidate key for this table is `(model_id, effort_level)`.

This table is in 1NF since every row contains only one model and one `effort_level`.

This table is in 2NF since it is in 1NF and does not contain any non-key columns that could be partially dependent upon the composite key.

This table is in 3NF since it is in 2NF and does not contain any transitive dependencies.

This table is in BCNF since its only determinant is its candidate key.

Therefore, decomposition is not necessary for this table.

### Response

`response(response_id, message_id, tokens_received, response_time_ms, cost, received_at, status)`

The candidate keys for this table are `response_id` and `message_id`.

Since `message_id` is unique and cannot contain null values, every `message_id` represents a single response.

Since both candidate keys consist of single attributes, there are no partial dependencies present in this table.

Since no non-key attribute determines another non-key attribute in this table, there are no transitive dependencies present in this table.

This table is in BCNF since every determinant in this table is a candidate key.

Therefore, decomposition is not necessary for this table.

Our full normalization analysis was documented in assignment four.

---

## 6. Advanced SQL – Assignment 5

In assignment five, we created more complicated SQL queries based on the database that was used in previous assignments.

Examples of these queries include:

- Ranking AI models based on average response time per provider.
- Identifying active users with saved prompts and successful responses from AI.
- Identifying unused or rarely used AI models in archived conversations.
- Compare prompt categories by the total number of prompts, different versions, and the average number of tokens in each prompt.

For instance, when we query to rank AI models, we use `ROW_NUMBER()`, which is partitioned on each model's provider and then ordered by the model's average response time.

The next query will provide you with the number of active prompt requests that have been made, the number of successful responses provided to those requests, and the total cost incurred by each of the active users for use of our AI services.

The fifth assignment also included views, functions and procedures that we used when developing the final product.

The "Procedures" tab in the sixth assignment runs the three different procedures which were developed during the fifth assignment.

---



## 7. Application Functionality – Assignment 6

We used Streamlit as an app connected to our `ai_prompt_model_db` database.

The application has three main tabs.

### Queries

The Queries tab runs all queries developed. Select one from the list and hit "Run".

The results are displayed in the application.

![Active Models Query](references/active_models.png)

### Tables

The Tables tab shows all rows from any table selected. One can also add, edit or delete rows.

![Human Table](references/human_table.png)

### Procedures

The Procedures tab runs the three different procedures developed.

![Human Report Procedure](references/human_report.png)

---

## 8. Adding, Editing and Deleting Records

The Tables tab lets us test database operations and see how the constraints work.

### Adding Values to a Table

Adding a value without a default constraint results in an error:

![Invalid Insert](references/adding_human_wrong.png)

Otherwise, it goes through:

![Successful Insert](references/adding_human.png)

Final table after adding a test human:

![Human After Insertion](references/human_after_insertion.png)

### Deleting Values

To delete an entry that's still referenced fails per constraints:

![Invalid Delete](references/deleting_human_wrong.png)

But, when deleting one without references:

![Successful Delete](references/deleting_human.png)

### Editing Values

To edit an entry:

Original:

![Before Update](references/human_before_change.png)

Edited:

![After Update](references/human_after_change.png)

These examples show that the database constraints are still being enforced when we use the Streamlit application.

---

## 9. Views and Functions

Our application also includes the views and functions developed in the previous assignments.

### Views

![Billing View](references/billing_view.png)

### Conversation Cost

![Conversation Cost](references/conversation_cost.png)

The conversation cost function is used to calculate costs using information stored in the database.

---

## 10. Relational Algebra and Optimization

The relational algebra and optimization work for Assignment 6 is in a separate file.

[Relational Algebra & Optimization](Sehaj.relational-algebra-optimization.md)

This file documents the SQL queries in `gui/queries.py` and the views selected by `gui/views.py`.

For each query, we included the original SQL query, original relational algebra, optimized relational algebra and an optimization explanation.

For example, the Active Models query joins the `model` and `provider` tables and filters records where both are active.

The optimized expression applies selection to each table before joining them. This reduces the number of rows involved in the join and can improve query performance.

The optimized expressions are conceptual improvements, not measured execution-plan results.

---

## 11. Database Integration and Consistency

The Streamlit application connects to the MySQL database and executes queries against `ai_prompt_model_db`.

Database connection and SQL execution are handled in `gui/db.py`.

The Tables tab allows us to add, edit, and delete records, while the Queries tab executes the queries that were developed in previous assignments.

Tests in Section 8 demonstrate that the database prevents operations that violate its constraints.

Our additional work related to integrating databases and maintaining consistency is documented in:

[Database Integration & Data Consistency](Sehaj.database-integration-consistency.md)

---


## 12. Application Files

The Assignment 6 folder contains the following files:

| File | Description |
|---|---|
| `db-build.sql` | Creates the database, tables, views, functions, procedures, indexes and sample data |
| `gui/db.py` | Database connection and SQL execution file |
| `gui/main.py` | Streamlit app |
| `gui/queries.py` | All queries developed |
| `gui/views.py` | All views developed |
| `gui/tables_edit.py` | Helper/functions for adding, editing and deleting rows from the database |
| `gui/requirements.txt` | Required dependencies and libraries |

The `references` folder contains the screenshots used to demonstrate the application.

---

## 13. Running the Application

### Loading the Database

From the `assignment-6` folder, run the script below to load our database:

```bash
mysql -u root -p < db-build.sql
```

You will be prompted to enter a password for root.

### Setting Up Python

From the `assignment-6` folder, go into the GUI folder:

```bash
cd gui
```

Create and activate the virtual environment and install the required packages:

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

### Starting the AI Prompt Model Database App

From the GUI folder with the virtual environment activated, run:

```bash
streamlit run main.py
```

The AI Prompt Model Database app will run in your browser, listening at port 8501:

http://localhost:8501

To stop it, press `Ctrl + C`.

Please note that the database connection uses root with no password by default. If your MySQL root account has a password, then the app will ask you to enter it.

---


## 14. Conclusion

Our first task was to create an ER/EER diagram, which we then used to develop the Relational Schema for the project. Next, we loaded the database with some example data.

We then moved on to working with functional dependencies, normalization, SQL queries, views, functions, and procedures in later assignments.

We used Streamlit to connect the app with the database in assignment six.

We have the ability to run queries, see tables, insert/modify/remove rows from those tables and run procedures.

The screenshots provide an example of how the application functions correctly, as well as how a user can see when there has been a violation of a constraint set up in the database.

The final database construction script(s), as well as the GUI files, are provided in Assignment Six. In addition, there is a relational algebra document and a database integration document.




