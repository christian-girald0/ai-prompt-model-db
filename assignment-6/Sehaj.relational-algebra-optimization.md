
# Relational Algebra & Optimization

**CP363 – Assignment 6 | Group 31**  
**AI Prompt & Model Management System**

This file documents the SQL queries in `gui/queries.py` and the views selected by `gui/views.py`. The SQL below is copied from the application, not rewritten.

## Notation

- `π` = projection; `σ` = selection; `⋈` = inner join; `⟕` = left outer join; `γ` = grouping/aggregation.
- `⋉` = semijoin; `⋉̸` = antijoin; `−` = set difference; `⊎` = bag union (`UNION ALL`).
- `ω` = window operation. `MAX`, `AVG`, `COUNT`, `SUM`, `ROUND`, `COALESCE`, functions, and `ω` are **extended** relational algebra, because basic RA cannot express these SQL features.
- Relation aliases and output-column renames follow the SQL. For readability, join predicates are sometimes abbreviated as `⋈` where the matching foreign keys are clear from the SQL immediately above.
- SQL `ORDER BY` is stated in each explanation because basic RA does not guarantee row ordering. SQL `NULL` behaviour and bag semantics must be retained when executing the SQL.
- The optimized expressions are **conceptual** improvements, not measured execution-plan results.

---

## Query 1: ACTIVE_MODELS

### SQL Query

```sql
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

### Original Relational Algebra

```text
π provider, model, input_price_pmt, output_price_pmt
(
    σ m.status='ACTIVE' AND p.status='ACTIVE'
    (
        model m ⋈ m.provider_id=p.provider_id provider p
    )
)
```

### Optimized Relational Algebra

```text
π provider, model, input_price_pmt, output_price_pmt
(
    (σ status='ACTIVE' (model)) m
    ⋈ m.provider_id=p.provider_id
    (σ status='ACTIVE' (provider)) p
)
```

### Optimization Explanation

The original expression joins the model and provider tables before filtering active records.

The optimized expression applies selection to each table before joining them. This reduces the number of rows involved in the join and can improve query performance.

Both expressions return the same records.

The SQL query sorts the results by output price in ascending order. Basic relational algebra does not include an ORDER BY operator.

---

## Query 2: MODELS_PER_PROVIDER

### SQL Query

```sql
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

### Original Relational Algebra

```text
γ p.name;
  COUNT(m.model_id) → models,
  AVG(m.input_price_per_million_tokens) → average_input_price_pmt,
  AVG(m.output_price_per_million_tokens) → average_output_price_pmt
(
    provider p
    ⋈ p.provider_id=m.provider_id
    model m
)
```

### Optimized Relational Algebra

```text
γ p.name;
  COUNT(m.model_id) → models,
  AVG(m.input_price_per_million_tokens) → average_input_price_pmt,
  AVG(m.output_price_per_million_tokens) → average_output_price_pmt
(
    (π provider_id, name (provider)) p
    ⋈ p.provider_id=m.provider_id
    (π provider_id, model_id,
       input_price_per_million_tokens,
       output_price_per_million_tokens (model)) m
)
```

### Optimization Explanation

The original expression joins the provider and model tables before grouping the results.

The optimized expression selects only the required columns from both tables before joining them. This reduces the amount of unnecessary data processed.

The grouping operation then counts the models and calculates the average input and output prices for each provider.

Both expressions produce the same grouped results.

---

## Query 3: PROMPTS_PER_CATEGORY

### SQL Query

```sql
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

### Original Relational Algebra

```text
γ c.category_name, c.status;
  COUNT(p.prompt_id) → prompts
(
    prompt_category c
    ⟕ c.category_id=p.category_id
    prompt p
)
```

### Optimized Relational Algebra

```text
γ c.category_name, c.status;
  COUNT(p.prompt_id) → prompts
(
    (π category_id, category_name, status
       (prompt_category)) c
    ⟕ c.category_id=p.category_id
    (π category_id, prompt_id (prompt)) p
)
```

### Optimization Explanation

The original expression performs a left join between prompt categories and prompts before grouping the results.

The optimized expression projects only the required columns before performing the join.

This reduces the number of columns processed while keeping all categories, including those without prompts.

Both expressions count the number of prompts in each category.

---

## Query 4: TOTAL_PAYMENTS_BY_CURRENCY

### SQL Query

```sql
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

