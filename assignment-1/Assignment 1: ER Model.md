# *Assignment 1: Database Application & ER/EER Modelling*

## **Group 31: AI Prompt & Model Management System**

Christian Giraldo - 169110771
Sehaj Grewal - 


CP363: Database I 
Professor: Haytham Qushtom


Wilfrid Laurier Universite
September 27, 2026

---


This database supports a program that manages and facilitates the usage of AI models from different providers for a human.


To accomplish this, we have define the following entities and attributes for our `ai-prompt-and-model-management-system-database`


## 1. human
- human_id `INT`, `PRIMARY KEY`
- first_name `VARCHAR(50)`, `NOT NULL`
- last_name `VARCHAR(50)`, `NOT NULL`
- preferred_name `VARCHAR(50)`
- email `VARCHAR(100)`, `NOT NULL`, `UNIQUE`
- phone `VARCHAR(25)`
- password_hash `VARCHAR(255)`, `NOT NULL`
- human_since `TIMESTAMP`, `NOT NULL`
- terms_accepted_at `TIMESTAMP`, `NOT NULL`
- last_updated `TIMESTAMP`, `NOT NULL`
- status `VARCHAR(10)`, `NOT NULL`, `DEFAULT 'ACTIVE'`
> status can only be ACTIVE or INACTIVE


## 2. payment_method
- payment_method_id `INT`, `PRIMARY KEY`
- human_id `INT`, `FOREIGN KEY`, `NOT NULL`
- payment_type `VARCHAR(10)`, `NOT NULL`
- last_four_digits `VARCHAR(4)`, `NOT NULL`
- billing_address `VARCHAR(255)`, `NOT NULL`
- expiry_date `DATE`, `NOT NULL`
- is_default `BOOLEAN`, `NOT NULL`, `DEFAULT FALSE`
> `payment_type` can only be VISA, AMEX or MC


## 3. payment
- payment_id `INT`, `PRIMARY KEY`
- payment_method_id `INT`, `FOREIGN KEY`, `NOT NULL`
- amount `DECIMAL(10,2)`, `NOT NULL`
- iso_payment_currency `VARCHAR(3)`, `NOT NULL`
- payment_date `TIMESTAMP`, `NOT NULL`
- status `VARCHAR(10)`, `NOT NULL`
- transaction_reference `VARCHAR(50)`, `NOT NULL`, `UNIQUE`
> `amount` has to be >0
> `status` can only be PENDING, PAID, FAILED


## 4. provider
- provider_id `INT`, `PRIMARY KEY`
- name `VARCHAR(100)`, `NOT NULL`, `UNIQUE`
- email `VARCHAR(100)`, `NOT NULL`
- phone `VARCHAR(25)`
- address `VARCHAR(255)`
- website `VARCHAR(255)`, `NOT NULL`
- terms_url `VARCHAR(255)`, `NOT NULL`
- provider_since `DATE`, `NOT NULL`
- status `VARCHAR(10)`, `NOT NULL`, `DEFAULT 'ACTIVE'`
> `status` can only be ACTIVE or INACTIVE


## 5. model
- model_id `INT`, `PRIMARY KEY`
- provider_id `INT`, `FOREIGN KEY`, `NOT NULL`
- name `VARCHAR(100)`, `NOT NULL` 
- version `VARCHAR(10)`, `NOT NULL` 
- context_window `INT`, `NOT NULL`
- effort_level `VARCHAR(10)`
- released_on `DATE`, `NOT NULL`
- input_price_per_million_tokens `DECIMAL(10,4)`, `NOT NULL` 
- output_price_per_million_tokens `DECIMAL(10,4)`, `NOT NULL`
- status `VARCHAR(10)`, `NOT NULL`, `DEFAULT 'ACTIVE'`
> `context_window` has to be >0
> `effort_level` is multivalued: High, Medium, Low
> `input_price_per_million_tokens` has to be >0
> `output_price_per_million_tokens` has to be >0
> `status` can only be ACTIVE or INACTIVE


## 6. prompt_category
- category_id `INT`, `PRIMARY KEY` 
- category_name `VARCHAR(50)`, `NOT NULL`, `UNIQUE`
- description `VARCHAR(255)`
- created_at `TIMESTAMP`, `NOT NULL`
- last_updated `TIMESTAMP`, `NOT NULL`
- status `VARCHAR(10)`, `NOT NULL`, `DEFAULT 'ACTIVE'`
> `status` can only be ACTIVE or INACTIVE


## 7. prompt
- prompt_id `INT`, `PRIMARY KEY`
- human_id `INT`, `FOREIGN KEY`, `NOT NULL`
- category_id `INT`, `FOREIGN KEY`
- title `VARCHAR(100)`, `NOT NULL`
- created_at `TIMESTAMP`, `NOT NULL` 
- last_updated `TIMESTAMP`, `NOT NULL`
- status `VARCHAR(10)`, `NOT NULL`, `DEFAULT 'ACTIVE'`, #status can only be ACTIVE, ARCHIVED or DELETED
- is_favourite `BOOLEAN`, `NOT NULL`, `DEFAULT TRUE`


## 8. prompt_version
- prompt_id `INT`, `FOREIGN KEY`, `NOT NULL`
- version_number `INT`, `NOT NULL`, #version_number has to be >0
- prompt_text `TEXT`, `NOT NULL`
- token_count `INT`, `NOT NULL`
- change_note `VARCHAR(255)`
- created_at `TIMESTAMP`, `NOT NULL`
- `PRIMARY KEY (prompt_id, version_number)`


## 9. conversation
- conversation_id `INT`, `PRIMARY KEY` 
- human_id `INT`, `FOREIGN KEY`, `NOT NULL`
- title `VARCHAR(100)`, `NOT NULL`
- created_at `TIMESTAMP`, `NOT NULL`
- last_updated `TIMESTAMP`, `NOT NULL`
- status `VARCHAR(10)`, `NOT NULL`, `DEFAULT 'ACTIVE'`, #status can only be ACTIVE, ARCHIVED or DELETED
- is_favourite `BOOLEAN`, `NOT NULL`, `DEFAULT FALSE`


## 10. message
- message_id `INT`, `PRIMARY KEY`
- conversation_id `INT`, `FOREIGN KEY`, `NOT NULL`
- model_id `INT`, `FOREIGN KEY`
- sender_type `VARCHAR(10)`, `NOT NULL`, #sender_type can only be HUMAN or AI
- message_text `TEXT`, `NOT NULL`
- sequence_number `INT`, `NOT NULL`, #sequence_number has to be >0
- sent_at `TIMESTAMP`, `NOT NULL`
- status `VARCHAR(10)`, `NOT NULL`, `DEFAULT 'ACTIVE'`, #status can only be ACTIVE or DELETED
- effort_used `VARCHAR(10)`, `NOT NULL`
- tokens_sent `INT`, `NOT NULL` 


## 11. response
- response_id `INT`, `PRIMARY KEY`
- message_id `INT`, `FOREIGN KEY`, `NOT NULL`, `UNIQUE`
- tokens_received `INT`, `NOT NULL`
- response_time_ms `INT`, `NOT NULL`
- cost `DECIMAL(10,6)`, `NOT NULL`
- received_at `TIMESTAMP`, `NOT NULL`
- status `VARCHAR(10)`, `NOT NULL`, #status can only be SUCCESS or FAILED

