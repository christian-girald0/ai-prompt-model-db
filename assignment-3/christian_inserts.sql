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


-- 5. PAYMENT METHOD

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


-- 6. PAYMENT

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