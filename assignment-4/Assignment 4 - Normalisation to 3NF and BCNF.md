# ***Assignment 4: Normalisation to 3NF and BCNF***

------

## **Group 31: AI Prompt & Model Management System**


Christian Giraldo - 169110771
Sehaj Grewal - 169091023


CP363: Database I 
Professor: Haytham Qushtom


Wilfrid Laurier University
November 08, 2026


---

This database supports a program that offers AI prompt and model management as a paid service. To design it, we made some assumptions as follows: 

- Humans pay to use the service. That's why we store their payment methods and payments.
- The program allows access to models from different providers through the use of APIs. As is common in the industry, providers may charge on a per token-basis. That's why each model stores its input and output price per million tokens.
- Every AI reply is stored as a message, and the more elaborate details of the API call (like tokens, response time and cost) are saved in a response.
- Humans are able to save prompts to reuse at a later time, if they please. Every edit made to a prompt is kept as a new version.
- Finally, paying providers is out of scope for this intended database.

Under those assumptions and following Assignment 2's schema, an analysis of normal form is shown below. 

---

## `provider`

provider(provider_id, name, email, phone, address, website, terms_url, provider_since, status)

<u>**Candidate keys:**</u>
- provider_id PRIMARY KEY
- name UNIQUE NOT NULL

**Functional Dependencies**

1. *FD1:*
    provider_id -> name, email, phone, address, website, terms_url, provider_since, status
    Since provider_id is the primary key, each provider then has one value for each attribute.

2. *FD2:*
    name -> provider_id, email, phone, address, website, terms_url, provider_since, status. 
    Since name is unique and not null, each name identifies one provider. 

- *Partial dependencies:*
    There are none as both candidate keys are single attributes and no FD has part of a key on its left side
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute

- *Determinants*
    - provider_id (FD1)
    - name (FD2)

**Normal Forms**

> `provider` is in 1NF because every attribute has a single value and `provider` has a primary key

> `provider` is in 2NF because it is in 1NF and every non-key column depends on the whole of each candidate key

> `provider` is in 3NF because it is in 2NF with no transitive dependencies 

> `provider` is in BCNF because every determinant in the table is a candidate key

Therefore, decomposition is not needed for `provider`


## `prompt_category`

prompt_category(category_id, category_name, description, created_at, last_updated, status)

<u>**Candidate keys:**</u>
- category_id PRIMARY KEY
- category_name UNIQUE NOT NULL

**Functional Dependencies**

1. *FD1:*
    category_id -> category_name, description, created_at, last_updated, status

    Since category_id is the primary key, each category then has one value for each attribute.

2. *FD2:*
    category_name -> category_id, description, created_at, last_updated, status
    
    Since category_name is unique and not null, each category name identifies one category

- *Partial dependencies:*
    There are none as both candidate keys are single attributes and no FD has part of a key on its left side
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute

- *Determinants*
    - category_id (FD1)
    - category_name (FD2)

**Normal Forms**

> `prompt_category` is in 1NF because every attribute has a single value and `prompt_category` has a primary key

> `prompt_category` is in 2NF because it is in 1NF and every non-key column depends on the whole of each candidate key

> `prompt_category` is in 3NF because it is in 2NF with no transitive dependencies 

> `prompt_category` is in BCNF because every determinant in the table is a candidate key

Therefore, decomposition is not needed for `prompt_category`


## `model`

model(model_id, provider_id, name, version, context_window, released_on, input_price_per_million_tokens, output_price_per_million_tokens, status)

<u>**Candidate keys:**</u>
- model_id PRIMARY KEY

**Functional Dependencies**

1. *FD1:*
    model_id -> provider_id, name, version, context_window, released_on, input_price_per_million_tokens, output_price_per_million_tokens, status

    Since model_id is the primary key, each model then has one value for each attribute.

- *Partial dependencies:*
    There are none as the only candidate key is a single attribute and no FD has part of a key on its left side
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute

- *Determinants*
    - model_id (FD1)

**Normal Forms**

> `model` is in 1NF because every attribute has a single value and `model` has a primary key. The multivalued `effort_level` attribute was moved to its own table

> `model` is in 2NF because it is in 1NF and every non-key column depends on the whole of each candidate key

> `model` is in 3NF because it is in 2NF with no transitive dependencies 

