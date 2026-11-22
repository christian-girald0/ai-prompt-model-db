"""
queries.py

all queries that can be run 
"""

ACTIVE_MODELS="""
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
"""


MODELS_PER_PROVIDER="""
SELECT
    p.name AS provider,
    COUNT(m.model_id) AS models,
    AVG(m.input_price_per_million_tokens) AS average_input_price_pmt,
    AVG(m.output_price_per_million_tokens) AS average_output_price_pmt
FROM provider AS p

INNER JOIN model AS m
    ON p.provider_id = m.provider_id
GROUP BY p.name;
"""


PROMPTS_PER_CATEGORY="""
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
"""


TOTAL_PAYMENTS_BY_CURRENCY="""
SELECT
    iso_payment_currency AS `currency`,
    status AS `status`,
    COUNT(payment_id) AS `payments`,
    SUM(amount) AS `total_amount`

FROM payment AS p

GROUP BY
    iso_payment_currency,
    status;
"""


FAILED_PAYMENTS="""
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
    total_amount DESC;
"""


ACTIVE_HUMANS="""
SELECT
    human_id,
    first_name,
    last_name,
    email,
    status
FROM human
WHERE status = 'ACTIVE'
ORDER BY first_name ASC;
"""


CONVERSATIONS="""
SELECT
    h.first_name AS first_name,
    h.last_name AS last_name,
    c.title AS conversation_title,
    c.created_at AS date_created,
    c.status AS conversation_status
FROM human AS h

INNER JOIN conversation AS c
    ON h.human_id = c.human_id

ORDER BY c.created_at DESC;
"""


CONVERSATIONS_PER_HUMAN="""
SELECT
    h.first_name AS first_name,
    h.last_name AS last_name,
    COUNT(c.conversation_id) AS total_conversations
FROM human AS h

LEFT JOIN conversation AS c
    ON h.human_id = c.human_id

GROUP BY
    h.human_id,
    h.first_name,
    h.last_name

ORDER BY total_conversations DESC;
"""


MULTIPLE_PROMPTS_PER_HUMAN="""
SELECT
    h.first_name AS first_name,
    h.last_name AS last_name,
    h.email AS email
FROM human AS h

WHERE h.human_id IN (
    SELECT p.human_id
    FROM prompt AS p
    GROUP BY p.human_id
    HAVING COUNT(p.prompt_id) > 1
)

ORDER BY h.first_name ASC;
"""


LATEST_MESSAGE="""
SELECT
    c.title AS conversation_title,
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
"""


RESPONSES_ABOVE_AVERAGE_COST="""
SELECT
    c.title AS conversation_title,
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
"""


PROVIDERS_RANKED="""
WITH provider_usage AS (
    SELECT
        p.provider_id,
        p.name AS provider,
        COUNT(r.response_id) AS successful_responses,
        COALESCE(SUM(r.cost), 0) AS total_cost,
        ROUND(AVG(r.response_time_ms), 2) AS avg_latency_ms
    FROM provider p
    JOIN model mo ON mo.provider_id = p.provider_id
    JOIN message m ON m.model_id = mo.model_id
    JOIN response r ON r.message_id = m.message_id
    WHERE r.status = 'SUCCESS'
    GROUP BY p.provider_id, p.name
)
SELECT
    provider,
    successful_responses,
    total_cost,
    avg_latency_ms,
    RANK() OVER (ORDER BY total_cost DESC) AS cost_rank,
    ROUND(
        100 * total_cost / NULLIF(SUM(total_cost) OVER (), 0),
        2
    ) AS percent_of_total_cost
FROM provider_usage
ORDER BY cost_rank, provider;
"""


HUMANS_WITH_SUCCESSFUL_PAYMENTS="""
SELECT
    h.human_id,
    h.first_name,
    h.last_name
FROM human h
WHERE EXISTS (
    SELECT 1
    FROM payment_method pm
    JOIN payment p
        ON p.payment_method_id = pm.payment_method_id
    WHERE pm.human_id = h.human_id
        AND p.status = 'PAID'
)
AND NOT EXISTS (
    SELECT 1
    FROM payment_method pm
    JOIN payment p
        ON p.payment_method_id = pm.payment_method_id
    WHERE pm.human_id = h.human_id
        AND p.status = 'FAILED'
)
ORDER BY h.human_id;
"""


CATEGORIES_ABOVE_AVERAGE_TOKENS="""
WITH prompt_metrics AS (
    SELECT
        p.prompt_id,
        p.category_id,
        COUNT(pv.version_number) AS versions,
        COALESCE(SUM(pv.token_count), 0) AS tokens_across_versions
    FROM prompt p
    JOIN prompt_version pv
        ON pv.prompt_id = p.prompt_id
    GROUP BY p.prompt_id, p.category_id
)
SELECT
    pc.category_name,
    COUNT(*) AS prompts,
    ROUND(AVG(pm.versions), 2) AS avg_versions,
    ROUND(AVG(pm.tokens_across_versions), 2) AS avg_version_tokens
FROM prompt_metrics pm
JOIN prompt_category pc
    ON pc.category_id = pm.category_id
GROUP BY pc.category_id, pc.category_name
HAVING AVG(pm.tokens_across_versions) > (
    SELECT AVG(tokens_across_versions)
    FROM prompt_metrics
)
ORDER BY avg_version_tokens DESC;
"""


