
USE ai_prompt_model_db;

-- Q1: Rank providers by successful response cost and volume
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


-- Q2: Customers who have paid successfully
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


-- Q3: Categories with above-average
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


-- Q4: Model performance compared to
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


-- Q5: Users with active prompts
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


-- Q6: Models that are unused or only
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


-- Q7: Revenue and AI usage per user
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