> `model` is in BCNF because every determinant in the table is a candidate key

Therefore, decomposition is not needed for `model`


## `effort_level`

effort_level(model_id, effort_level)

<u>**Candidate keys:**</u>
- (model_id, effort_level) PRIMARY KEY

**Functional Dependencies**

1. *FD1:*
    model_id, effort_level -> model_id, effort_level

    This is a trivial functional dependency because the right side is already in the left side. So, model_id does not determine effort_level because a model can support multiple levels and effort_level doesn't determine model_id because multiple models can share the same level. Therefore, no non-trivial FD holds.

- *Partial dependencies:*
    There are none as the key has two attributes and neither key attribute determines the other
- *Transitive dependencies*
    There are none as the table has no non-key attributes 

- *Determinants*
    - (model_id, effort_level) (FD1)

**Normal Forms**

> `effort_level` is in 1NF because every row has a single model and a single effort_level. Also, effort_level has a primary key. 

> `effort_level` is in 2NF because it is in 1NF and has no non-key attributes that could partially depend on the composite key

> `effort_level` is in 3NF because it is in 2NF with no transitive dependencies 

> `effort_level` is in BCNF because its only determinant is the candidate key

Therefore, decomposition is not needed for `effort_level`


## `payment_method`

payment_method(payment_method_id, human_id, payment_type, last_four_digits, billing_address, expiry_date, is_default)

<u>**Candidate keys:**</u>
- payment_method_id PRIMARY KEY

**Functional Dependencies**

1. *FD1:*
    payment_method_id -> human_id, payment_type, last_four_digits, billing_address, expiry_date, is_default

    Since payment_method_id is the primary key, each payment method then has one value for each attribute

- *Partial dependencies:*
    There are none as the only candidate key is a single attribute and no FD has part of a key on its left side
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute

- *Determinants*
    - payment_method_id (FD1)

**Normal Forms**

> `payment_method` is in 1NF because every attribute has a single value and `payment_method` has a primary key

> `payment_method` is in 2NF because it is in 1NF and every non-key column depends on the whole of each candidate key

> `payment_method` is in 3NF because it is in 2NF with no transitive dependencies 

> `payment_method` is in BCNF because every determinant in the table is a candidate key

Therefore, decomposition is not needed for `payment_method`


## `payment`

payment(payment_id, payment_method_id, amount, iso_payment_currency, payment_date, status, transaction_reference)

<u>**Candidate keys:**</u>
- payment_id PRIMARY KEY
- transaction_reference UNIQUE NOT NULL

**Functional Dependencies**

1. *FD1:*
    payment_id -> payment_method_id, amount, iso_payment_currency, payment_date, status, transaction_reference

    Since payment_id is the primary key, each payment then has one value for each attribute

2. *FD2:*
    transaction_reference -> payment_id, payment_method_id, amount, iso_payment_currency, payment_date, status

    Since transaction_reference is unique and not null, each reference identifies one payment

- *Partial dependencies:*
    There are none as both candidate keys are single attributes and no FD has part of a key on its left side
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute

- *Determinants*
    - payment_id (FD1)
    - transaction_reference (FD2)

**Normal Forms**

> `payment` is in 1NF because every attribute has a single value and `payment` has a primary key

> `payment` is in 2NF because it is in 1NF and every non-key column depends on the whole of each candidate key

> `payment` is in 3NF because it is in 2NF with no transitive dependencies 

> `payment` is in BCNF because every determinant in the table is a candidate key

Therefore, decomposition is not needed for `payment`



## `human`

human(human_id, first_name, last_name, preferred_name, email, phone, password_hash, human_since, terms_accepted_at, last_updated, status)

<u>**Candidate keys:**</u>
- human_id PRIMARY KEY
- email UNIQUE NOT NULL

**Functional Dependencies**

1. *FD1:*
    human_id -> first_name, last_name, preferred_name, email, phone, password_hash, human_since, terms_accepted_at, last_updated, status

    Since human_id is the primary key, each human has one value for each attribute.

2. *FD2:*
    email -> human_id, first_name, last_name, preferred_name, phone, password_hash, human_since, terms_accepted_at, last_updated, status

    Since email is unique and not null, each email identifies one human.

- *Partial dependencies:*
    There are none as both candidate keys are single attributes and no FD has part of a key on its left side.
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute.

- *Determinants*
    - human_id (FD1)
    - email (FD2)

