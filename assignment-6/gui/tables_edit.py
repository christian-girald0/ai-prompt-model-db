"""
tables_edit.py

CRUD part of the GUI. Here, we'll be able to create, read, update and delete rows 
"""

# --- IMPORTS ---
import db

PRIMARY_KEYS_PER_TABLE={
    "human": ["human_id"],
    "provider": ["provider_id"],
    "model": ["model_id"],
    "effort_level": ["model_id", "effort_level"],
    "prompt_category": ["category_id"],
    "prompt": ["prompt_id"],
    "prompt_version": ["prompt_id", "version_number"],
    "conversation": ["conversation_id"],
    "message": ["message_id"],
    "response": ["response_id"],
    "payment_method": ["payment_method_id"],
    "payment": ["payment_id"]
}


def view_rows(table):
    """
    reads every row of a given table
    returns - the column(s) and row(s) ofc
    """
    sql = "SELECT * FROM " + table + ";"

    return db.run_select(sql)


def add_row(table, columns, values):
    """
    adds one row to a given table
    returns - the number of rows added to the table
    """
    flag = []

    for column in columns:
        flag.append("%s") # adding just one %s for each column

    sql = "INSERT INTO " + table
    sql += "( " + ", ".join(columns) + ")"
    sql += " VALUES (" + ", ".join(flag) +");"

    return db.run_edit(sql, values)


def edit_row(table, columns, values, key_values):
    """
    edits one row
    returns - number of row(s) changed
    """
    changes = []
    for column in columns:
        changes.append(column + " = %s")

    # the way we fidn the row is using the key columns
    match = []
    for key in PRIMARY_KEYS_PER_TABLE[table]:
        match.append(key + " = %s")

    sql = "UPDATE " + table
    sql += " SET " + ", ".join(changes)
    sql += " WHERE " + " AND ".join(match) + ";"

    values_to_add = []

    for value in values:
        values_to_add.append(value)
    for value in key_values:
        values_to_add.append(value)

    return db.run_edit(sql, values_to_add)


def delete_row(table, key_values):
    """
    deletes one row
    returns - number of rows deleted
    """
    match = []

    for key in PRIMARY_KEYS_PER_TABLE[table]:
        match.append(key + " = %s")

    sql = "DELETE FROM " + table
    sql += " WHERE " + " AND ".join(match) + ";"

    return db.run_edit(sql, key_values)
