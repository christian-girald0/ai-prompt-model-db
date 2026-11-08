USE ai_prompt_model_db;

-- 1. Active models from active providers showing cheapest output per million tokens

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


-- 2. Models available per provider

SELECT
    p.name AS provider,
    COUNT(m.model_id) AS models,
    AVG(m.input_price_per_million_tokens) AS average_input_price_pmt,
    AVG(m.output_price_per_million_tokens) AS average_output_price_pmt
FROM provider AS p

INNER JOIN model AS m
    ON p.provider_id = m.provider_id
GROUP BY p.name;


-- 3. Prompts per category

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


-- 4. Total payments by currency and status

SELECT
    iso_payment_currency AS `currency`,
    status AS `status`,
    COUNT(payment_id) AS `payments`,
    SUM(amount) AS `total_amount`

FROM payment AS p

GROUP BY
    iso_payment_currency,
    status;


-- 5. Cards whose latest payment failed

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