**Normal Forms**

> `human` is in 1NF because every attribute has a single value and `human` has a primary key

> `human` is in 2NF because it is in 1NF and every non-key column depends on the whole of each candidate key

> `human` is in 3NF because it is in 2NF with no transitive dependencies

> `human` is in BCNF because every determinant in the table is a candidate key

Therefore, decomposition is not needed for `human`


## `prompt`

prompt(prompt_id, human_id, category_id, title, created_at, last_updated, status, is_favourite)

<u>**Candidate keys:**</u>
- prompt_id PRIMARY KEY

**Functional Dependencies**

1. *FD1:*
    prompt_id -> human_id, category_id, title, created_at, last_updated, status, is_favourite

    Since prompt_id is the primary key, each prompt has one value for each attribute.

- *Partial dependencies:*
    There are none as the only candidate key is a single attribute and no FD has part of a key on its left side.
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute.

- *Determinants*
    - prompt_id (FD1)

**Normal Forms**

> `prompt` is in 1NF because every attribute has a single value and `prompt` has a primary key

> `prompt` is in 2NF because it is in 1NF and every non-key column depends on the whole of the candidate key

> `prompt` is in 3NF because it is in 2NF with no transitive dependencies

> `prompt` is in BCNF because every determinant in the table is a candidate key

Therefore, decomposition is not needed for `prompt`


## `prompt_version`

prompt_version(prompt_id, version_number, prompt_text, change_note, created_at, token_count)

<u>**Candidate keys:**</u>
- (prompt_id, version_number) PRIMARY KEY

**Functional Dependencies**

1. *FD1:*
    (prompt_id, version_number) -> prompt_text, change_note, created_at, token_count

    Since the primary key contains both prompt_id and version_number, each combination identifies one specific version of a prompt and determines its attributes.

- *Partial dependencies:*
    There are none because prompt_id can have multiple versions and version_number can belong to different prompts. Both attributes are needed to identify a specific version.
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute.

- *Determinants*
    - (prompt_id, version_number) (FD1)

**Normal Forms**

> `prompt_version` is in 1NF because every attribute has a single value and `prompt_version` has a composite primary key

> `prompt_version` is in 2NF because it is in 1NF and every non-key column depends on the whole composite key rather than part of it

> `prompt_version` is in 3NF because it is in 2NF with no transitive dependencies

> `prompt_version` is in BCNF because its only non-trivial determinant is the composite candidate key

Therefore, decomposition is not needed for `prompt_version`


## `conversation`

conversation(conversation_id, human_id, title, created_at, last_updated, status, is_favourite)

<u>**Candidate keys:**</u>
- conversation_id PRIMARY KEY

**Functional Dependencies**

1. *FD1:*
    conversation_id -> human_id, title, created_at, last_updated, status, is_favourite

    Since conversation_id is the primary key, each conversation has one value for each attribute.

- *Partial dependencies:*
    There are none as the only candidate key is a single attribute and no FD has part of a key on its left side.
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute.

- *Determinants*
    - conversation_id (FD1)

**Normal Forms**

> `conversation` is in 1NF because every attribute has a single value and `conversation` has a primary key

> `conversation` is in 2NF because it is in 1NF and every non-key column depends on the whole of the candidate key

> `conversation` is in 3NF because it is in 2NF with no transitive dependencies

> `conversation` is in BCNF because every determinant in the table is a candidate key

Therefore, decomposition is not needed for `conversation`


## `message`

message(message_id, conversation_id, model_id, sender_type, message_text, sequence_number, sent_at, status, effort_used, tokens_sent)

<u>**Candidate keys:**</u>
- message_id PRIMARY KEY

**Functional Dependencies**

1. *FD1:*
    message_id -> conversation_id, model_id, sender_type, message_text, sequence_number, sent_at, status, effort_used, tokens_sent

    Since message_id is the primary key, each message has one value for each attribute.

- *Partial dependencies:*
    There are none as the only candidate key is a single attribute and no FD has part of a key on its left side.
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute.

- *Determinants*
    - message_id (FD1)

**Normal Forms**

> `message` is in 1NF because every attribute has a single value and `message` has a primary key

> `message` is in 2NF because it is in 1NF and every non-key column depends on the whole of the candidate key

> `message` is in 3NF because it is in 2NF with no transitive dependencies