MODEL_PERFORMANCE="""
WITH model_performance AS (
    SELECT
        mo.model_id,
        mo.provider_id,
        mo.name AS model_name,
        COUNT(*) AS responses,
        AVG(r.response_time_ms) AS avg_latency_ms,
        AVG(r.cost) AS avg_cost
    FROM model mo
    JOIN message m
        ON m.model_id = mo.model_id
    JOIN response r
        ON r.message_id = m.message_id
    WHERE r.status = 'SUCCESS'
    GROUP BY mo.model_id, mo.provider_id, mo.name
)
SELECT
    p.name AS provider,
    mp.model_name,
    mp.responses,
    ROUND(mp.avg_latency_ms, 2) AS avg_latency_ms,
    ROUND(
        AVG(mp.avg_latency_ms) OVER (
            PARTITION BY mp.provider_id
        ), 2
    ) AS provider_model_avg_latency,
    ROW_NUMBER() OVER (
        PARTITION BY mp.provider_id
        ORDER BY mp.avg_latency_ms, mp.model_id
    ) AS speed_position
FROM model_performance mp
JOIN provider p
    ON p.provider_id = mp.provider_id
ORDER BY p.name, speed_position;
"""


HUMANS_WITH_ACTIVE_PROMPTS="""
SELECT
    h.human_id,
    h.first_name,
    h.last_name,
    COUNT(DISTINCT c.conversation_id) AS conversations_with_success,
    COUNT(DISTINCT r.response_id) AS successful_responses,
    ROUND(SUM(r.cost), 6) AS total_ai_cost
FROM human h
JOIN conversation c
    ON c.human_id = h.human_id
JOIN message m
    ON m.conversation_id = c.conversation_id
    AND m.sender_type = 'AI'
JOIN response r
    ON r.message_id = m.message_id
    AND r.status = 'SUCCESS'
WHERE EXISTS (
    SELECT 1
    FROM prompt pr
    WHERE pr.human_id = h.human_id
        AND pr.status = 'ACTIVE'
)
GROUP BY h.human_id, h.first_name, h.last_name
HAVING COUNT(DISTINCT r.response_id) >= 1
ORDER BY total_ai_cost DESC;
"""


UNUSED_MODELS="""
SELECT
    mo.model_id,
    mo.name AS model_name,
    'UNUSED' AS usage_class
FROM model mo
WHERE NOT EXISTS (
    SELECT 1
    FROM message m
    WHERE m.model_id = mo.model_id
)

UNION ALL

SELECT
    mo.model_id,
    mo.name AS model_name,
    'ARCHIVED_ONLY' AS usage_class
FROM model mo
WHERE EXISTS (
    SELECT 1
    FROM message m
    WHERE m.model_id = mo.model_id
)
AND NOT EXISTS (
    SELECT 1
    FROM message m
    JOIN conversation c
        ON c.conversation_id = m.conversation_id
    WHERE m.model_id = mo.model_id
        AND c.status <> 'ARCHIVED'
)
ORDER BY model_id;
"""


REVENUE_AND_USAGE_PER_HUMAN="""
WITH payments_by_user AS (
    SELECT
        pm.human_id,
        COUNT(*) AS paid_transactions,
        SUM(p.amount) AS paid_amount
    FROM payment_method pm
    JOIN payment p
        ON p.payment_method_id = pm.payment_method_id
    WHERE p.status = 'PAID'
    GROUP BY pm.human_id
),
usage_by_user AS (
    SELECT
        c.human_id,
        COUNT(DISTINCT c.conversation_id) AS conversations,
        COUNT(r.response_id) AS responses,
        COALESCE(SUM(r.cost), 0) AS api_cost
    FROM conversation c
    LEFT JOIN message m
        ON m.conversation_id = c.conversation_id
    LEFT JOIN response r
        ON r.message_id = m.message_id
        AND r.status = 'SUCCESS'
    GROUP BY c.human_id
)
SELECT
    h.human_id,
    h.first_name,
    h.last_name,
    COALESCE(pay.paid_transactions, 0) AS paid_transactions,
    COALESCE(pay.paid_amount, 0) AS paid_amount,
    COALESCE(u.conversations, 0) AS conversations,
    COALESCE(u.responses, 0) AS responses,
    COALESCE(u.api_cost, 0) AS api_cost
FROM human h
LEFT JOIN payments_by_user pay
    ON pay.human_id = h.human_id
LEFT JOIN usage_by_user u
    ON u.human_id = h.human_id
WHERE COALESCE(pay.paid_transactions, 0) > 0
    OR COALESCE(u.responses, 0) > 0
ORDER BY paid_amount DESC, h.human_id;
"""


CONVERSATION_COST="""
SELECT 
    title, 
    conversationCost(conversation_id) AS cost

FROM conversation

ORDER BY 
    cost DESC;
"""


CHECK_CC_STATUS="""
SELECT 
    payment_type, 
    last_four_digits, 
    expiry_date,
    checkCCStatus(expiry_date) AS card_status

FROM payment_method;
"""


TOTAL_TOKENS_PER_SECOND="""
SELECT 
    mo.name AS model,
    r.tokens_received,
    r.response_time_ms,
    totalTokensPerSecond(r.tokens_received, r.response_time_ms) AS tokens_per_second

FROM response r JOIN message m
    ON r.message_id = m.message_id

JOIN model mo
    ON m.model_id = mo.model_id

ORDER BY 
    tokens_per_second DESC;
"""