### Original Relational Algebra

```text
γ iso_payment_currency, status;
  COUNT(payment_id) → payments,
  SUM(amount) → total_amount
(
    payment
)
```

### Optimized Relational Algebra

```text
γ iso_payment_currency, status;
  COUNT(payment_id) → payments,
  SUM(amount) → total_amount
(
    π iso_payment_currency, status,
      payment_id, amount
    (
        payment
    )
)
```

### Optimization Explanation

The original expression groups all payment records by currency and status.

The optimized expression first projects only the columns needed for grouping and calculations.

This removes unnecessary attributes before calculating the payment count and total amount.

Both expressions return the same payment totals for each currency and status.

---

## Query 5: FAILED_PAYMENTS

### SQL Query

```sql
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
```

### Original Relational Algebra

```text
π h.first_name, h.last_name,
  pm.payment_type, pm.last_four_digits,
  pm.expiry_date, p.payment_date,
  p.amount, p.iso_payment_currency
(
    σ p.status='FAILED' AND
      p.payment_date=MAX(payment dates
      for the same payment_method_id)
    (
        (payment p
        ⋈ p.payment_method_id=pm.payment_method_id
        payment_method pm)
        ⋈ pm.human_id=h.human_id
        human h
    )
)
```

### Optimized Relational Algebra

```text
LatestDates =
γ payment_method_id;
  MAX(payment_date) → latest_date
(
    payment
)

FailedPayments =
σ status='FAILED'
(
    payment
)

π h.first_name, h.last_name,
  pm.payment_type, pm.last_four_digits,
  pm.expiry_date, p.payment_date,
  p.amount, p.iso_payment_currency
(
    (
        FailedPayments p
        ⋈ p.payment_method_id=LatestDates.payment_method_id
          AND p.payment_date=LatestDates.latest_date
        LatestDates
    )
    ⋈ p.payment_method_id=pm.payment_method_id
    payment_method pm
    ⋈ pm.human_id=h.human_id
    human h
)
```

### Optimization Explanation

The original expression joins the payment, payment method, and human tables before filtering failed payments and checking the latest payment date.

The optimized expression first identifies the latest payment date for each payment method and filters failed payments.

It then joins the remaining records with the payment method and human tables.

This can reduce the number of rows processed during the later joins. Payments tied for the latest date are retained.

The SQL query sorts the results by total amount in descending order. Basic relational algebra does not include an ORDER BY operator.

---

## Query 6: ACTIVE_HUMANS

### SQL Query

```sql
SELECT
    human_id,
    first_name,
    last_name,
    email,
    status
FROM human
WHERE status = 'ACTIVE'
ORDER BY first_name ASC;
```

### Original Relational Algebra

```text
π human_id, first_name, last_name, email, status
(
    σ status='ACTIVE'
    (
        human
    )
)
```

### Optimized Relational Algebra

```text
π human_id, first_name, last_name, email, status
(
    σ status='ACTIVE'
    (
        π human_id, first_name, last_name, email, status
        (
            human
        )
    )
)
```

### Optimization Explanation

The original expression filters active humans and then selects the required columns.

The optimized expression projects only the five required columns before filtering.

This can reduce the amount of unnecessary data processed.

Both expressions return the same records.

The SQL query sorts the results by first name in ascending order.

---

## Query 7: CONVERSATIONS

### SQL Query

```sql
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
```

### Original Relational Algebra

```text
π h.first_name, h.last_name, c.title,
  c.created_at, c.status
(
    human h
    ⋈ h.human_id=c.human_id
    conversation c
)
```

### Optimized Relational Algebra

```text
π h.first_name, h.last_name, c.title,
  c.created_at, c.status
(
    (π human_id, first_name, last_name (human)) h
    ⋈ h.human_id=c.human_id
    (π human_id, title, created_at, status
       (conversation)) c
)
```

### Optimization Explanation

The original expression joins the human and conversation tables before selecting the required columns.

The optimized expression projects only the necessary columns from both tables before joining them.

This reduces the amount of unnecessary data processed during the join.

Both expressions return the same records.

The SQL query sorts the results by creation date in descending order.

---

## Query 8: CONVERSATIONS_PER_HUMAN

### SQL Query

```sql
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
```

### Original Relational Algebra

