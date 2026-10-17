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


-- 4. PROMPT CATEGORY


-- 5. PAYMENT METHOD


-- 6. PAYMENT