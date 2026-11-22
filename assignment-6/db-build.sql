/*
db-build.sql
Builds our ai_prompt_model_db
*/

-- Creating the database
DROP DATABASE IF EXISTS ai_prompt_model_db;
CREATE DATABASE ai_prompt_model_db;
USE ai_prompt_model_db;

-- TABLES
-- 1. HUMAN
CREATE TABLE human (
    human_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    preferred_name VARCHAR(50),
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(25),
    password_hash VARCHAR(255) NOT NULL,
    human_since TIMESTAMP NOT NULL,
    terms_accepted_at TIMESTAMP NOT NULL,
    last_updated TIMESTAMP NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'ACTIVE',

    CONSTRAINT ck_human_status
        CHECK(status='ACTIVE' OR status='INACTIVE')
);


-- 2. PROVIDER
CREATE TABLE provider (
    provider_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(25),
    address VARCHAR(255),
    website VARCHAR(255) NOT NULL,
    terms_url VARCHAR(255) NOT NULL,
    provider_since DATE NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'ACTIVE',

    CONSTRAINT ck_provider_status
        CHECK(status='ACTIVE' OR status='INACTIVE')
);


-- 3. MODEL
CREATE TABLE model (
    model_id INT PRIMARY KEY AUTO_INCREMENT,
    provider_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    version VARCHAR(10) NOT NULL,
    context_window INT NOT NULL,
    released_on DATE NOT NULL,
    input_price_per_million_tokens DECIMAL(10,4) NOT NULL,
    output_price_per_million_tokens DECIMAL(10,4) NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'ACTIVE',

    CONSTRAINT fk_model_provider
        FOREIGN KEY (provider_id) REFERENCES provider (provider_id)
        ON DELETE RESTRICT,

    CONSTRAINT ck_model_context_window
        CHECK(context_window > 0),

    CONSTRAINT ck_model_input_price_per_million_tokens
        CHECK(input_price_per_million_tokens > 0),

    CONSTRAINT ck_model_output_price_per_million_tokens
        CHECK(output_price_per_million_tokens > 0),

    CONSTRAINT ck_model_status
        CHECK(status='ACTIVE' OR status='INACTIVE')
);


-- 4. EFFORT LEVEL
CREATE TABLE effort_level (
    model_id INT NOT NULL,
    effort_level VARCHAR(10) NOT NULL,

    CONSTRAINT fk_effort_level_model
        FOREIGN KEY (model_id) REFERENCES model (model_id)
        ON DELETE CASCADE,

    CONSTRAINT pk_effort_level
        PRIMARY KEY (model_id, effort_level),

    CONSTRAINT ck_effort_level
        CHECK(effort_level='HIGH' OR effort_level='MEDIUM' OR effort_level='LOW')
);


-- 5. PROMPT CATEGORY
CREATE TABLE prompt_category (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255),
    created_at TIMESTAMP NOT NULL,
    last_updated TIMESTAMP NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'ACTIVE',

    CONSTRAINT ck_prompt_category_status
        CHECK(status='ACTIVE' OR status='INACTIVE')
);


-- 6. PROMPT
CREATE TABLE prompt (
    prompt_id INT PRIMARY KEY AUTO_INCREMENT,
    human_id INT NOT NULL,
    category_id INT,
    title VARCHAR(100) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    last_updated TIMESTAMP NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'ACTIVE',
    is_favourite BOOLEAN NOT NULL DEFAULT TRUE,

    CONSTRAINT fk_prompt_human
        FOREIGN KEY (human_id) REFERENCES human (human_id),

    CONSTRAINT fk_prompt_category
        FOREIGN KEY (category_id) REFERENCES prompt_category(category_id),

    CONSTRAINT ck_prompt_status
        CHECK(status='ACTIVE' OR status='ARCHIVED' OR status='DELETED')
);


-- 7. PROMPT VERSION
CREATE TABLE prompt_version (
    prompt_id INT NOT NULL,
    version_number INT NOT NULL,
    prompt_text TEXT NOT NULL,
    change_note VARCHAR(255),
    created_at TIMESTAMP NOT NULL,
    token_count INT NOT NULL,

    CONSTRAINT pk_prompt_version
        PRIMARY KEY (prompt_id, version_number),

    CONSTRAINT fk_prompt_version_prompt
        FOREIGN KEY (prompt_id) REFERENCES prompt(prompt_id),

    CONSTRAINT ck_prompt_version_number
        CHECK(version_number > 0),

    CONSTRAINT ck_prompt_version_token_count
        CHECK(token_count >= 0)
);


-- 8. CONVERSATION
CREATE TABLE conversation (
    conversation_id INT PRIMARY KEY AUTO_INCREMENT,
    human_id INT NOT NULL,
    title VARCHAR(100) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    last_updated TIMESTAMP NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'ACTIVE',
    is_favourite BOOLEAN NOT NULL DEFAULT FALSE,

    CONSTRAINT fk_conversation_human
        FOREIGN KEY (human_id) REFERENCES human (human_id),

    CONSTRAINT ck_conversation_status
        CHECK(status='ACTIVE' OR status='ARCHIVED' OR status='DELETED')
);