```text
γ h.human_id, h.first_name, h.last_name;
  COUNT(c.conversation_id) → total_conversations
(
    human h
    ⟕ h.human_id=c.human_id
    conversation c
)
```

### Optimized Relational Algebra

```text
γ h.human_id, h.first_name, h.last_name;
  COUNT(c.conversation_id) → total_conversations
(
    (π human_id, first_name, last_name (human)) h
    ⟕ h.human_id=c.human_id
    (π conversation_id, human_id (conversation)) c
)
```

### Optimization Explanation

The original expression performs a left join between humans and conversations before grouping the results.

The optimized expression projects only the required columns before performing the join.

This reduces unnecessary data while keeping humans who have no conversations.

Both expressions calculate the number of conversations for each human.

The SQL query sorts the results by total conversations in descending order.

---

## Query 9: MULTIPLE_PROMPTS_PER_HUMAN

### SQL Query

```sql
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
```

### Original Relational Algebra

```text
PromptCounts =
γ human_id;
  COUNT(prompt_id) → count
(
    prompt
)

MultiplePrompts =
π human_id
(
    σ count>1
    (
        PromptCounts
    )
)

π h.first_name, h.last_name, h.email
(
    human h
    ⋉ h.human_id=MultiplePrompts.human_id
    MultiplePrompts
)
```

### Optimized Relational Algebra

```text
PromptCounts =
γ human_id;
  COUNT(prompt_id) → count
(
    π human_id, prompt_id
    (
        prompt
    )
)

MultiplePrompts =
π human_id
(
    σ count>1
    (
        PromptCounts
    )
)

π h.first_name, h.last_name, h.email
(
    (π human_id, first_name, last_name, email
       (human)) h
    ⋉ h.human_id=MultiplePrompts.human_id
    MultiplePrompts
)
```

### Optimization Explanation

The original expression counts prompts for each human and identifies those with more than one prompt.

The optimized expression first selects only the required columns from the prompt table before counting.

It also reduces the human table to the necessary columns before matching the results.

This reduces unnecessary data processing while returning the same humans.

The SQL query sorts the results by first name in ascending order.

---

## Query 10: LATEST_MESSAGE

### SQL Query

```sql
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
```

### Original Relational Algebra

```text
LatestDates =
γ conversation_id;
  MAX(sent_at) → latest_date
(
    message
)

π c.title, m.sender_type, m.message_text, m.sent_at
(
    σ m.sent_at=LatestDates.latest_date
    (
        (message m
        ⋈ m.conversation_id=c.conversation_id
        conversation c)
        ⋈ m.conversation_id=LatestDates.conversation_id
        LatestDates
    )
)
```

### Optimized Relational Algebra

```text
LatestDates =
γ conversation_id;
  MAX(sent_at) → latest_date
(
    π conversation_id, sent_at
    (
        message
    )
)

LatestMessages =
message m
⋈ m.conversation_id=LatestDates.conversation_id
  AND m.sent_at=LatestDates.latest_date
LatestDates

π c.title, m.sender_type, m.message_text, m.sent_at
(
    LatestMessages
    ⋈ m.conversation_id=c.conversation_id
    (π conversation_id, title (conversation)) c
)
```

### Optimization Explanation

The original expression joins messages with conversations and then identifies the latest message for each conversation.

The optimized expression first calculates the latest message date for each conversation.

It then matches those messages before joining with the conversation table.

This can reduce the number of records processed during the final join.

Both expressions return the latest messages, including multiple messages if they share the same latest timestamp.

The SQL query sorts the results by message date in descending order.

---

## Query 11: RESPONSES_ABOVE_AVERAGE_COST

### SQL Query

```sql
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
```

### Original Relational Algebra

```text
ResponseMessages =
response r
⋈ r.message_id=m.message_id
message m

OtherConversationAverage =
γ m.conversation_id;
  AVG(r2.cost) → average_cost
(
    ResponseMessages
    ⋈ m2.conversation_id<>m.conversation_id
    (response r2
     ⋈ r2.message_id=m2.message_id
     message m2)
)

π c.title, m.message_text,
  r.cost, r.response_time_ms
(
    σ r.cost>average_cost
    (
        ResponseMessages
        ⋈ OtherConversationAverage
        ⋈ m.conversation_id=c.conversation_id
        conversation c
    )
)
```

