# ***Assignment 3: Database Construction & Simple Queries***

------

## **Group 31: AI Prompt & Model Management System**


Christian Giraldo - 169110771
Sehaj Grewal - 169091023


CP363: Database I 
Professor: Haytham Qushtom


Wilfrid Laurier University
October 18, 2026


---

This database supports a program that offers AI prompt and model management as a paid service. To design it, we made some assumptions as follows: 

- Humans pay to use the service. That's why we store their payment methods and payments.
- The program allows access to models from different providers through the use of APIs. As is common in the industry, providers may charge on a per token-basis. That's why each model stores its input and output price per million tokens.
- Every AI reply is stored as a message, and the more elaborate details of the API call (like tokens, response time and cost) are saved in a response.
- Humans are able to save prompts to reuse at a later time, if they please. Every edit made to a prompt is kept as a new version.
- Finally, paying providers is out of scope for this intended database.

Under those assumptions and following Assignment 2's schema, the code below populates our `ai_prompt_model_db`.

---

## Populating `ai-prompt-model-db.sql`

![ai-prompt-model-db insertion](references/final_insertion.png)


## Showing `provider`

![provider table](references/provider.png)


## Showing `model`

![model table](references/model.png)


## Showing `effort_level`

![effort_level table](references/effort_level.png)


## Showing `prompt_category`

![alt text](references/prompt_category.png)


## Showing `human`

![alt text](references/human.png)


## Showing `prompt`

![alt text](references/prompt.png)


## Showing `prompt_version`

![alt text](references/prompt_version.png)


## Showing `conversation`

![alt text](references/conversation.png)


## Showing `message`

![alt text](references/message.png)


## Showing `response`


![alt text](references/response.png)

## Showing `payment_method`

![alt text](references/payment_method.png)


## Showing `payment`

![alt text](references/payment.png)


---

```SQL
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
```

--- 

## Queries

#### 1. Active models from active providers showing cheapest output per million tokens:

```SQL
USE ai_prompt_model_db;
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

ORDER BY m.output_price_per_million_tokens;
```

![alt text](references/query1.png)

ACTIVE <- σ model.status = 'ACTIVE' AND provider.status = 'ACTIVE' (model ⋈ model.provider_id = provider.provider_id provider)

RESULT(provider, model, input_price_pmt, output_price_pmt) <- π provider.name, model.name, model.input_price_per_million_tokens, model.output_price_per_million_tokens (ACTIVE)


#### 2. Models available per provider:

```SQL
USE ai_prompt_model_db;
SELECT
    p.name AS provider,
    COUNT(m.model_id) AS models,
    AVG(m.input_price_per_million_tokens) AS average_input_price_pmt,
    AVG(m.output_price_per_million_tokens) AS average_output_price_pmt

FROM provider AS p

INNER JOIN model AS m
    ON p.provider_id = m.provider_id
    
GROUP BY p.name;
```

![alt text](references/query2.png)

PM <- provider ⋈ provider.provider_id = model.provider_id model

RESULT(provider, models, average_input_price_pmt, average_output_price_pmt) <- provider.name ℱ COUNT model.model_id, AVERAGE model.input_price_per_million_tokens, AVERAGE model.output_price_per_million_tokens (PM)


#### 3. Prompts per category:

```SQL
USE ai_prompt_model_db;
SELECT
    c.category_name AS category,
    c.status AS status,
    COUNT(p.prompt_id) AS prompts

FROM prompt_category AS c

LEFT JOIN prompt AS p
    ON c.category_id = p.category_id

GROUP BY
    c.category_name,
    c.status;
```

![alt text](references/query3.png)

CP <- prompt_category ⟕ prompt_category.category_id = prompt.category_id prompt

RESULT(category, status, prompts) <- prompt_category.category_name, prompt_category.status ℱ COUNT prompt.prompt_id (CP)


#### 4. Total payments by currency and status:

```SQL
USE ai_prompt_model_db;
SELECT
    iso_payment_currency AS `currency`,
    status AS `status`,
    COUNT(payment_id) AS `payments`,
    SUM(amount) AS `total_amount`

FROM payment AS p

GROUP BY
    iso_payment_currency,
    status;
```

![alt text](references/query4.png)

RESULT(currency, status, payments, total_amount) <- iso_payment_currency, status ℱ COUNT payment_id, SUM amount (payment)


#### 5. Cards whose latest payment failed:

```SQL
USE ai_prompt_model_db;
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
                      WHERE p2.payment_method_id = p.payment_method_id);
```

![alt text](references/query5.png)

LATEST(card_id, last_date) <- payment_method_id ℱ MAXIMUM payment_date (payment)

LAST_PAY <- payment ⋈ payment.payment_method_id = LATEST.card_id AND payment.payment_date = LATEST.last_date LATEST

FAILED_LAST <- σ status = 'FAILED' (LAST_PAY)

CARD <- FAILED_LAST ⋈ FAILED_LAST.payment_method_id = payment_method.payment_method_id payment_method

FULL <- CARD ⋈ payment_method.human_id = human.human_id human

RESULT(first_name, last_name, card_type, last_four_digits, expiry_date, failed_on, total_amount, currency) <- π first_name, last_name, payment_type, last_four_digits, expiry_date, payment_date, amount, iso_payment_currency (FULL)


--- 


#### 6. Active users listed alphabetically:

```SQL
USE ai_prompt_model_db;
SELECT human_id, first_name, last_name, email, status
FROM human
WHERE status = 'ACTIVE'
ORDER BY first_name ASC;
```

![Query 6 Results](references/query6.png)