-- 9. MESSAGE
CREATE TABLE message (
    message_id INT PRIMARY KEY AUTO_INCREMENT,
    conversation_id INT NOT NULL,
    model_id INT,
    sender_type VARCHAR(10) NOT NULL,
    message_text TEXT NOT NULL,
    sequence_number INT NOT NULL,
    sent_at TIMESTAMP NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'ACTIVE',
    effort_used VARCHAR(10) NOT NULL,
    tokens_sent INT NOT NULL,

    CONSTRAINT fk_message_conversation
        FOREIGN KEY (conversation_id) REFERENCES conversation(conversation_id),

    CONSTRAINT fk_message_model
        FOREIGN KEY (model_id) REFERENCES model(model_id),

    CONSTRAINT ck_message_sender_type
        CHECK(sender_type='HUMAN' OR sender_type='AI'),

    CONSTRAINT ck_message_sequence_number
        CHECK(sequence_number > 0),

    CONSTRAINT ck_message_status
        CHECK(status='ACTIVE' OR status='DELETED'),
    
    CONSTRAINT ck_message_effort_used
        CHECK(effort_used='HIGH' OR effort_used='MEDIUM' OR effort_used='LOW'),

    CONSTRAINT ck_message_tokens_sent
        CHECK(tokens_sent >= 0)
);


-- 10. RESPONSE
CREATE TABLE response (
    response_id INT PRIMARY KEY AUTO_INCREMENT,
    message_id INT NOT NULL UNIQUE,
    tokens_received INT NOT NULL,
    response_time_ms INT NOT NULL,
    cost DECIMAL(10,6) NOT NULL,
    received_at TIMESTAMP NOT NULL,
    status VARCHAR(10) NOT NULL,

    CONSTRAINT fk_response_message
        FOREIGN KEY (message_id) REFERENCES message(message_id),

    CONSTRAINT ck_response_tokens_received
        CHECK(tokens_received >= 0),

    CONSTRAINT ck_response_response_time_ms
        CHECK(response_time_ms >= 0),

    CONSTRAINT ck_response_cost
        CHECK(cost >= 0),

    CONSTRAINT ck_response_status
        CHECK(status='SUCCESS' OR status='FAILED')
);


-- 11. PAYMENT METHOD
CREATE TABLE payment_method (
    payment_method_id INT PRIMARY KEY AUTO_INCREMENT,
    human_id INT NOT NULL,
    payment_type VARCHAR(10) NOT NULL,
    last_four_digits VARCHAR(4) NOT NULL,
    billing_address VARCHAR(255) NOT NULL,
    expiry_date DATE NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,

    CONSTRAINT fk_payment_method_human
        FOREIGN KEY (human_id) REFERENCES human (human_id)
        ON DELETE RESTRICT,

    CONSTRAINT ck_payment_method_payment_type
        CHECK(payment_type='VISA' OR payment_type='AMEX' OR payment_type='MC')
);


-- 12. PAYMENT
CREATE TABLE payment (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    payment_method_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    iso_payment_currency VARCHAR(3) NOT NULL,
    payment_date TIMESTAMP NOT NULL,
    status VARCHAR(10) NOT NULL,
    transaction_reference VARCHAR(50) NOT NULL UNIQUE,

    CONSTRAINT fk_payment_payment_method
        FOREIGN KEY (payment_method_id) REFERENCES payment_method (payment_method_id)
        ON DELETE RESTRICT,

    CONSTRAINT ck_payment_amount
        CHECK(amount > 0),

    CONSTRAINT ck_payment_status
        CHECK(status='PENDING' OR status='PAID' OR status='FAILED')
);


-- SAMPLE DATA 
USE ai_prompt_model_db;

-- 1. PROVIDER
INSERT INTO provider (
    name,
    email,
    phone,
    address,
    website,
    terms_url,
    provider_since,
    status
) 
VALUES (
    'OpenAI',
    'info@openai.com',
    '1-800-242-8478',
    '1455 3rd Street, San Francisco, CA, 94158, USA',
    'www.openai.com',
    'openai.com/policies/terms-of-use',
    '2026-09-10',
    'ACTIVE'
);


INSERT INTO provider (
    name,
    email,
    address,
    website,
    terms_url,
    provider_since,
    status
) 
VALUES (
    'Anthropic',
    'info@anthropic.com',
    '548 Market Street, San Francisco, CA, 94104, USA',
    'www.anthropic.com',
    'anthropic.com/legal/consumer-terms',
    '2026-09-10',
    'ACTIVE'
);


INSERT INTO provider (
    name,
    email,
    phone,
    address,
    website,
    terms_url,
    provider_since,
    status
) 
VALUES (
    'Google',
    'info@google.com',
    '650-253-0000',
    '1600 Amphitheatre Parkway, Mountain View, CA, 94043, USA',
    'www.ai.google.com',
    'policies.google.com/terms',
    '2026-09-10',
    'ACTIVE'
);


INSERT INTO provider (
    name,
    email,
    address,
    website,
    terms_url,
    provider_since,
    status
) 
VALUES (
    'Meta',
    'info@meta.com',
    '1 Meta Way, Menlo Park, CA, 94025, USA',
    'www.ai.meta.com',
    'meta.com/legal/terms',
    '2026-09-10',
    'ACTIVE'
);


INSERT INTO provider (
    name,
    email,
    phone,
    address,
    website,
    terms_url,
    provider_since,
    status
) 
VALUES (
    'Microsoft',
    'info@microsoft.com',
    '1-877-568-2495',
    'One Microsoft Way, Redmond, WA, 98052, USA',
    'www.microsoft.com/ai',
    'microsoft.com/en-us/servicesagreement',
    '2026-09-10',
    'ACTIVE'
);


