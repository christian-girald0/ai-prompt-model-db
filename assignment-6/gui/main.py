"""
main.py

main window for the app
"""

# --- IMPORTS ---
import streamlit as st
import pandas as pd

import mysql.connector

import db
import queries
import views
import tables_edit

st.set_page_config(page_title="AI Prompt Model Database", layout="wide")
st.title("AI Prompt Model Database")

# Lets check the db 
if "password" in st.session_state:
    db.PASSWORD = st.session_state["password"]

try:
    conn = db.connection()
    conn.close()

except mysql.connector.Error as error:
    # 1045 error means the password is wrong :(
    if error.errno == 1045:
        st.warning("Wrong password entered. Please enter the root password")
        password = st.text_input("root password: ", type="password")

        if st.button("connect"):
            st.session_state["password"] = password
            st.rerun()
    
    elif error.errno == 1049:
        st.error("The database was not found. Run db-build.sql first to load our database")

    else:
        st.error(str(error))

    st.stop()

if "message" in st.session_state:
    st.success(st.session_state["message"])
    del st.session_state["message"]

queries_tab, tables_tab, procedures_tab = st.tabs(["queries", "tables", "procedures"])

# Queries tab
with queries_tab:
    query_name = []
    query_sql = []

    for name, sql in vars(queries).items():
        if not name.startswith("_"):
            query_name.append(name)
            query_sql.append(sql)

    for name, sql in vars(views).items():
        if not name.startswith("_"):
            query_name.append("VIEW: " + name)
            query_sql.append(sql)

    selected = st.selectbox("Query ", query_name)

    if st.button("run"):
        sql = query_sql[query_name.index(selected)]

        try:
            columns,rows = db.run_select(sql)
            st.write(str(len(rows)) + " rows")
            st.dataframe(pd.DataFrame(rows, columns=columns))

        except mysql.connector.Error as error:
            st.error(str(error))

# Tables tab
with tables_tab:
    table_name =[]

    for name in tables_edit.PRIMARY_KEYS_PER_TABLE:
        table_name.append(name)

    table = st.selectbox("table ", table_name)
    keys = tables_edit.PRIMARY_KEYS_PER_TABLE[table]

    columns, rows = tables_edit.view_rows(table)
    st.dataframe(pd.DataFrame(rows, columns=columns))

    st.subheader("Add a row")
    st.caption("Leave a box blank to use its default value. This applies to things like pimary keys with AUTO INCREMENT")

    with st.form("add_form"):
        add_box = []

        for column in columns:
            add_box.append(st.text_input(column, key="add " + table + " " + column))

        clicked = st.form_submit_button("Add row")

        if clicked:
            columns_to_add = []
            values_to_add = []

            for i in range(len(columns)):
                if add_box[i] != "":
                    columns_to_add.append(columns[i])
                    values_to_add.append(add_box[i])

            try:
                count = tables_edit.add_row(table, columns_to_add, values_to_add)
                st.session_state["message"] = str(count) + " rows added to " + table
                st.rerun()

            except mysql.connector.Error as error:
                st.error(str(error))


        # Edit
        st.subheader("Edit or delete a row ")

        row_label = []

        for row in rows:
            label = ""

            for key in keys:
                label += key + " " + str(row[columns.index(key)]) + " "
            row_label.append(label)

        selected = st.selectbox("row", row_label)

        if selected is not None:
            row = rows[row_label.index(selected)]
            key_values = []

            for key in keys:
                key_values.append(row[columns.index(key)])

            with st.form("edit_form"):
                edit_box = []

                for i in range(len(columns)):
                    value = row[i]

                    if value is None:
                        value = ""
                    edit_box.append(st.text_input(columns[i], value=str(value), key="edit " + table + " " + selected + " " + columns[i]))

                save_button = st.form_submit_button("Save changes")
                delete_button = st.form_submit_button("Delete row")

            if save_button:
                values = []

                for value in edit_box:
                    if value == "":
                        values.append(None)
                    else:
                        values.append(value)

                try:
                    count = tables_edit.edit_row(table, columns, values, key_values)
                    st.session_state["message"] = str(count) + " rows changed in " + table
                    st.rerun()

                except mysql.connector.Error as error:
                    st.error(str(error))

            if delete_button:

                try:
                    count = tables_edit.delete_row(table, key_values)
                    st.session_state["message"] = str(count) + " rows deleted from " + table
                    st.rerun()

                except mysql.connector.Error as error:
                    st.error(str(error))

# Procedures tab
with procedures_tab:
    # Human report
    st.subheader("Human report (getHumanReport) ")

    columns, humans = db.run_select(
        """
        SELECT 
            human_id,
            first_name,
            last_name
        FROM human;
        """
    )
    human_labels = []

    for human in humans:
        human_labels.append(str(human[0]) + " - " + human[1] + " " + human[2])

    selected_human = st.selectbox("Human ", human_labels)

    if st.button("Show report "):
        human_id = humans[human_labels.index(selected_human)][0]
        columns, rows = db.run_select("CALL getHumanReport(%s);", (human_id,))
        st.dataframe(pd.DataFrame(rows, columns=columns))

    # Remove expired cards
    st.subheader("Remove expired cards (removeExpiredCards) ")

    if st.button("Remove expired cards"):
        result = db.run_procedure("removeExpiredCards", (0,))
        st.success(str(result[0]) + "card(s) removed")

    # Archive conversations
    st.subheader("Old conversations (archiveConversation)")

    date = st.date_input("Archive conversations last updated before ")

    if st.button("Archive"):
        try:
            result = db.run_procedure("archiveConversation", (str(date) + " 00:00:00", 0))
            st.success(str(result[1]) + " conversation(s) archived")

        except mysql.connector.Error as error:
            st.error(str(error))