### Optimized Relational Algebra

```text
ResponseMessages =
π m.conversation_id, m.message_text,
  r.cost, r.response_time_ms
(
    response r
    ⋈ r.message_id=m.message_id
    message m
)

ConversationTotals =
γ conversation_id;
  SUM(cost) → total_cost,
  COUNT(cost) → cost_count
(
    ResponseMessages
)

AllTotals =
γ ;
  SUM(total_cost) → all_cost,
  SUM(cost_count) → all_count
(
    ConversationTotals
)

OtherAverage =
π conversation_id,
  (all_cost-total_cost) /
  (all_count-cost_count) → average_cost
(
    σ all_count>cost_count
    (
        ConversationTotals × AllTotals
    )
)

π c.title, m.message_text,
  r.cost, r.response_time_ms
(
    σ r.cost>average_cost
    (
        ResponseMessages
        ⋈ OtherAverage
        ⋈ conversation c
    )
)
```

### Optimization Explanation

The original expression compares each response with the average cost of responses from other conversations.

The optimized expression first calculates response totals and counts for each conversation.

It then uses the overall totals to calculate the average cost of responses outside each conversation.

This avoids repeatedly calculating the same average using a correlated subquery.

Both expressions return responses costing more than the average of other conversations.

The SQL sorts results by response cost in descending order.

---

## Query 12: PROVIDERS_RANKED

### SQL Query

```sql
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
```

### Original Relational Algebra

```text
ProviderUsage =
γ p.provider_id, p.name;
  COUNT(r.response_id) → successful_responses,
  COALESCE(SUM(r.cost),0) → total_cost,
  ROUND(AVG(r.response_time_ms),2) → avg_latency_ms
(
    σ r.status='SUCCESS'
    (
        provider p
        ⋈ model mo
        ⋈ message m
        ⋈ response r
    )
)

RankedProviders =
ω RANK() OVER
  (ORDER BY total_cost DESC) → cost_rank
(
    ProviderUsage
)

TotalCost =
γ ;
  SUM(total_cost) → overall_cost
(
    ProviderUsage
)

π provider, successful_responses,
  total_cost, avg_latency_ms, cost_rank,
  ROUND(100*total_cost/
  NULLIF(overall_cost,0),2) → percent_of_total_cost
(
    RankedProviders × TotalCost
)
```

### Optimized Relational Algebra

```text
SuccessfulResponses =
π message_id, response_id, cost,
  response_time_ms
(
    σ status='SUCCESS'
    (
        response
    )
)

ProviderUsage =
γ p.provider_id, p.name;
  COUNT(r.response_id) → successful_responses,
  COALESCE(SUM(r.cost),0) → total_cost,
  ROUND(AVG(r.response_time_ms),2) → avg_latency_ms
(
    (π provider_id, name (provider)) p
    ⋈ (π model_id, provider_id (model)) mo
    ⋈ (π message_id, model_id (message)) m
    ⋈ SuccessfulResponses r
)

RankedProviders =
ω RANK() OVER
  (ORDER BY total_cost DESC) → cost_rank
(
    ProviderUsage
)

TotalCost =
γ ;
  SUM(total_cost) → overall_cost
(
    ProviderUsage
)

π provider, successful_responses,
  total_cost, avg_latency_ms, cost_rank,
  ROUND(100*total_cost/
  NULLIF(overall_cost,0),2) → percent_of_total_cost
(
    RankedProviders × TotalCost
)
```

### Optimization Explanation

The original expression joins four tables before filtering successful responses.

The optimized expression filters successful responses first and projects only the required columns.

This reduces the data processed during the joins.

The grouping operation calculates response counts, total costs, and average latency.

The ranking and percentage calculations are performed after grouping.

Both expressions produce the same provider statistics.

---

## Query 13: HUMANS_WITH_SUCCESSFUL_PAYMENTS

### SQL Query

```sql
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
```

### Original Relational Algebra

```text
PaidHumans =
π pm.human_id
(
    σ p.status='PAID'
    (
        payment_method pm
        ⋈ pm.payment_method_id=p.payment_method_id
        payment p
    )
)

FailedHumans =
π pm.human_id
(
    σ p.status='FAILED'
    (
        payment_method pm
        ⋈ pm.payment_method_id=p.payment_method_id
        payment p
    )
)

π human_id, first_name, last_name
(
    (human ⋉ PaidHumans)
    ⋉̸ FailedHumans
)
```