INSERT INTO provider (
    name,
    email,
    website,
    terms_url,
    provider_since,
    status
) 
VALUES (
    'xAI',
    'info@xai.com',
    'www.x.ai',
    'x.ai/legal/terms-of-service',
    '2026-09-10',
    'INACTIVE'
);


-- 2. MODEL
INSERT INTO model (
    provider_id,
    name,
    version,
    context_window,
    released_on,
    input_price_per_million_tokens,
    output_price_per_million_tokens,
    status    
)
VALUES(
    1,
    'GPT-6-Astra',
    '6',
    1050000,
    '2026-09-03',
    10.0000,
    50.0000,
    'ACTIVE'
);


INSERT INTO model (
    provider_id,
    name,
    version,
    context_window,
    released_on,
    input_price_per_million_tokens,
    output_price_per_million_tokens,
    status    
)
VALUES(
    1,
    'GPT-6.1-Sol',
    '6.1',
    1050000,
    '2026-09-29',
    2.0000,
    10.0000,
    'ACTIVE'
);


INSERT INTO model (
    provider_id,
    name,
    version,
    context_window,
    released_on,
    input_price_per_million_tokens,
    output_price_per_million_tokens,
    status    
)
VALUES(
    1,
    'GPT-4.1',
    '4.1',
    1047576,
    '2025-04-14',
    2.0000,
    8.0000,
    'ACTIVE'
);


INSERT INTO model (
    provider_id,
    name,
    version,
    context_window,
    released_on,
    input_price_per_million_tokens,
    output_price_per_million_tokens,
    status    
)
VALUES(
    2,
    'Opus-5.5',
    '5.5',
    1000000,
    '2026-09-22',
    4.0000,
    20.0000,
    'ACTIVE'
);


INSERT INTO model (
    provider_id,
    name,
    version,
    context_window,
    released_on,
    input_price_per_million_tokens,
    output_price_per_million_tokens,
    status    
)
VALUES(
    2,
    'Sonnet-5.5',
    '5.5',
    1000000,
    '2026-09-28',
    2.0000,
    10.0000,
    'ACTIVE'
);


INSERT INTO model (
    provider_id,
    name,
    version,
    context_window,
    released_on,
    input_price_per_million_tokens,
    output_price_per_million_tokens,
    status    
)
VALUES(
    2,
    'Sonnet-4',
    '4',
    200000,
    '2025-05-22',
    3.0000,
    15.0000,
    'INACTIVE'
);


INSERT INTO model (
    provider_id,
    name,
    version,
    context_window,
    released_on,
    input_price_per_million_tokens,
    output_price_per_million_tokens,
    status    
)
VALUES(
    2,
    'Haiku-5.5',
    '5.5',
    1000000,
    '2026-10-07',
    0.1000,
    0.5000,
    'ACTIVE'
);


INSERT INTO model (
    provider_id,
    name,
    version,
    context_window,
    released_on,
    input_price_per_million_tokens,
    output_price_per_million_tokens,
    status    
)
VALUES(
    3,
    'Gemini-4-Argon',
    '4',
    1048576,
    '2026-10-13',
    2.0000,
    10.0000,
    'ACTIVE'
);


INSERT INTO model (
    provider_id,
    name,
    version,
    context_window,
    released_on,
    input_price_per_million_tokens,
    output_price_per_million_tokens,
    status    
)
VALUES(
    3,
    'Gemini-3.8-Flash',
    '3.8',
    1048576,
    '2026-09-02',
    0.7500,
    3.7500,
    'ACTIVE'
);


INSERT INTO model (
    provider_id,
    name,
    version,
    context_window,
    released_on,
    input_price_per_million_tokens,
    output_price_per_million_tokens,
    status    
)
VALUES(
    3,
    'Gemini-2.5-Flash',
    '2.5',
    1048576,
    '2025-06-17',
    0.3000,
    2.5000,
    'INACTIVE'
);


INSERT INTO model (
    provider_id,
    name,
    version,
    context_window,
    released_on,
    input_price_per_million_tokens,
    output_price_per_million_tokens,
    status    
)
VALUES(
    4,
    'Muse-Wonder',
    '1.0',
    1048576,
    '2026-10-12',
    4.0000,
    20.0000,
    'ACTIVE'
);


INSERT INTO model (
    provider_id,
    name,
    version,
    context_window,
    released_on,
    input_price_per_million_tokens,
    output_price_per_million_tokens,
    status    
)
VALUES(
    4,
    'Muse-Spark',
    '1.3',
    1048576,
    '2026-09-02',
    1.2500,
    4.2500,
    'ACTIVE'
);


INSERT INTO model (
    provider_id,
    name,
    version,
    context_window,
    released_on,
    input_price_per_million_tokens,
    output_price_per_million_tokens,
    status    
)
VALUES(
    4,
    'Llama-3.3-70B',
    '3.3',
    131072,
    '2024-12-06',
    1.0400,
    1.0400,
    'INACTIVE'
);


INSERT INTO model (
    provider_id,
    name,
    version,
    context_window,
    released_on,
    input_price_per_million_tokens,
    output_price_per_million_tokens,
    status    
)
VALUES(
    5,
    'Mai-Code-1.1-Flash',
    '1.1',
    256000,
    '2026-08-11',
    0.2000,
    1.2000,
    'ACTIVE'
);


