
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