### Optimized Relational Algebra

```text
PaidPayments =
π payment_method_id
(
    σ status='PAID'
    (
        payment
    )
)

FailedPayments =
π payment_method_id
(
    σ status='FAILED'
    (
        payment
    )
)

PaidHumans =
π human_id
(
    payment_method
    ⋈ PaidPayments
)

FailedHumans =
π human_id
(
    payment_method
    ⋈ FailedPayments
)

EligibleHumans =
PaidHumans − FailedHumans

π human_id, first_name, last_name
(
    human ⋉ EligibleHumans
)
```

### Optimization Explanation

The original expression checks whether each human has a paid payment and no failed payments.

The optimized expression first filters the payment table by status.

It then identifies humans with paid payments and removes humans with failed payments using set difference.

This reduces unnecessary comparisons.

Both expressions return humans who have at least one paid payment and no failed payments.

The SQL sorts the results by human ID.

---

## Query 14: CATEGORIES_ABOVE_AVERAGE_TOKENS

### SQL Query

```sql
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
```

### Original Relational Algebra

```text
PromptMetrics =
γ p.prompt_id, p.category_id;
  COUNT(pv.version_number) → versions,
  COALESCE(SUM(pv.token_count),0)
    → tokens_across_versions
(
    prompt p
    ⋈ p.prompt_id=pv.prompt_id
    prompt_version pv
)

OverallAverage =
γ ;
  AVG(tokens_across_versions) → overall_avg
(
    PromptMetrics
)

CategoryMetrics =
γ pc.category_id, pc.category_name;
  COUNT(*) → prompts,
  ROUND(AVG(versions),2) → avg_versions,
  AVG(tokens_across_versions) → raw_avg_tokens
(
    PromptMetrics pm
    ⋈ pm.category_id=pc.category_id
    prompt_category pc
)

π category_name, prompts, avg_versions,
  ROUND(raw_avg_tokens,2) → avg_version_tokens
(
    σ raw_avg_tokens>overall_avg
    (
        CategoryMetrics × OverallAverage
    )
)
```

### Optimized Relational Algebra

```text
PromptMetrics =
γ p.prompt_id, p.category_id;
  COUNT(pv.version_number) → versions,
  COALESCE(SUM(pv.token_count),0)
    → tokens_across_versions
(
    (π prompt_id, category_id (prompt)) p
    ⋈ p.prompt_id=pv.prompt_id
    (π prompt_id, version_number, token_count
       (prompt_version)) pv
)

OverallAverage =
γ ;
  AVG(tokens_across_versions) → overall_avg
(
    PromptMetrics
)

CategoryMetrics =
γ pc.category_id, pc.category_name;
  COUNT(*) → prompts,
  ROUND(AVG(versions),2) → avg_versions,
  AVG(tokens_across_versions) → raw_avg_tokens
(
    PromptMetrics pm
    ⋈ pm.category_id=pc.category_id
    (π category_id, category_name
       (prompt_category)) pc
)

π category_name, prompts, avg_versions,
  ROUND(raw_avg_tokens,2) → avg_version_tokens
(
    σ raw_avg_tokens>overall_avg
    (
        CategoryMetrics × OverallAverage
    )
)
```

### Optimization Explanation

The original expression joins prompts with their versions and calculates token totals.

It then groups the results by category and compares each category's average with the overall average.

The optimized expression projects only the required columns before joining the tables.

This reduces unnecessary data processing during grouping and aggregation.

Both expressions return categories whose average token count is above the overall average.

The SQL sorts results by average version tokens in descending order.

---

## Query 15: MODEL_PERFORMANCE

### SQL Query

```sql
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
```

### Original Relational Algebra