INSERT INTO model (
    provider_id,
    name,
    version,
    context_window,
    released_on,
    input_price_per_million_tokens,
    output_price_per_million_tokens,
    status    
)
VALUES(
    5,
    'Phi-4',
    '4',
    16384,
    '2024-12-12',
    0.1250,
    0.5000,
    'INACTIVE'
);


INSERT INTO model (
    provider_id,
    name,
    version,
    context_window,
    released_on,
    input_price_per_million_tokens,
    output_price_per_million_tokens,
    status    
)
VALUES(
    6,
    'Grok-4.7',
    '4.7',
    500000,
    '2026-09-21',
    2.0000,
    6.0000,
    'ACTIVE'
);


-- 3. EFFORT LEVEL

INSERT INTO effort_level (
    model_id,
    effort_level
)
VALUES 
    (1, 'LOW'), 
    (1, 'MEDIUM'),
    (1, 'HIGH'),
    (2, 'LOW'), 
    (2, 'MEDIUM'),
    (2, 'HIGH'),
    (3, 'LOW'), 
    (3, 'MEDIUM'),
    (3, 'HIGH'),
    (4, 'LOW'), 
    (4, 'MEDIUM'),
    (4, 'HIGH'),
    (5, 'LOW'), 
    (5, 'MEDIUM'),
    (5, 'HIGH'),
    (6, 'LOW'), 
    (6, 'MEDIUM'),
    (7, 'LOW'), 
    (7, 'MEDIUM'),
    (7, 'HIGH'),
    (8, 'LOW'), 
    (8, 'MEDIUM'),
    (8, 'HIGH'),
    (9, 'LOW'), 
    (9, 'MEDIUM'),
    (10, 'LOW'), 
    (11, 'LOW'), 
    (11, 'MEDIUM'),
    (11, 'HIGH'),
    (12, 'LOW'), 
    (12, 'MEDIUM'),
    (12, 'HIGH'),
    (13, 'LOW'), 
    (13, 'MEDIUM'),
    (14, 'LOW'), 
    (14, 'MEDIUM'),
    (16, 'LOW'), 
    (16, 'MEDIUM'),
    (16, 'HIGH');


-- 4. PROMPT CATEGORY

INSERT INTO prompt_category (
    category_name,
    description,
    created_at,
    last_updated,
    status
)
VALUES(
    'Databases and SQL', 
    'SQL, keys, joins and database design',
    '2026-09-15 00:00:00',
    '2026-10-01 00:00:00',
    'ACTIVE'
),
(
    'Coding and debugging',
    'Write, fix and explain my code',
    '2026-09-16 00:00:00',
    '2026-10-02 00:00:00',
    'ACTIVE'
),
(
    'Study help',
    'Summarise notes and readings',
    '2026-09-18 00:00:00',
    '2026-09-20 00:00:00',
    'ACTIVE'
),
(
    'Personal finances',
    'Budgeting and savings planning',
    '2026-09-20 00:00:00',
    '2026-09-22 00:00:00',
    'ACTIVE'
),
(
    'Marketing and business ideas',
    'Marketing and business ideas',
    '2026-09-22 00:00:00',
    '2026-09-25 00:00:00',
    'ACTIVE'
),
(
    'School planning',
    'Organize and create weekly schedule for courses',
    '2026-09-10 00:00:00',
    '2026-09-10 00:00:00',
    'ACTIVE'
),
(
    'Writing help',
    'Writing help',
    '2026-09-10 00:00:00',
    '2026-09-10 00:00:00',
    'ACTIVE'
),
(
    'Moving help',
    'Find and quote movers for end of semester',
    '2026-09-10 00:00:00',
    '2026-09-10 00:00:00',
    'INACTIVE'
);


-- 5. HUMAN
INSERT INTO human (
    human_id,
    first_name,
    last_name,
    preferred_name,
    email,
    phone,
    password_hash,
    human_since,
    terms_accepted_at,
    last_updated,
    status
)
VALUES
(1, 'Sehaj', 'Grewal', 'Sehaj', 'sehaj.grewal@example.com',
 '519-555-0101', 'sample_hash_001',
 '2026-09-10 10:00:00', '2026-09-10 10:05:00',
 '2026-10-15 12:00:00', 'ACTIVE'),

(2, 'Sarah', 'Wilson', 'Sarah', 'sarah.wilson@example.com',
 '519-555-0102', 'sample_hash_002',
 '2026-09-11 09:00:00', '2026-09-11 09:10:00',
 '2026-10-12 14:00:00', 'ACTIVE'),

(3, 'John', 'Smith', 'John', 'john.smith@example.com',
 '416-555-0103', 'sample_hash_003',
 '2026-09-12 11:00:00', '2026-09-12 11:05:00',
 '2026-10-10 15:00:00', 'ACTIVE'),

(4, 'Mary', 'Johnson', 'Mary', 'mary.johnson@example.com',
 '647-555-0104', 'sample_hash_004',
 '2026-09-15 13:00:00', '2026-09-15 13:05:00',
 '2026-10-11 10:00:00', 'ACTIVE'),

(5, 'Ben', 'Brown', 'Ben', 'ben.brown@example.com',
 '905-555-0105', 'sample_hash_005',
 '2026-09-18 08:00:00', '2026-09-18 08:10:00',
 '2026-10-13 09:00:00', 'ACTIVE'),