**Relational Algebra:**

ACTIVE <- σ status = 'ACTIVE' (human)

RESULT(human_id, first_name, last_name, email, status) <- π human_id, first_name, last_name, email, status (ACTIVE)

#### 7. Conversations with their users:

```SQL
USE ai_prompt_model_db;
SELECT h.first_name, h.last_name,
       c.title AS conversation_title,
       c.created_at AS date_created,
       c.status AS conversation_status
FROM human AS h
INNER JOIN conversation AS c
    ON h.human_id = c.human_id
ORDER BY c.created_at DESC;
```

![Query 7 Results](references/query7.png)

**Relational Algebra:**

HC <- human ⋈ human.human_id = conversation.human_id conversation

RESULT(first_name, last_name, conversation_title, date_created, conversation_status) <- π first_name, last_name, title, created_at, conversation.status (HC)

#### 8. Number of conversations per user:

```SQL
USE ai_prompt_model_db;
SELECT h.first_name, h.last_name,
       COUNT(c.conversation_id) AS total_conversations
FROM human AS h
LEFT JOIN conversation AS c
    ON h.human_id = c.human_id
GROUP BY h.human_id, h.first_name, h.last_name
ORDER BY total_conversations DESC;
```

![Query 8 Results](references/query8.png)

**Relational Algebra:**

HC <- human ⟕ human.human_id = conversation.human_id conversation

RESULT(first_name, last_name, total_conversations) <- human.human_id, human.first_name, human.last_name ℱ COUNT conversation.conversation_id (HC)

#### 9. Users who have created more than one prompt (non-correlated subquery):

```SQL
USE ai_prompt_model_db;
SELECT h.first_name, h.last_name, h.email
FROM human AS h
WHERE h.human_id IN (
    SELECT p.human_id
    FROM prompt AS p
    GROUP BY p.human_id
    HAVING COUNT(p.prompt_id) > 1
)
ORDER BY h.first_name ASC;
```

![Query 9 Results](references/query9.png)

**Relational Algebra:**

PROMPT_COUNTS(human_id, prompt_count) <- human_id ℱ COUNT prompt_id (prompt)

MULTIPLE <- σ prompt_count > 1 (PROMPT_COUNTS)

MATCHED <- human ⋈ human.human_id = MULTIPLE.human_id MULTIPLE

RESULT(first_name, last_name, email) <- π first_name, last_name, email (MATCHED)

#### 10. Most recent message in each conversation (correlated subquery):

```SQL
USE ai_prompt_model_db;
SELECT c.title AS conversation_title,
       m.sender_type AS sender,
       m.message_text AS latest_message,
       m.sent_at AS date_sent
FROM message AS m
INNER JOIN conversation AS c
    ON m.conversation_id = c.conversation_id
WHERE m.sent_at = (
    SELECT MAX(m2.sent_at)
    FROM message AS m2
    WHERE m2.conversation_id = m.conversation_id
)
ORDER BY m.sent_at DESC;
```

![Query 10 Results](references/query10.png)

**Relational Algebra:**

LATEST(conversation_id, latest_sent_at) <- conversation_id ℱ MAX sent_at (message)

LAST_MESSAGES <- message ⋈ message.conversation_id = LATEST.conversation_id AND message.sent_at = LATEST.latest_sent_at LATEST

FULL <- LAST_MESSAGES ⋈ LAST_MESSAGES.conversation_id = conversation.conversation_id conversation

RESULT(conversation_title, sender, latest_message, date_sent) <- π conversation.title, sender_type, message_text, sent_at (FULL)

#### 11. Responses costing more than the average response cost in other conversations (correlated subquery):

```SQL
USE ai_prompt_model_db;
SELECT c.title AS conversation_title,
       m.message_text AS ai_message,
       r.cost AS response_cost,
       r.response_time_ms AS response_time
FROM response AS r
INNER JOIN message AS m
    ON r.message_id = m.message_id
INNER JOIN conversation AS c
    ON m.conversation_id = c.conversation_id
WHERE r.cost > (
    SELECT AVG(r2.cost)
    FROM response AS r2
    INNER JOIN message AS m2
        ON r2.message_id = m2.message_id
    WHERE m2.conversation_id <> m.conversation_id
)
ORDER BY r.cost DESC;
```

![Query 11 Results](references/query11.png)

**Relational Algebra (extended RA):**

RM <- response ⋈ response.message_id = message.message_id message

OTHER <- ρ_{r2,m2}(RM)

COMPARISONS <- σ m2.conversation_id ≠ message.conversation_id (RM × OTHER)

AVERAGES(response_id, other_average) <- response_id ℱ AVG r2.cost (COMPARISONS)

ABOVE_AVERAGE <- σ response.cost > other_average (RM ⋈ RM.response_id = AVERAGES.response_id AVERAGES)

FULL <- ABOVE_AVERAGE ⋈ message.conversation_id = conversation.conversation_id conversation

RESULT(conversation_title, ai_message, response_cost, response_time) <- π conversation.title, message_text, cost, response_time_ms (FULL)

---

## Views

#### 1. Billing summary: 

```SQL
USE ai_prompt_model_db;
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
        p.iso_payment_currency
    ORDER BY
		total_paid DESC;
```

![alt text](references/view1.png)


#### Billing Summary execution:

![alt text](references/view1_execution.png)


#### 2. User Conversation Summary:

```SQL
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
```

#### 3. Model Response Summary:

```SQL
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
```

#### User Conversation Summary execution:
![User Conversation Summary](references/view2.png)

#### Model Response Summary execution:
![Model Response Summary](references/view3.png)


