USE ai_prompt_model_db;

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
    "OpenAI",
    "info@openai.com",
    "1-800-242-8478",
    "www.openai.com",
    "openai.com/policies/terms-of-use",
    2026-09-10,
    "ACTIVE"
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
    "Anthropic",
    "info@anthropic.com",
    "www.anthropic.com",
    "anthropic.com/legal/consumer-terms",
    2026-09-10,
    "ACTIVE"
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
    "Google",
    "info@google.com",
    "650-253-0000",
    "www.ai.google.com",
    "policies.google.com/terms",
    2026-09-10,
    "ACTIVE"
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
    "Meta",
    "info@meta.com",
    "www.ai.meta.com",
    "meta.com/legal/terms",
    2026-09-10,
    "ACTIVE"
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
    "Microsoft",
    "info@microsoft.com",
    "1-877-568-2495",
    "www.microsoft.com/ai",
    "microsoft.com/en-us/servicesagreement",
    2026-09-10,
    "ACTIVE"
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
    "xAI",
    "info@xai.com",
    "www.x.ai",
    "x.ai/legal/terms-of-service",
    2026-09-10,
    "INACTIVE"
);
