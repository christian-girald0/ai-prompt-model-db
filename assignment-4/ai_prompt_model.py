"""
This program loads our ai-prompt-model-db.sql and provides a simple CLI 
menu to create, load and query the database.
"""
# --- IMPORTS ---
import subprocess

# --- CONSTANTS ---
SCHEMA_FILE = "assignment-2/schema.sql"
DB_FILE = "assignment-3/ai-prompt-model-db.sql"
C_QUERY_FILE = "assignment-3/christian_queries.sql"
COMMAND = ["mysql", "-u", "root", "-t"]
DB_NAME = "ai_prompt_model_db"


print(f"Welcome to the AI Prompt Model Database CLI! This program will help you create, load, and query the database '{DB_NAME}\n'")

while True:
    print(f"""\n
    Menu:
    1. Create database
    2. Load database
    3. Query database
    4. Exit
    """)

    choice = input("Please select your option: ")

    if choice == "1":
        # create database
        file = SCHEMA_FILE
        command = COMMAND
        response = f"{DB_NAME} has been created!"

    elif choice == "2":
        # load database
        file = DB_FILE
        command = COMMAND
        response = f"Data has been inserted into {DB_NAME}"

    elif choice == "3":
        # query database
        file = C_QUERY_FILE
        command = ["mysql", "-u", "root", "-t", "-v"]
        response = "All queries ran!"

    elif choice == "4":
        print("Adios!")
        break

    else:
        print("Wrong option! Please select either 1, 2, 3, 4.")
        continue

    with open(file) as fv:
        result = subprocess.run(command, stdin=fv)

    if result.returncode == 0:
        print(response)
    else:
        print("Yikes, that didn't work. Maybe try to create the database first (1), then populate it (2)")