(6, 'Victor', 'Lee', 'Victor', 'victor.lee@example.com',
 '519-555-0106', 'sample_hash_006',
 '2026-09-20 16:00:00', '2026-09-20 16:05:00',
 '2026-10-01 11:00:00', 'INACTIVE'),

(7, 'Aubrey', 'Davis', 'Aubrey', 'aubrey.davis@example.com',
 '416-555-0107', 'sample_hash_007',
 '2026-09-22 12:00:00', '2026-09-22 12:10:00',
 '2026-10-16 13:00:00', 'ACTIVE'),

(8, 'Ajay', 'Patel', 'Ajay', 'ajay.patel@example.com',
 '647-555-0108', 'sample_hash_008',
 '2026-09-25 10:00:00', '2026-09-25 10:05:00',
 '2026-10-14 15:00:00', 'ACTIVE');


-- 6. PROMPT
INSERT INTO prompt (
    prompt_id,
    human_id,
    category_id,
    title,
    created_at,
    last_updated,
    status,
    is_favourite
)
VALUES
(1, 1, 1, 'Explain SQL Joins',
 '2026-09-15 10:00:00', '2026-10-01 10:00:00',
 'ACTIVE', TRUE),

(2, 1, 2, 'Write a Python Function',
 '2026-09-16 11:00:00', '2026-10-02 12:00:00',
 'ACTIVE', TRUE),

(3, 2, 3, 'Summarize Lecture Notes',
 '2026-09-18 09:00:00', '2026-09-20 09:00:00',
 'ACTIVE', FALSE),

(4, 3, 4, 'Create a Weekly Budget',
 '2026-09-20 14:00:00', '2026-09-22 14:00:00',
 'ACTIVE', TRUE),

(5, 4, 5, 'Generate Marketing Ideas',
 '2026-09-22 10:00:00', '2026-09-25 10:00:00',
 'ACTIVE', FALSE),

(6, 5, 1, 'Explain Database Keys',
 '2026-09-25 13:00:00', '2026-09-28 13:00:00',
 'ARCHIVED', FALSE),

(7, 7, 2, 'Debug Java Code',
 '2026-10-01 12:00:00', '2026-10-05 12:00:00',
 'ACTIVE', TRUE),

(8, 8, NULL, 'Plan a Study Schedule',
 '2026-10-03 09:00:00', '2026-10-04 09:00:00',
 'ACTIVE', FALSE);


-- 7. PROMPT VERSION

INSERT INTO prompt_version (
    prompt_id,
    version_number,
    prompt_text,
    change_note,
    created_at,
    token_count
)
VALUES
(1, 1, 'Explain SQL joins.',
 'Initial version', '2026-09-15 10:00:00', 4),

(1, 2, 'Explain INNER JOIN and LEFT JOIN with examples.',
 'Added specific join types', '2026-10-01 10:00:00', 9),

(2, 1, 'Write a Python function to sort numbers.',
 'Initial version', '2026-09-16 11:00:00', 9),

(2, 2, 'Write a Python function to sort a list without using sort().',
 'Added a restriction', '2026-10-02 12:00:00', 13),

(3, 1, 'Summarize these lecture notes into key points.',
 'Initial version', '2026-09-18 09:00:00', 9),

(4, 1, 'Create a weekly budget for a university student.',
 'Initial version', '2026-09-20 14:00:00', 10),

(5, 1, 'Suggest five marketing ideas for a small business.',
 'Initial version', '2026-09-22 10:00:00', 10),

(6, 1, 'Explain primary keys and foreign keys.',
 'Initial version', '2026-09-25 13:00:00', 7),

(7, 1, 'Find the error in this Java code.',
 'Initial version', '2026-10-01 12:00:00', 8),

(7, 2, 'Find the error in this Java code and explain the correction.',
 'Added explanation request', '2026-10-05 12:00:00', 12),

(8, 1, 'Create a study schedule for five courses.',
 'Initial version', '2026-10-03 09:00:00', 9);


-- 8. CONVERSATION

INSERT INTO conversation (
    conversation_id,
    human_id,
    title,
    created_at,
    last_updated,
    status,
    is_favourite
)
VALUES
(1, 1, 'SQL Assignment Help',
 '2026-10-01 10:00:00', '2026-10-01 10:10:00',
 'ACTIVE', TRUE),

(2, 1, 'Python Programming',
 '2026-10-02 12:00:00', '2026-10-02 12:15:00',
 'ACTIVE', FALSE),

(3, 2, 'Lecture Review',
 '2026-09-20 09:00:00', '2026-09-20 09:10:00',
 'ACTIVE', TRUE),

(4, 3, 'Budget Planning',
 '2026-09-22 14:00:00', '2026-09-22 14:20:00',
 'ACTIVE', FALSE),

(5, 4, 'Marketing Brainstorm',
 '2026-09-25 10:00:00', '2026-09-25 10:15:00',
 'ACTIVE', TRUE),

(6, 5, 'Database Concepts',
 '2026-09-28 13:00:00', '2026-09-28 13:10:00',
 'ARCHIVED', FALSE),

(7, 7, 'Java Debugging',
 '2026-10-05 12:00:00', '2026-10-05 12:10:00',
 'ACTIVE', FALSE),

