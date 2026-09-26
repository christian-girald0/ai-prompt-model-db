# Brainstorm: Christian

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

## 2. payment_method
- payment_method_id `INT`, `PRIMARY KEY`
- human_id `INT`, `FOREIGN KEY`, `NOT NULL`
- payment_type `VARCHAR(10)`, `NOT NULL`, #payment_type can only be VISA, AMEX or MC
- last_four_digits `VARCHAR(4)`, `NOT NULL`
- billing_address `VARCHAR(255)`, `NOT NULL`
- expiry_date `DATE`, `NOT NULL`
- is_default `BOOLEAN`, `NOT NULL`, `DEFAULT FALSE`

## 3. payment
- payment_id `INT`, `PRIMARY KEY`
- payment_method_id `INT`, `FOREIGN KEY`, `NOT NULL`
- amount `DECIMAL(10,2)`, `NOT NULL`, #amount has to be >0
- iso_payment_currency `VARCHAR(3)`, `NOT NULL`
- payment_date `TIMESTAMP`, `NOT NULL`
- status `VARCHAR(10)`, `NOT NULL`, #status can only be PENDING, PAID, FAILED
- transaction_reference `VARCHAR(50)`, `NOT NULL`, `UNIQUE`

## 4. provider
- provider_id `INT`, `PRIMARY KEY`
- name `VARCHAR(100)`, `NOT NULL`, `UNIQUE`
- email `VARCHAR(100)`, `NOT NULL`
- phone `VARCHAR(25)`
- address `VARCHAR(255)`
- website `VARCHAR(255)`, `NOT NULL`
- terms_url `VARCHAR(255)`, `NOT NULL`
- provider_since `DATE`, `NOT NULL`
- status `VARCHAR(10)`, `NOT NULL`, `DEFAULT 'ACTIVE'`, #status can only be ACTIVE or INACTIVE

## 5. model
- model_id `INT`, `PRIMARY KEY`
- provider_id `INT` `FOREIGN KEY` `NOT NULL`
- name `VARCHAR(100)` 
- version `VARCHAR(10)`
- context_window `INT` `NOT NULL`
- effort_level `VARCHAR(10)` #multivalued?  
- released_on `DATE`, `NOT NULL`
- input_price_per_million_tokens `DECIMAL(10,4)` `NOT NULL` 
- output_price_per_million_tokens `DECIMAL(10,4)` `NOT NULL` 
- benchmark_score `DECIMAL()`
- status `VARCHAR(10)` `NOT NULL` `DEFAULT ACTIVE`

## 6. prompt_category
- prompt_category_id `INT` `PRIMARY KEY`
- name `VARCHAR(100)` `NOT NULL` `UNIQUE`
- description `VARCHAR(255)`
- complexity `VARCHAR(10)` `NOT NULL`
- is_active `BOOLEAN` `NOT NULL` `DEFAULT TRUE`
- since `DATE`, `NOT NULL`

## 7. saved_prompt
- saved_prompt_id `INT` `PRIMARY KEY`
- human_id `INT`, `FOREIGN KEY` `NOT NULL`
- prompt_category_id `INT` `FOREIGN KEY`
- title `VARCHAR(100)` `NOT NULL`
- prompt_string `TEXT` `NOT NULL`
- is_favourite `BOOLEAN` `DEFAULT TRUE`
- since `TIMESTAMP` `NOT NULL`
- last_updated `TIMESTAMP` `NOT NULL`

## 8. chat
- chat_id `INT` `PRIMARY KEY`
- human_id `INT`, `FOREIGN KEY` `NOT NULL`
- title `VARCHAR(100)`
- started_at `TIMESTAMP` `NOT NULL`
- last_updated `TIMESTAMP` `NOT NULL`
- is_favourite `BOOLEAN` `NOT NULL` `DEFAULT FALSE`
- is_archived `BOOLEAN` `NOT NULL` `DEFAULT FALSE`

## 9. message
- message_id `INT` `PRIMARY KEY`
- chat_id `INT`, `FOREIGN KEY` `NOT NULL`
- model_id `INT`, `FOREIGN KEY` `NOT NULL`
- prompt_category_id `INT` `FOREIGN KEY` `NOT NULL`
- saved_prompt_id `INT` `FOREIGN KEY`
- message `TEXT` `NOT NULL`
- effort_used `VARCHAR(10)` `NOT NULL`
- tokens_sent `INT` `NOT NULL`
- sent_at `TIMESTAMP` `NOT NULL`

## 10. response
- response_id `INT``PRIMARY KEY`
- message_id `INT` `FOREIGN KEY` `NOT NULL`
- response `TEXT` `NOT NULL`
- tokens_received `INT` `NOT NULL`
- response_time_ms `INT` `NOT NULL`
- cost `DECIMAL(10,6)` `NOT NULL`
- quality_score `DECIMAL(5,2)`
- received_at `TIMESTAMP` `NOT NULL`
