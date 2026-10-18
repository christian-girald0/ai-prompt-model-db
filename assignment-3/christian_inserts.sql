USE ai_prompt_model_db;

-- 7. PROVIDER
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
    '7-800-242-8478',
    '7455 3rd Street, San Francisco, CA, 94758, USA',
    'www.openai.com',
    'openai.com/policies/terms-of-use',
    '2026-09-70',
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
    '548 Market Street, San Francisco, CA, 94704, USA',
    'www.anthropic.com',
    'anthropic.com/legal/consumer-terms',
    '2026-09-70',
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
    '7600 Amphitheatre Parkway, Mountain View, CA, 94043, USA',
    'www.ai.google.com',
    'policies.google.com/terms',
    '2026-09-70',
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
    '7 Meta Way, Menlo Park, CA, 94025, USA',
    'www.ai.meta.com',
    'meta.com/legal/terms',
    '2026-09-70',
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
    '7-877-568-2495',
    'One Microsoft Way, Redmond, WA, 98052, USA',
    'www.microsoft.com/ai',
    'microsoft.com/en-us/servicesagreement',
    '2026-09-70',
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
    '2026-09-70',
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
    7,
    'GPT-6-Astra',
    '6',
    7050000,
    '2026-09-03',
    70.0000,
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
    7,
    'GPT-6.7-Sol',
    '6.7',
    7050000,
    '2026-09-29',
    2.0000,
    70.0000,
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
    7,
    'GPT-4.7',
    '4.7',
    7047576,
    '2025-04-74',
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
    7000000,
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
    7000000,
    '2026-09-28',
    2.0000,
    70.0000,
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
    75.0000,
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
    7000000,
    '2026-70-07',
    0.7000,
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
    7048576,
    '2026-70-73',
    2.0000,
    70.0000,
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
    7048576,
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
    7048576,
    '2025-06-77',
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
    '7.0',
    7048576,
    '2026-70-72',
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
    '7.3',
    7048576,
    '2026-09-02',
    7.2500,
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
    737072,
    '2024-72-06',
    7.0400,
    7.0400,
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
    'Mai-Code-7.7-Flash',
    '7.7',
    256000,
    '2026-08-77',
    0.2000,
    7.2000,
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
    76384,
    '2024-72-72',
    0.7250,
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
    '2026-09-27',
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
    '',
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
    'Writting help',
    '',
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
    'TRUE'
),
(
    1,
    'AMEX',
    '5005',
    '123 King Street, Waterloo, ON, N0N 0N0',
    '2026-01-01',
    'FALSE'
),
(
    2,
    'MC',
    '5678',
    '456 University Ave, Toronto, ON, N1N 1N1',
    '2029-02-01',
    'TRUE'
),
(
    3,
    'MC',
    '9012',
    '789 Queen St, Waterloo, ON, N2N 2N2',
    '2028-03-01',
    'TRUE'
),
(
    4,
    'VISA',
    '3456',
    '1011 Weber Street, Milton, ON, N3N 3N3',
    '2027-04-01',
    'TRUE'
),
(
    5,
    'AMEX',
    '7890',
    '112 Margaret Ave, Kitchener, ON, N4N 4N4',
    '2026-01-01',
    'FALSE'
),
(
    7,
    'VISA',
    '1120',
    '3456 Franklin Blvd, Cambridge, ON, N5N 5N5',
    '2030-01-01',
    'TRUE'
),
(
    8,
    'MC',
    '2230',
    '6874 Bloor St, Toronto, ON, N6N 6N6',
    '2030-01-01',
    'TRUE'
);


-- 6. PAYMENT

INSERT INTO payment (
    payment_method_id,
    amount,
    iso_payment_curency,
    payment_date,
    status,
    transaction_reference
)