(8, 8, 'Exam Preparation',
 '2026-10-04 09:00:00', '2026-10-04 09:15:00',
 'ACTIVE', TRUE);


-- 9. MESSAGE

INSERT INTO message (
    message_id,
    conversation_id,
    model_id,
    sender_type,
    message_text,
    sequence_number,
    sent_at,
    status,
    effort_used,
    tokens_sent
)
VALUES
(1, 1, NULL, 'HUMAN',
 'Can you explain INNER JOIN and LEFT JOIN?',
 1, '2026-10-01 10:00:00', 'ACTIVE', 'LOW', 10),

(2, 1, 1, 'AI',
 'INNER JOIN returns matching rows. LEFT JOIN also keeps unmatched rows from the left table.',
 2, '2026-10-01 10:00:02', 'ACTIVE', 'MEDIUM', 20),

(3, 2, NULL, 'HUMAN',
 'How do I sort numbers in Python without sort()?',
 1, '2026-10-02 12:00:00', 'ACTIVE', 'LOW', 12),

(4, 2, 2, 'AI',
 'You can use a sorting algorithm such as bubble sort.',
 2, '2026-10-02 12:00:03', 'ACTIVE', 'MEDIUM', 15),

(5, 3, NULL, 'HUMAN',
 'Summarize my lecture notes.',
 1, '2026-09-20 09:00:00', 'ACTIVE', 'LOW', 6),

(6, 3, 4, 'AI',
 'The main topics include database relationships, keys, and constraints.',
 2, '2026-09-20 09:00:04', 'ACTIVE', 'MEDIUM', 17),

(7, 4, NULL, 'HUMAN',
 'Help me create a weekly student budget.',
 1, '2026-09-22 14:00:00', 'ACTIVE', 'LOW', 10),

(8, 4, 8, 'AI',
 'Start by listing income, fixed expenses, and variable expenses.',
 2, '2026-09-22 14:00:03', 'ACTIVE', 'MEDIUM', 16),

(9, 5, NULL, 'HUMAN',
 'Suggest marketing ideas for a small business.',
 1, '2026-09-25 10:00:00', 'ACTIVE', 'LOW', 10),

(10, 5, 3, 'AI',
 'Consider social media campaigns, referral rewards, and local partnerships.',
 2, '2026-09-25 10:00:05', 'ACTIVE', 'HIGH', 18),

(11, 6, NULL, 'HUMAN',
 'What is a primary key?',
 1, '2026-09-28 13:00:00', 'ACTIVE', 'LOW', 7),

(12, 6, 5, 'AI',
 'A primary key uniquely identifies each record in a table.',
 2, '2026-09-28 13:00:02', 'ACTIVE', 'MEDIUM', 15),

(13, 7, NULL, 'HUMAN',
 'Can you find the error in my Java code?',
 1, '2026-10-05 12:00:00', 'ACTIVE', 'LOW', 11),

(14, 7, 7, 'AI',
 'Check the variable types and the loop conditions in your code.',
 2, '2026-10-05 12:00:04', 'ACTIVE', 'HIGH', 17),

(15, 8, NULL, 'HUMAN',
 'Create a study schedule for my courses.',
 1, '2026-10-04 09:00:00', 'ACTIVE', 'LOW', 10),

(16, 8, 6, 'AI',
 'Divide your study time by course difficulty and upcoming deadlines.',
 2, '2026-10-04 09:00:03', 'ACTIVE', 'MEDIUM', 18);


-- 10. RESPONSE

INSERT INTO response (
    response_id,
    message_id,
    tokens_received,
    response_time_ms,
    cost,
    received_at,
    status
)
VALUES
(1, 2, 25, 1800, 0.001250,
 '2026-10-01 10:00:02', 'SUCCESS'),

(2, 4, 30, 2400, 0.001500,
 '2026-10-02 12:00:03', 'SUCCESS'),

(3, 6, 28, 3100, 0.001400,
 '2026-09-20 09:00:04', 'SUCCESS'),

(4, 8, 35, 2600, 0.001750,
 '2026-09-22 14:00:03', 'SUCCESS'),

(5, 10, 40, 4200, 0.002000,
 '2026-09-25 10:00:05', 'SUCCESS'),

(6, 12, 22, 1900, 0.001100,
 '2026-09-28 13:00:02', 'SUCCESS'),

(7, 14, 38, 3700, 0.001900,
 '2026-10-05 12:00:04', 'SUCCESS'),

(8, 16, 32, 2300, 0.001600,
 '2026-10-04 09:00:03', 'SUCCESS');


-- 11. PAYMENT METHOD

INSERT INTO payment_method (
    human_id,
    payment_type,
    last_four_digits,
    billing_address,
    expiry_date,
    is_default
) 
VALUES (
    1,
    'VISA',
    '1234',
    '123 King Street, Waterloo, ON, N0N 0N0',
    '2030-01-01',
    TRUE
),
(
    1,
    'AMEX',
    '5005',
    '123 King Street, Waterloo, ON, N0N 0N0',
    '2026-09-30',
    FALSE
),
(
    2,
    'MC',
    '5678',
    '456 University Ave, Toronto, ON, N1N 1N1',
    '2029-02-01',
    TRUE
),
(
    3,
    'MC',
    '9012',
    '789 Queen St, Waterloo, ON, N2N 2N2',
    '2028-03-01',
    TRUE
),
(
    4,
    'VISA',
    '3456',
    '1011 Weber Street, Milton, ON, N3N 3N3',
    '2027-04-01',
    TRUE
),
(
    5,
    'AMEX',
    '7890',
    '112 Margaret Ave, Kitchener, ON, N4N 4N4',
    '2026-09-30',
    TRUE
),
(
    7,
    'VISA',
    '1120',
    '3456 Franklin Blvd, Cambridge, ON, N5N 5N5',
    '2030-01-01',
    TRUE
),
(
    8,
    'MC',
    '2230',
    '6874 Bloor St, Toronto, ON, N6N 6N6',
    '2030-01-01',
    TRUE
);