```text
ModelPerformance =
γ mo.model_id, mo.provider_id, mo.name;
  COUNT(*) → responses,
  AVG(r.response_time_ms) → avg_latency_ms,
  AVG(r.cost) → avg_cost
(
    σ r.status='SUCCESS'
    (
        model mo
        ⋈ message m
        ⋈ response r
    )
)

ProviderPerformance =
ModelPerformance mp
⋈ mp.provider_id=p.provider_id
provider p

RankedPerformance =
ω AVG(mp.avg_latency_ms) OVER
    (PARTITION BY mp.provider_id)
    → provider_avg,
  ROW_NUMBER() OVER
    (PARTITION BY mp.provider_id
     ORDER BY mp.avg_latency_ms, mp.model_id)
    → speed_position
(
    ProviderPerformance
)

π p.name, mp.model_name, mp.responses,
  ROUND(mp.avg_latency_ms,2) → avg_latency_ms,
  ROUND(provider_avg,2) → provider_model_avg_latency,
  speed_position
(
    RankedPerformance
)
```

### Optimized Relational Algebra

```text
SuccessfulResponses =
π message_id, response_time_ms, cost
(
    σ status='SUCCESS'
    (
        response
    )
)

ModelPerformance =
γ mo.model_id, mo.provider_id, mo.name;
  COUNT(*) → responses,
  AVG(r.response_time_ms) → avg_latency_ms,
  AVG(r.cost) → avg_cost
(
    (π model_id, provider_id, name (model)) mo
    ⋈ (π message_id, model_id (message)) m
    ⋈ SuccessfulResponses r
)

ProviderPerformance =
ModelPerformance mp
⋈ mp.provider_id=p.provider_id
(π provider_id, name (provider)) p

RankedPerformance =
ω AVG(mp.avg_latency_ms) OVER
    (PARTITION BY mp.provider_id)
    → provider_avg,
  ROW_NUMBER() OVER
    (PARTITION BY mp.provider_id
     ORDER BY mp.avg_latency_ms, mp.model_id)
    → speed_position
(
    ProviderPerformance
)

π p.name, mp.model_name, mp.responses,
  ROUND(mp.avg_latency_ms,2) → avg_latency_ms,
  ROUND(provider_avg,2) → provider_model_avg_latency,
  speed_position
(
    RankedPerformance
)
```

### Optimization Explanation

The original expression joins models, messages, and responses before filtering successful responses.

The optimized expression filters successful responses first and projects only the necessary columns.

This reduces the amount of data processed during the joins.

The grouping operation calculates response counts and average latency for each model.

The window operations then calculate provider averages and model speed positions.

Both expressions return the same model performance information.

---

## Query 16: HUMANS_WITH_ACTIVE_PROMPTS

### SQL Query

```sql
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
```

### Original Relational Algebra

```text
ActivePromptHumans =
π human_id
(
    σ status='ACTIVE'
    (
        prompt
    )
)

JoinedData =
σ m.sender_type='AI'
  AND r.status='SUCCESS'
(
    human h
    ⋈ h.human_id=c.human_id conversation c
    ⋈ c.conversation_id=m.conversation_id message m
    ⋈ m.message_id=r.message_id response r
)

Results =
γ h.human_id, h.first_name, h.last_name;
  COUNT(DISTINCT c.conversation_id)
    → conversations_with_success,
  COUNT(DISTINCT r.response_id)
    → successful_responses,
  ROUND(SUM(r.cost),6) → total_ai_cost
(
    JoinedData
    ⋉ h.human_id=ActivePromptHumans.human_id
    ActivePromptHumans
)

σ successful_responses>=1
(
    Results
)
```

### Optimized Relational Algebra

```text
ActivePromptHumans =
π human_id
(
    σ status='ACTIVE'
    (
        prompt
    )
)

AIMessages =
π message_id, conversation_id
(
    σ sender_type='AI'
    (
        message
    )
)

SuccessfulResponses =
π response_id, message_id, cost
(
    σ status='SUCCESS'
    (
        response
    )
)

Results =
γ h.human_id, h.first_name, h.last_name;
  COUNT(DISTINCT c.conversation_id)
    → conversations_with_success,
  COUNT(DISTINCT r.response_id)
    → successful_responses,
  ROUND(SUM(r.cost),6) → total_ai_cost
(
    (π human_id, first_name, last_name (human)) h
    ⋉ ActivePromptHumans
    ⋈ (π conversation_id, human_id (conversation)) c
    ⋈ AIMessages m
    ⋈ SuccessfulResponses r
)

σ successful_responses>=1
(
    Results
)
```

### Optimization Explanation

The original expression joins four tables before filtering AI messages, successful responses, and humans with active prompts.

The optimized expression applies these filters before performing the joins.

It also projects only the required columns.