> `message` is in BCNF because every determinant in the table is a candidate key

Therefore, decomposition is not needed for `message`


## `response`

response(response_id, message_id, tokens_received, response_time_ms, cost, received_at, status)

<u>**Candidate keys:**</u>
- response_id PRIMARY KEY
- message_id UNIQUE NOT NULL

**Functional Dependencies**

1. *FD1:*
    response_id -> message_id, tokens_received, response_time_ms, cost, received_at, status

    Since response_id is the primary key, each response has one value for each attribute.

2. *FD2:*
    message_id -> response_id, tokens_received, response_time_ms, cost, received_at, status

    Since message_id is unique and not null, each message_id identifies one response.

- *Partial dependencies:*
    There are none as both candidate keys are single attributes and no FD has part of a key on its left side.
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute.

- *Determinants*
    - response_id (FD1)
    - message_id (FD2)

**Normal Forms**

> `response` is in 1NF because every attribute has a single value and `response` has a primary key

> `response` is in 2NF because it is in 1NF and every non-key column depends on the whole of each candidate key

> `response` is in 3NF because it is in 2NF with no transitive dependencies

> `response` is in BCNF because every determinant in the table is a candidate key

Therefore, decomposition is not needed for `response`



---

A small program to create, load, query and exit the database can be found below. This program assumes it is run from the root of our repo.

```python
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
```

---

## Program run: 

/Users/christiangiraldo/.local/bin/python3.15 /Users/christiangiraldo/Documents/education/wlu/2026-fall/cp363/ai-prompt-model-db/assignment-4/ai_prompt_model.py
christiangiraldo@Mac:~/Documents/education/wlu/2026-fall/cp363/ai-prompt-model-db % /
Users/christiangiraldo/.local/bin/python3.15 /Users/christiangiraldo/Documents/educat
ion/wlu/2026-fall/cp363/ai-prompt-model-db/assignment-4/ai_prompt_model.py
Welcome to the AI Prompt Model Database CLI! This program will help you create, load, and query the database 'ai_prompt_model_db
'


    Menu:
    1. Create database
    2. Load database
    3. Query database
    4. Exit
    
Please select your option: 1
ai_prompt_model_db has been created!


    Menu:
    1. Create database
    2. Load database
    3. Query database
    4. Exit
    
Please select your option: 2
Data has been inserted into ai_prompt_model_db


    Menu:
    1. Create database
    2. Load database
    3. Query database
    4. Exit
    
Please select your option: 3
--------------
USE ai_prompt_model_db
--------------

--------------
-- 1. Active models from active providers showing cheapest output per million tokens
--------------

--------------
SELECT
    p.name AS provider,
    m.name AS model,
    m.input_price_per_million_tokens AS input_price_pmt,
    m.output_price_per_million_tokens AS output_price_pmt

FROM model AS m

INNER JOIN provider AS p
    ON m.provider_id = p.provider_id

WHERE m.status = 'ACTIVE' AND
    p.status = 'ACTIVE'
ORDER BY m.output_price_per_million_tokens
--------------

+-----------+--------------------+-----------------+------------------+
| provider  | model              | input_price_pmt | output_price_pmt |
+-----------+--------------------+-----------------+------------------+
| Anthropic | Haiku-5.5          |          0.1000 |           0.5000 |
| Microsoft | Mai-Code-1.1-Flash |          0.2000 |           1.2000 |
| Google    | Gemini-3.8-Flash   |          0.7500 |           3.7500 |
| Meta      | Muse-Spark         |          1.2500 |           4.2500 |
| OpenAI    | GPT-4.1            |          2.0000 |           8.0000 |
| OpenAI    | GPT-6.1-Sol        |          2.0000 |          10.0000 |
| Anthropic | Sonnet-5.5         |          2.0000 |          10.0000 |
| Google    | Gemini-4-Argon     |          2.0000 |          10.0000 |
| Anthropic | Opus-5.5           |          4.0000 |          20.0000 |
| Meta      | Muse-Wonder        |          4.0000 |          20.0000 |
| OpenAI    | GPT-6-Astra        |         10.0000 |          50.0000 |
+-----------+--------------------+-----------------+------------------+
--------------
-- 2. Models available per provider
--------------