-- 12. PAYMENT
INSERT INTO payment (
    payment_method_id,
    amount,
    iso_payment_currency,
    payment_date,
    status,
    transaction_reference
)
VALUES(
    1,
    25.00,
    'CAD',
    '2026-09-10 10:20:00',
    'PAID',
    'P1-20260910-0001'
),
(
    1,
    25.00,
    'CAD',
    '2026-10-10 01:00:00',
    'PAID',
    'P1-20261010-0002'
),
(
    2,
    10.00,
    'CAD',
    '2026-09-20 02:00:00',
    'PAID',
    'E2-20260920-0003'
),
(
    2,
    10.00,
    'CAD',
    '2026-10-05 02:00:00',
    'FAILED',
    'E2-20261005-0004'
),
(
    3,
    25.00,
    'CAD',
    '2026-09-11 09:15:00',
    'PAID',
    'P3-20260911-0005'
),
(
    3,
    25.00,
    'CAD',
    '2026-10-11 03:00:00',
    'PAID',
    'P3-20261011-0006'
),
(
    4,
    20.00,
    'USD',
    '2026-09-12 11:30:00',
    'PAID',
    'P4-20260912-0007'
),
(
    4,
    20.00,
    'USD',
    '2026-10-12 04:00:00',
    'PENDING',
    'P4-20261012-0008'
),
(
    5,
    25.00,
    'CAD',
    '2026-09-15 13:30:00',
    'PAID',
    'P5-20260915-0009'
),
(
    5,
    50.00,
    'CAD',
    '2026-09-22 05:00:00',
    'PAID',
    'E5-20260922-0010'
),
(
    5,
    25.00,
    'CAD',
    '2026-10-15 06:00:00',
    'PAID',
    'P5-20261015-0011'
),
(
    6,
    25.00,
    'CAD',
    '2026-09-18 08:30:00',
    'PAID',
    'P6-20260918-0012'
),
(
    6,
    25.00,
    'CAD',
    '2026-10-18 07:00:00',
    'FAILED',
    'P6-20261018-0013'
),
(
    7,
    25.00,
    'CAD',
    '2026-09-22 12:15:00',
    'PAID',
    'P7-20260922-0014'
),
(
    8,
    20.00,
    'USD',
    '2026-09-25 10:20:00',
    'FAILED',
    'P8-20260925-0015'
),
(
    8,
    20.00,
    'USD',
    '2026-09-25 10:30:00',
    'PAID',
    'P8-20260925-0016'
);


-- VIEWS
USE ai_prompt_model_db;

CREATE VIEW user_conversation_summary AS
    SELECT
        h.first_name AS first_name,
        h.last_name AS last_name,
        COUNT(c.conversation_id) AS total_conversations,
        SUM(CASE WHEN c.status = 'ACTIVE' THEN 1 ELSE 0 END) AS active_conversations,
        SUM(CASE WHEN c.is_favourite = TRUE THEN 1 ELSE 0 END) AS favourite_conversations

    FROM human AS h

    LEFT JOIN conversation AS c
        ON h.human_id = c.human_id

    GROUP BY
        h.human_id,
        h.first_name,
        h.last_name

    ORDER BY total_conversations DESC;


CREATE VIEW model_response_summary AS
    SELECT
        m.name AS model_name,
        COUNT(r.response_id) AS total_responses,
        ROUND(AVG(r.response_time_ms), 2) AS average_response_time,
        ROUND(AVG(r.cost), 6) AS average_response_cost,
        SUM(r.cost) AS total_response_cost

    FROM model AS m

    INNER JOIN message AS msg
        ON m.model_id = msg.model_id

    INNER JOIN response AS r
        ON msg.message_id = r.message_id

    GROUP BY
        m.model_id,
        m.name

    ORDER BY total_response_cost DESC;


CREATE VIEW billing AS
    SELECT
        h.first_name AS first_name,
        h.last_name AS last_name,
        p.iso_payment_currency AS currency,
        SUM(CASE WHEN p.status = 'PAID' THEN p.amount ELSE 0 END) AS total_paid,
        COUNT(p.payment_id) AS payments,
        SUM(CASE WHEN p.status = 'FAILED' THEN 1 ELSE 0 END) AS failed_payments

    FROM human AS h

    INNER JOIN payment_method AS pm
        ON h.human_id = pm.human_id
    INNER JOIN payment AS p
        ON pm.payment_method_id = p.payment_method_id

    GROUP BY
        h.human_id,
        h.first_name,
        h.last_name,
        p.iso_payment_currency;


USE ai_prompt_model_db;