This reduces the number of rows and columns processed.

Both expressions calculate the same conversation counts, successful response counts, and total AI costs.

The SQL sorts results by total AI cost in descending order.

---

## Query 17: UNUSED_MODELS

### SQL Query

```sql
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
```

### Original Relational Algebra

```text
UsedModels =
π model_id
(
    message
)

NonArchivedModels =
π m.model_id
(
    σ c.status<>'ARCHIVED'
    (
        message m
        ⋈ m.conversation_id=c.conversation_id
        conversation c
    )
)

Unused =
π model_id, name
(
    model
    ⋉̸ UsedModels
)

ArchivedOnly =
π model_id, name
(
    (model ⋉ UsedModels)
    ⋉̸ NonArchivedModels
)

Result =
(π model_id, name→model_name,
   'UNUSED'→usage_class (Unused))
⊎
(π model_id, name→model_name,
   'ARCHIVED_ONLY'→usage_class (ArchivedOnly))
```

### Optimized Relational Algebra

```text
UsedModels =
π model_id
(
    message
)

NonArchivedConversations =
π conversation_id
(
    σ status<>'ARCHIVED'
    (
        conversation
    )
)

NonArchivedModels =
π model_id
(
    message
    ⋉ NonArchivedConversations
)

UnusedIDs =
π model_id (model) − UsedModels

ArchivedOnlyIDs =
UsedModels − NonArchivedModels

Unused =
π model_id, name
(
    model ⋉ UnusedIDs
)

ArchivedOnly =
π model_id, name
(
    model ⋉ ArchivedOnlyIDs
)

Result =
(π model_id, name→model_name,
   'UNUSED'→usage_class (Unused))
⊎
(π model_id, name→model_name,
   'ARCHIVED_ONLY'→usage_class (ArchivedOnly))
```

### Optimization Explanation

The original expression uses EXISTS and NOT EXISTS to identify unused models and models used only in archived conversations.

The optimized expression first identifies used models and models appearing in non-archived conversations.

It then uses set difference to determine the two categories.

This reduces repeated existence checks.

Both expressions return the same classifications.

UNION ALL combines the results without removing duplicates.

The SQL sorts results by model ID.

---

## Query 18: REVENUE_AND_USAGE_PER_HUMAN

### SQL Query

```sql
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
```

### Original Relational Algebra

```text
PaymentsByUser =
γ pm.human_id;
  COUNT(*) → paid_transactions,
  SUM(p.amount) → paid_amount
(
    σ p.status='PAID'
    (
        payment_method pm
        ⋈ pm.payment_method_id=p.payment_method_id
        payment p
    )
)

UsageByUser =
γ c.human_id;
  COUNT(DISTINCT c.conversation_id) → conversations,
  COUNT(r.response_id) → responses,
  COALESCE(SUM(r.cost),0) → api_cost
(
    (conversation c
     ⟕ c.conversation_id=m.conversation_id
     message m)
    ⟕ m.message_id=r.message_id
      AND r.status='SUCCESS'
    response r
)

Combined =
(human h
 ⟕ h.human_id=pay.human_id PaymentsByUser pay)
⟕ h.human_id=u.human_id UsageByUser u

π h.human_id, h.first_name, h.last_name,
  COALESCE(paid_transactions,0),
  COALESCE(paid_amount,0),
  COALESCE(conversations,0),
  COALESCE(responses,0),
  COALESCE(api_cost,0)
(
    σ COALESCE(paid_transactions,0)>0
      OR COALESCE(responses,0)>0
    (
        Combined
    )
)
```

### Optimized Relational Algebra

```text
PaidPayments =
π payment_method_id, amount
(
    σ status='PAID'
    (
        payment
    )
)

PaymentsByUser =
γ human_id;
  COUNT(*) → paid_transactions,
  SUM(amount) → paid_amount
(
    (π payment_method_id, human_id
       (payment_method))
    ⋈ PaidPayments
)

SuccessfulResponses =
π response_id, message_id, cost
(
    σ status='SUCCESS'
    (
        response
    )
)

UsageByUser =
γ c.human_id;
  COUNT(DISTINCT c.conversation_id) → conversations,
  COUNT(r.response_id) → responses,
  COALESCE(SUM(r.cost),0) → api_cost
(
    (π conversation_id, human_id (conversation)) c
    ⟕ (π message_id, conversation_id (message)) m
    ⟕ SuccessfulResponses r
)

Combined =
((π human_id, first_name, last_name (human)) h
 ⟕ PaymentsByUser pay)
⟕ UsageByUser u

π human_id, first_name, last_name,
  COALESCE(paid_transactions,0),
  COALESCE(paid_amount,0),
  COALESCE(conversations,0),
  COALESCE(responses,0),
  COALESCE(api_cost,0)
(
    σ COALESCE(paid_transactions,0)>0
      OR COALESCE(responses,0)>0
    (
        Combined
    )
)
```

