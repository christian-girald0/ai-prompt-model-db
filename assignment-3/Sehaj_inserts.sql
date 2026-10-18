
USE ai_prompt_model_db;

-- 1. HUMAN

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


-- 2. PROMPT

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


-- 3. PROMPT VERSION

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


-- 4. CONVERSATION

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


-- 5. MESSAGE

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


-- 6. RESPONSE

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