-- 1. Prompt overview
CREATE VIEW prompt_overview AS (
    SELECT 
        prompt.title AS prompt_title,
        human.first_name AS human,
        (SELECT
            category_name 
        FROM prompt_category
        WHERE category_id = prompt.category_id) AS prompt_category,
        (SELECT
            COUNT(*) 
        FROM prompt_version
        WHERE prompt_id = prompt.prompt_id) AS number_of_versions,
        (SELECT
            MAX(created_at) 
        FROM prompt_version
        WHERE prompt_id = prompt.prompt_id) AS last_edited_on
    
    FROM prompt

    JOIN human
        ON prompt.human_id = human.human_id
);
 

-- 2. Usage
CREATE VIEW usage_overview AS (
    SELECT
        first_name,
        COUNT(*) AS number_of_conversations,
        SUM(tokens_sent) AS total_tokens_sent,
        SUM(tokens_received) AS total_tokens_received,
        SUM(cost) AS total_cost,
        ROUND(AVG(cost), 6) AS average_cost_per_conversation
    
    FROM (
        SELECT 
            h.human_id,
            h.first_name,
            c.conversation_id,
            SUM(m.tokens_sent) AS tokens_sent,
            SUM(r.tokens_received) AS tokens_received,
            SUM(r.cost) AS cost

        FROM human AS h

        JOIN conversation AS c
            ON c.human_id = h.human_id
        JOIN message AS m
            ON m.conversation_id = c.conversation_id
        LEFT JOIN response AS r
            ON r.message_id = m.message_id
        
        GROUP BY 
            h.human_id,
            h.first_name,
            c.conversation_id
    ) AS t

    GROUP BY
        human_id,
        first_name
);


-- 3. Active models that aren't used
CREATE VIEW active_models_not_used AS (
    SELECT
        p.name AS provider,
        m.name AS model,
        m.released_on AS released_on,
        m.output_price_per_million_tokens AS output_price_per_million_tokens
    
    FROM model AS m

    JOIN provider AS p
        ON p.provider_id = m.provider_id
    
    WHERE m.status = 'ACTIVE' 
        AND m.model_id NOT IN (SELECT model_id FROM message WHERE model_id IS NOT NULL)
);


-- FUNCTIONS
USE ai_prompt_model_db;

-- 1. Conversation cost
DELIMITER //

CREATE FUNCTION conversationCost (p_conversation_id INT)
RETURNS DECIMAL(10,6)
NOT DETERMINISTIC
READS SQL DATA

BEGIN
    DECLARE v_total DECIMAL(10,6);
    SET v_total = (
        SELECT 
            SUM(r.cost)

        FROM message AS m

        JOIN response AS r
            ON r.message_id = m.message_id
        
        WHERE m.conversation_id = p_conversation_id
    );

RETURN IF (v_total IS NULL, 0, v_total);

END //
DELIMITER ;


-- 2. CC status
DELIMITER //

CREATE FUNCTION checkCCStatus (p_expiry_date DATE)
RETURNS VARCHAR(10)
NOT DETERMINISTIC
NO SQL

BEGIN
    RETURN IF (
        p_expiry_date is NULL, 
        'Unknown',
        IF (
            p_expiry_date < CURDATE(),
            'Expired',
            'Valid')
    );

END //
DELIMITER ;


-- 3. Total tokens per second
DELIMITER //

CREATE FUNCTION totalTokensPerSecond(p_tokens INT, p_time INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
NO SQL

BEGIN
    RETURN IF(
        p_time IS NULL 
        OR p_time <= 0,
        NULL,
        ROUND(p_tokens / (p_time/1000), 2)
    );

END //
DELIMITER ;


-- PROCEDURES
USE ai_prompt_model_db;

-- 1. Human report
DELIMITER //

CREATE PROCEDURE getHumanReport(IN p_human_id INT)

BEGIN
    SELECT
        c.title AS title,
        c.status AS status,
        c.created_at AS created_at,
        COUNT(m.message_id) AS total_messages,
        conversationCost(c.conversation_id) AS cost
    
    FROM conversation AS c

    LEFT JOIN message AS m
        ON m.conversation_id = c.conversation_id
    
    WHERE c.human_id = p_human_id

    GROUP BY
        c.conversation_id,
        c.title,
        c.status,
        c.created_at
    
    ORDER BY
        c.created_at;

END //
DELIMITER ;


-- 2. Remove expired cards
DELIMITER //

CREATE PROCEDURE removeExpiredCards(OUT p_cleaned INT)

BEGIN
    UPDATE payment_method

    SET is_default = FALSE

    WHERE is_default = TRUE
        AND checkCCStatus(expiry_date) = 'Expired';
    
    SET p_cleaned = ROW_COUNT();

END //
DELIMITER ;


-- 3. Archive old conversations
DELIMITER //

CREATE PROCEDURE archiveConversation(IN p_date DATETIME, OUT p_archived INT)

BEGIN
    IF p_date IS NULL THEN 
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid date';
    END IF;

    UPDATE conversation

    SET status = 'ARCHIVED'

    WHERE status = 'ACTIVE'
        AND is_favourite = FALSE
        AND last_updated < p_date;
    
    SET p_archived = ROW_COUNT();

END //
DELIMITER ;


-- INDEXES
CREATE INDEX idx_response_status
ON response(status);


CREATE INDEX idx_payment_status
ON payment(status);

CREATE INDEX idx_prompt_version_prompt_tokens
ON prompt_version(prompt_id, token_count);
