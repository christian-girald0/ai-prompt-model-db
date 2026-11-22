"""
db.py 

script to talk to SQL
"""

# --- IMPORTS ---
import mysql.connector

# config data
HOST = "localhost"
USER = "root"
PASSWORD = ""
DATABASE = "ai_prompt_model_db"

def connection():
    """
    opens the connection with SQL using the config above
    returns - an active connection
    """
    connection = mysql.connector.connect(
        host = HOST,
        user = USER,
        password = PASSWORD,
        database = DATABASE
    )
    return connection


def run_select(sql, values=()):
    """
    runs a "SELECT" 
    returns - the column(s) and row(s)
    """
    with connection() as conn, conn.cursor() as cursor:
        cursor.execute(sql, values)

        columns = cursor.column_names
        rows = cursor.fetchall()

    return columns, rows


def run_edit(sql, values=()):
    """
    runs an edit, such as INSERT, UPDATE or DELETE
    returns - number of rows changed
    """
    with connection() as conn, conn.cursor() as cursor:
        cursor.execute(sql, values)
        
        conn.commit()
        count = cursor.rowcount

    return count


def run_procedure(name, args):
    """
    calls a procedure given in db-build.sql
    """
    with connection() as conn, conn.cursor() as cursor:
        result = cursor.callproc(name, args)
        conn.commit()

    return result