--------------
SELECT
    p.name AS provider,
    COUNT(m.model_id) AS models,
    AVG(m.input_price_per_million_tokens) AS average_input_price_pmt,
    AVG(m.output_price_per_million_tokens) AS average_output_price_pmt
FROM provider AS p

INNER JOIN model AS m
    ON p.provider_id = m.provider_id
GROUP BY p.name
--------------

+-----------+--------+-------------------------+--------------------------+
| provider  | models | average_input_price_pmt | average_output_price_pmt |
+-----------+--------+-------------------------+--------------------------+
| Anthropic |      4 |              2.27500000 |              11.37500000 |
| Google    |      3 |              1.01666667 |               5.41666667 |
| Meta      |      3 |              2.09666667 |               8.43000000 |
| Microsoft |      2 |              0.16250000 |               0.85000000 |
| OpenAI    |      3 |              4.66666667 |              22.66666667 |
| xAI       |      1 |              2.00000000 |               6.00000000 |
+-----------+--------+-------------------------+--------------------------+
--------------
-- 3. Prompts per category
--------------

--------------
SELECT
    c.category_name AS category,
    c.status AS status,
    COUNT(p.prompt_id) AS prompts

FROM prompt_category AS c

LEFT JOIN prompt AS p
    ON c.category_id = p.category_id

GROUP BY
    c.category_name,
    c.status
--------------

+------------------------------+----------+---------+
| category                     | status   | prompts |
+------------------------------+----------+---------+
| Databases and SQL            | ACTIVE   |       2 |
| Coding and debugging         | ACTIVE   |       2 |
| Study help                   | ACTIVE   |       1 |
| Personal finances            | ACTIVE   |       1 |
| Marketing and business ideas | ACTIVE   |       1 |
| School planning              | ACTIVE   |       0 |
| Writing help                 | ACTIVE   |       0 |
| Moving help                  | INACTIVE |       0 |
+------------------------------+----------+---------+
--------------
-- 4. Total payments by currency and status
--------------

--------------
SELECT
    iso_payment_currency AS `currency`,
    status AS `status`,
    COUNT(payment_id) AS `payments`,
    SUM(amount) AS `total_amount`

FROM payment AS p

GROUP BY
    iso_payment_currency,
    status
--------------

+----------+---------+----------+--------------+
| currency | status  | payments | total_amount |
+----------+---------+----------+--------------+
| CAD      | PAID    |       10 |       260.00 |
| CAD      | FAILED  |        2 |        35.00 |
| USD      | PAID    |        2 |        40.00 |
| USD      | PENDING |        1 |        20.00 |
| USD      | FAILED  |        1 |        20.00 |
+----------+---------+----------+--------------+
--------------
-- 5. Cards whose latest payment failed
--------------

--------------
SELECT
    h.first_name AS first_name,
    h.last_name AS last_name,
    pm.payment_type AS card_type,
    pm.last_four_digits AS last_four_digits,
    pm.expiry_date AS expiry_date,
    p.payment_date AS failed_on,
    p.amount AS total_amount,
    p.iso_payment_currency AS currency

FROM payment AS p

INNER JOIN payment_method AS pm
    ON p.payment_method_id = pm.payment_method_id
INNER JOIN human AS h
    ON pm.human_id = h.human_id

WHERE p.status = 'FAILED' AND
    p.payment_date = (SELECT MAX(p2.payment_date)
                      FROM payment p2
                      WHERE p2.payment_method_id = p.payment_method_id)

ORDER BY
    total_amount DESC
--------------

+------------+-----------+-----------+------------------+-------------+---------------------+--------------+----------+
| first_name | last_name | card_type | last_four_digits | expiry_date | failed_on       | total_amount | currency |
+------------+-----------+-----------+------------------+-------------+---------------------+--------------+----------+
| Ben        | Brown     | AMEX      | 7890             | 2026-09-30  | 2026-10-18 07:00:00 |        25.00 | CAD      |
| Sehaj      | Grewal    | AMEX      | 5005             | 2026-09-30  | 2026-10-05 02:00:00 |        10.00 | CAD      |
+------------+-----------+-----------+------------------+-------------+---------------------+--------------+----------+
All queries ran!


    Menu:
    1. Create database
    2. Load database
    3. Query database
    4. Exit
    
Please select your option: 4
Adios!
christiangiraldo@Mac:~/Documents/education/wlu/2026-fall/cp363/ai-prompt-model-db % 