### Optimization Explanation

The original expression calculates payment totals and usage statistics before joining them with humans.

The optimized expression filters paid payments and successful responses early.

It also projects only the required columns before joining.

This reduces unnecessary data processing.

The left joins preserve humans with payment or usage information even if the other information is missing.

Both expressions calculate the same revenue and usage statistics.

The SQL sorts results by paid amount in descending order, followed by human ID.

---

## Query 19: CONVERSATION_COST

### SQL Query

```sql
SELECT
    title,
    conversationCost(conversation_id) AS cost

FROM conversation

ORDER BY
    cost DESC;
```

### Original Relational Algebra

```text
π title,
  conversationCost(conversation_id) → cost
(
    conversation
)
```

### Optimized Relational Algebra

```text
π title,
  conversationCost(conversation_id) → cost
(
    π conversation_id, title
    (
        conversation
    )
)
```

### Optimization Explanation

The original expression reads the conversation table and calculates the cost for each conversation using the conversationCost function.

The optimized expression first projects only the conversation ID and title.

This removes unnecessary columns before applying the function.

Both expressions calculate the same conversation costs.

The SQL sorts the results by cost in descending order.

---

## Query 20: CHECK_CC_STATUS

### SQL Query

```sql
SELECT
    payment_type,
    last_four_digits,
    expiry_date,
    checkCCStatus(expiry_date) AS card_status

FROM payment_method;
```

### Original Relational Algebra

```text
π payment_type, last_four_digits,
  expiry_date,
  checkCCStatus(expiry_date) → card_status
(
    payment_method
)
```

### Optimized Relational Algebra

```text
π payment_type, last_four_digits,
  expiry_date,
  checkCCStatus(expiry_date) → card_status
(
    π payment_type, last_four_digits, expiry_date
    (
        payment_method
    )
)
```

### Optimization Explanation

The original expression reads the payment method table and checks the card status using the checkCCStatus function.

The optimized expression first selects only the columns needed for the output and function.

This reduces unnecessary attributes processed.

Both expressions return the same payment method details and card statuses.

---

## Query 21: TOTAL_TOKENS_PER_SECOND

### SQL Query

```sql
SELECT
    mo.name AS model,
    r.tokens_received,
    r.response_time_ms,
    totalTokensPerSecond(
        r.tokens_received,
        r.response_time_ms
    ) AS tokens_per_second

FROM response r JOIN message m
    ON r.message_id = m.message_id

JOIN model mo
    ON m.model_id = mo.model_id

ORDER BY
    tokens_per_second DESC;
```

### Original Relational Algebra

```text
π mo.name, r.tokens_received,
  r.response_time_ms,
  totalTokensPerSecond(
    r.tokens_received,
    r.response_time_ms
  ) → tokens_per_second
(
    (response r
     ⋈ r.message_id=m.message_id
     message m)
    ⋈ m.model_id=mo.model_id
    model mo
)
```

### Optimized Relational Algebra

```text
π mo.name, r.tokens_received,
  r.response_time_ms,
  totalTokensPerSecond(
    r.tokens_received,
    r.response_time_ms
  ) → tokens_per_second
(
    (π message_id, tokens_received,
       response_time_ms (response)) r
    ⋈ r.message_id=m.message_id
    (π message_id, model_id (message)) m
    ⋈ m.model_id=mo.model_id
    (π model_id, name (model)) mo
)
```

### Optimization Explanation

The original expression joins the response, message, and model tables before calculating tokens per second.

The optimized expression projects only the necessary columns from each table before joining.

This reduces unnecessary data processed during the joins.

The totalTokensPerSecond function then calculates the response speed.

Both expressions return the same results.

The SQL sorts results by tokens per second in descending order.

---



