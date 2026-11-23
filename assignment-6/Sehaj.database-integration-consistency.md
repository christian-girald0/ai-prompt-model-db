
# Database Integration & Data Consistency

**CP363 – Assignment 6 | Group 31**  
**AI Prompt & Model Management System**

## 1. Database Integration

Our first task was to create an ER/EER diagram, which we used to develop the relational schema. We then created the tables in MySQL and loaded the database with example data. Each entity was represented by a table, and foreign keys were used to connect related tables.

For Assignment 6, we used Streamlit to connect our application to `ai_prompt_model_db`. Through the application, we can view tables, run SQL queries, change records, and execute procedures.

The files used to connect the application and database are:

- `db-build.sql` – Creates the database, tables, views, functions, procedures, indexes, and sample data.
- `gui/db.py` – Handles the database connection and runs SQL statements.
- `gui/main.py` – Runs the Streamlit application.
- `gui/queries.py` – Contains the SQL queries used in the application.
- `gui/views.py` – Contains the views used in the application.
- `gui/tables_edit.py` – Contains the functions for adding, editing, and deleting records.

## 2. Adding, Viewing, Editing and Deleting Records

The Tables tab displays the records from whichever table we select. It also allows us to add, edit, and delete records.

### Adding Records

We tested adding a new human to the database. When required information was missing, the database returned an error. When the information was entered correctly, the record was added and appeared in the table.

### Viewing Records

We can select a table to see its records. The Queries tab also lets us choose a SQL query and press **Run** to display its results.

### Editing Records

We tested editing an existing human record. The screenshots show the information before and after the change.

### Deleting Records

We also tested deleting records. When a human was still referenced by another table, the database did not allow the deletion. When the record was not referenced, it could be deleted.

## 3. Normalization

In Assignment 4, we identified functional dependencies and candidate keys to determine the normal forms of our tables. We checked for partial dependencies, transitive dependencies, and determinants.

Some of the tables we examined were `model`, `effort_level`, and `response`. We documented the normalization steps in Assignment 4 and continued using this relational design in the final application.

## 4. Primary Keys, Foreign Keys and Referential Integrity

Primary keys identify individual records, while foreign keys connect records in different tables. In our database, MySQL rejects new or updated rows when a foreign key refers to a parent record that does not exist.

Examples of the relationships we created include:

- `model.provider_id` references `provider.provider_id`, so each model belongs to a provider.
- `effort_level.model_id` references `model.model_id`, so each effort level belongs to a model.
- `prompt.human_id` references `human.human_id`, so saved prompts belong to humans.
- `prompt_version.prompt_id` references `prompt.prompt_id`, so every prompt version belongs to a prompt.
- `conversation.human_id` references `human.human_id`, so conversations belong to humans.
- `message.conversation_id` references `conversation.conversation_id`, so messages belong to conversations.
- `response.message_id` references `message.message_id`. The unique constraint prevents more than one response from being linked to the same message.
- `payment_method.human_id` references `human.human_id`, so payment methods belong to humans.
- `payment.payment_method_id` references `payment_method.payment_method_id`, so payments are connected to payment methods.

## 5. Data Consistency and Constraints

We used the Tables tab to test whether the constraints were still enforced when changes were made through Streamlit.

The application screenshots show an unsuccessful insert with missing required information, followed by a successful insert. They also show that deleting a referenced human is rejected, while deleting an unreferenced record succeeds. Finally, the screenshots show a record before and after it was edited.

These tests demonstrate that using the application does not bypass the constraints created in MySQL.

## 6. Sample Data

In Assignment 3, we created and populated the database using the relational schema. Our example records included humans, providers, models, prompts, conversations, messages, responses, and payments.

We used these records to run queries and check how the tables were connected. The `db-build.sql` file is included in Assignment 6 so the database and its sample data can be loaded again.

## 7. Application Testing

Our Streamlit application has three main tabs:

- **Queries:** We can choose one of the SQL queries developed in previous assignments and run it to see the results.
- **Tables:** We can view table records and add, edit, or delete rows.
- **Procedures:** We can run the three procedures developed in Assignment 5.

The screenshots in `Assignment 6 - Application Demonstration & Documentation.md` show the application running queries and procedures, displaying tables, and handling valid and invalid changes to records.

## 8. Conclusion

We began by creating the ER/EER diagram, developing the relational schema, and adding sample data. In later assignments, we worked on normalization, SQL queries, views, functions, and procedures.

For Assignment 6, we connected the MySQL database to a Streamlit application. We can now run queries, view tables, insert or change records, delete records, and execute procedures through the interface. The screenshots also show what happens when a database constraint is violated.


