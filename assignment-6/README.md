# Assignment 6 - Application Demonstration & Documentation

`Streamlit` as an app connected to our `ai_prompt_model_db` database

- Queries tab: it runs all queries developed. Select one from the list and hit "Run"

- Tables tab: it shows all rows from any table selected. One can alos add, edit or delete rows

- Procedures tab: it runs the three different procedures developed

## Files
- `db-build.sql`: Creates the `ai_prompt_model_db` database, its tables, views, functions, procedures, indexes and fills out sample data
- `gui/db.py`: Database connection and SQL execution file
- `gui/main.py`: Streamlit app
- `gui/queries.py`: All queries developed
- `gui/views.py`: All views developed
- `gui/tables_edit.py`: Helped for adding, editing, and deleting rows from the database
- `gui/requirements.txt`: required dependences and libraries 

## Running the app

From the root for assignment-6, run the script below to load our database: 

```python
mysql -u root -p < db-build.sql
```

You will be prompted to enter a password for root. If you don't have one, like I do, simply leave it blank.

## Setting up Python

From the gui foder, create and activate the virtual environment and install required packages:

```python
cd assignment-6/gui
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

## Starting the `AI Prompt Model Database` app

From the gui folder with the virtual environment activated (source .venv/bin/activate), run: 

```python
streamlit run main.py
```

The `AI Prompt Model Database` app will run in your browser, listening at port 8501 under
http://localhost:8501

To stop it, press `Ctrl + C`

Please note that the database connection uses root with no password by default. 
> If your MySQL root account has a password, then the app will ask you to enter it

## REFERENCES
https://docs.streamlit.io/develop/api-reference
