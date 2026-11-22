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
    """


def run_edit(sql, values=()):
    """
    runs an edit, such as INSERT, UPDATE or DELETE
    """

def run_procedure(name, args):
    """
    calls a procedure given in db-build.sql
    """