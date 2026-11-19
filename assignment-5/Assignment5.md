
# ***Assignment 5: Advanced Queries & Demonstration***

------

## **Group 31: AI Prompt & Model Management System**


Christian Giraldo - 169110771  
Sehaj Grewal - 169091023


CP363: Database I  
Professor: Haytham Qushtom


Wilfrid Laurier University  
November 15, 2026


---
Assignment 5 was a continuation of our work with the AI Prompt & Model Management System database that we developed in Assignments 1-4. In this assignment, we wrote seven complex SQL queries utilizing a variety of advanced features including joins, subqueries, Common Table Expressions (CTEs), aggregations, Set Operations and Window Functions. We then used EXPLAIN to analyze the performance of five of our queries. After analyzing the performance, we implemented indexes for those five queries in order to compare the execution plans before and after optimization. Lastly, we implemented three Views, three Stored Procedures, and three Functions to allow for further manipulation of the data within our database.
---

## Advanced Queries


#### 1. Ranking AI providers by successful response costs:

```SQL
USE ai_prompt_model_db;

WITH provider_usage AS (
    SELECT
        p.provider_id,
        p.name AS provider,
        COUNT(r.response_id) AS successful_responses,
        COALESCE(SUM(r.cost), 0) AS total_cost,
        ROUND(AVG(r.response_time_ms), 2) AS avg_latency_ms
    FROM provider AS p
    INNER JOIN model AS mo
        ON mo.provider_id = p.provider_id
    INNER JOIN message AS m
        ON m.model_id = mo.model_id
    INNER JOIN response AS r
        ON r.message_id = m.message_id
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
![Query 1 Results](references/Q1_result.png)


#### 2. Users with successful payments and no failed payments:

```SQL
USE ai_prompt_model_db;

SELECT
    h.human_id,
    h.first_name,
    h.last_name,
    h.email
FROM human AS h
WHERE EXISTS (
    SELECT 1
    FROM payment_method AS pm
    INNER JOIN payment AS p
        ON pm.payment_method_id = p.payment_method_id
    WHERE pm.human_id = h.human_id
      AND p.status = 'PAID'
)
AND NOT EXISTS (
    SELECT 1
    FROM payment_method AS pm
    INNER JOIN payment AS p
        ON pm.payment_method_id = p.payment_method_id
    WHERE pm.human_id = h.human_id
      AND p.status = 'FAILED'
)
ORDER BY h.first_name, h.last_name;
```
![Query 2 Results](references/Q2_result.png)


#### 3. Prompt categories with above-average token usage:

```SQL
USE ai_prompt_model_db;

WITH prompt_metrics AS (
    SELECT
        pc.category_id,
        pc.category_name,
        COUNT(DISTINCT p.prompt_id) AS total_prompts,
        COUNT(pv.version_number) AS total_versions,
        ROUND(AVG(pv.token_count), 2) AS avg_tokens
    FROM prompt_category AS pc
    INNER JOIN prompt AS p
        ON pc.category_id = p.category_id
    INNER JOIN prompt_version AS pv
        ON p.prompt_id = pv.prompt_id
    GROUP BY pc.category_id, pc.category_name
)
SELECT
    category_name,
    total_prompts,
    total_versions,
    avg_tokens
FROM prompt_metrics
WHERE avg_tokens > (
    SELECT AVG(token_count)
    FROM prompt_version
)
ORDER BY avg_tokens DESC;
```
![Query 3 Results](references/Q3_result.png)


#### 4. Ranking AI models by average response time within each provider:

```SQL
USE ai_prompt_model_db;

WITH model_performance AS (
    SELECT
        p.name AS provider,
        mo.name AS model,
        COUNT(r.response_id) AS total_responses,
        ROUND(AVG(r.response_time_ms), 2) AS avg_response_time_ms,
        ROUND(SUM(r.cost), 6) AS total_cost
    FROM provider AS p
    INNER JOIN model AS mo
        ON p.provider_id = mo.provider_id
    INNER JOIN message AS m
        ON mo.model_id = m.model_id
    INNER JOIN response AS r
        ON m.message_id = r.message_id
    WHERE r.status = 'SUCCESS'
    GROUP BY p.provider_id, p.name, mo.model_id, mo.name
)
SELECT
    provider,
    model,
    total_responses,
    avg_response_time_ms,
    total_cost,
    ROW_NUMBER() OVER (
        PARTITION BY provider
        ORDER BY avg_response_time_ms ASC
    ) AS speed_rank
FROM model_performance
ORDER BY provider, speed_rank;
```
![Query 4 Results](references/Q4_result.png)


#### 5. Active users with saved prompts and successful AI responses:

```SQL

USE ai_prompt_model_db;

SELECT
    h.human_id,
    h.first_name,
    h.last_name,
    (SELECT COUNT(*)
     FROM prompt AS p
     WHERE p.human_id = h.human_id
       AND p.status = 'ACTIVE') AS active_prompts,
    COUNT(DISTINCT r.response_id) AS successful_responses,
    ROUND(SUM(r.cost), 6) AS total_ai_cost
FROM human AS h
INNER JOIN conversation AS c
    ON h.human_id = c.human_id
INNER JOIN message AS m
    ON c.conversation_id = m.conversation_id
INNER JOIN response AS r
    ON m.message_id = r.message_id
WHERE h.status = 'ACTIVE'
    AND r.status = 'SUCCESS'
    AND EXISTS (
        SELECT 1
        FROM prompt AS p2
        WHERE p2.human_id = h.human_id
          AND p2.status = 'ACTIVE'
    )
GROUP BY
    h.human_id,
    h.first_name,
    h.last_name
HAVING COUNT(DISTINCT r.response_id) > 0
ORDER BY total_ai_cost DESC;

```
![Query 5 Results](references/Q5_result.png)


#### 6. Models that are unused or only used in archived conversations:

```SQL
USE ai_prompt_model_db;

SELECT
    mo.model_id,
    mo.name AS model_name,
    'UNUSED' AS usage_class
FROM model AS mo
WHERE NOT EXISTS (
    SELECT 1
    FROM message AS m
    WHERE m.model_id = mo.model_id
)

UNION ALL

SELECT
    mo.model_id,
    mo.name AS model_name,
    'ARCHIVED_ONLY' AS usage_class
FROM model AS mo
WHERE EXISTS (
    SELECT 1
    FROM message AS m
    WHERE m.model_id = mo.model_id
)
AND NOT EXISTS (
    SELECT 1
    FROM message AS m
    INNER JOIN conversation AS c
        ON c.conversation_id = m.conversation_id
    WHERE m.model_id = mo.model_id
        AND c.status <> 'ARCHIVED'
)

ORDER BY model_id;
```
![Query 6 Results](references/Q6_result.png)


#### 7. Total payments and AI usage per user:

```SQL
USE ai_prompt_model_db;

WITH payments_by_user AS (
    SELECT
        pm.human_id,
        COUNT(*) AS paid_transactions,
        SUM(p.amount) AS paid_amount
    FROM payment_method AS pm
    INNER JOIN payment AS p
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
    FROM conversation AS c
    LEFT JOIN message AS m
        ON m.conversation_id = c.conversation_id
    LEFT JOIN response AS r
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
FROM human AS h
LEFT JOIN payments_by_user AS pay
    ON pay.human_id = h.human_id
LEFT JOIN usage_by_user AS u
    ON u.human_id = h.human_id
WHERE COALESCE(pay.paid_transactions, 0) > 0
    OR COALESCE(u.responses, 0) > 0
ORDER BY paid_amount DESC, h.human_id;
```
![Query 7 Results](references/Q7_result.png)

---


## Query Optimization Using EXPLAIN

We used EXPLAIN to analyze five of our advanced SQL queries. We compared the execution plans before and after adding indexes to see whether MySQL changed how it accessed the tables.

---

#### 1. Query 1 - Provider Cost Ranking:

**Before Optimization:**

![Query 1 Before Optimization](references/Q1_explain_before.png)

Before the index was created, MySQL did a full table scan of the response table to locate all successful responses. Additionally, MySQL utilized its primary key lookup feature to associate the data from the additional tables. The sorting and temporary tables were required in order to determine rankings.

**Optimization Applied:**

```SQL
CREATE INDEX idx_response_status
ON response(status);
```

**After Optimization:**

![Query 1 After Optimization](references/Q1_explain_after.png)

In after creating the index, MySQL used idx_response_status to determine which responses were successful rather than having to scan the entire table. However, sorting and temporary tables were still required. Because the dataset was small, it could not be confirmed that there would be a faster execution time

---

#### 2. Query 2 - Users with Successful Payments:

**Before Optimization:**

![Query 2 Before Optimization](references/Q2_explain_before.png)

MySQL searched the payment table for completed payments. It made use of the existing index in order to create a relationship between the payment_method and human tables.

**Optimization Applied:**

```SQL
CREATE INDEX idx_payment_status
ON payment(status);
```

**After Optimization:**

![Query 2 After Optimization](references/Q2_explain_after.png)

MySQL used the existing foreign key index(s) rather than the newly created status index. The estimated cost of the execution plan went up by almost double (from 10.4 to 20.2), therefore the new index did not provide any benefit to the estimated execution plan.

---

#### 3. Query 3 - Prompt Categories with Above-Average Token Usage:

**Before Optimization:**

![Query 3 Before Optimization](references/Q3_explain_before.png)

MySQL created a temporary table to compute the averages in the common table expression. In addition to creating a temporary table, MySQL utilized primary key lookups to retrieve prompt_version data, and sorted the resulting output.

**Optimization Applied:**

```SQL
CREATE INDEX idx_prompt_version_prompt_tokens
ON prompt_version(prompt_id, token_count);
```

**After Optimization:**

![Query 3 After Optimization](references/Q3_explain_after.png)

The estimated join cost dropped from about 10.9 to around 4.9. MySQL, however, continued to utilize the primary key rather than the newly created composite index. Furthermore, MySQL was still required to create temporary tables and perform sorting operations.

---

#### 4. Query 4 - Model Performance Ranking:

**Before Optimization:**

![Query 4 Before Optimization](references/Q4_explain_before.png)
MySQL completed a scan on the response table to utilize primary key lookups for joining all of the other tables. Additionally, it required the use of temporary tables and sorting in order to produce the ranking of models
**Optimization Applied:**

We reused the `idx_response_status` index created for Query 1.

**After Optimization:**

![Query 4 After Optimization](references/Q4_explain_after.png)

MySQL used the status index to find all rows that were returned successfully. However, the estimated join cost of finding those rows went up from about 4.0 to 18.9. In addition, the sort order was still needed to rank the results, which meant that the status index didn't result in any performance improvements.

---

#### 5. Query 5 - Active Users with Successful AI Responses:

**Before Optimization:**

![Query 5 Before Optimization](references/Q5_explain_before.png)

MySQL searched through the 'response' table using its primary key and foreign key index to join tables, group records and sort the data to produce the final result.

**Optimization Applied:**

We reused the `idx_response_status` index created for Query 1.

**After Optimization:**

![Query 5 After Optimization](references/Q5_explain_after.png)

The change to the join order in MySQL and use of existing indexes over the newly created status index resulted in an increase in the estimated cost for the join. Therefore, there has been no demonstration of improved performance.
---
Overall, the indexes changed how the query was executed in many cases; however, they didn't always decrease the estimated cost. Since our database has very few records, MySQL would frequently use either a table scan or an already existing index. This comparison is based on estimates of execution time from EXPLAIN, not the actual execution time.

---

---

## Advanced Views

### 1. Prompt Overview

This view displays information about each prompt, including its title, creator, category, number of versions, and most recent edit date.

```sql
CREATE VIEW prompt_overview AS (
    SELECT
        prompt.title AS prompt_title,
        human.first_name AS human,
        (SELECT category_name
         FROM prompt_category
         WHERE category_id = prompt.category_id) AS prompt_category,
        (SELECT COUNT(*)
         FROM prompt_version
         WHERE prompt_id = prompt.prompt_id) AS number_of_versions,
        (SELECT MAX(created_at)
         FROM prompt_version
         WHERE prompt_id = prompt.prompt_id) AS last_edited_on
    FROM prompt
    JOIN human
        ON prompt.human_id = human.human_id
);
```

![Prompt Overview Results](references/prompt_overview.png)

### 2. Usage Overview

This view summarizes user activity, including conversations, tokens sent and received, total costs, and average cost per conversation.

```sql
CREATE VIEW usage_overview AS (
    SELECT
        first_name,
        COUNT(*) AS number_of_conversations,
        SUM(tokens_sent) AS total_tokens_sent,
        SUM(tokens_received) AS total_tokens_received,
        SUM(cost) AS total_cost,
        ROUND(AVG(cost), 6) AS average_cost_per_conversation
    FROM (
        SELECT
            h.human_id,
            h.first_name,
            c.conversation_id,
            SUM(m.tokens_sent) AS tokens_sent,
            SUM(r.tokens_received) AS tokens_received,
            SUM(r.cost) AS cost
        FROM human AS h
        JOIN conversation AS c
            ON c.human_id = h.human_id
        JOIN message AS m
            ON m.conversation_id = c.conversation_id
        LEFT JOIN response AS r
            ON r.message_id = m.message_id
        GROUP BY
            h.human_id,
            h.first_name,
            c.conversation_id
    ) AS t
    GROUP BY human_id, first_name
);
```

![Usage Overview Results](references/usage_overview.png)

### 3. Active Models Not Used

This view identifies active AI models that have not been used in any messages.

```sql
CREATE VIEW active_models_not_used AS (
    SELECT
        p.name AS provider,
        m.name AS model,
        m.released_on AS released_on,
        m.output_price_per_million_tokens AS output_price_per_million_tokens
    FROM model AS m
    JOIN provider AS p
        ON p.provider_id = m.provider_id
    WHERE m.status = 'ACTIVE'
        AND m.model_id NOT IN (
            SELECT model_id
            FROM message
            WHERE model_id IS NOT NULL
        )
);
```

![Active Models Not Used Results](references/active_models_not_used.png)

**Confirmation of Created Views:**

![All Views](references/all_views.png)

---

## Stored Functions

### 1. Conversation Cost

This function calculates the total cost of AI responses within a specified conversation.

```sql
DELIMITER //

CREATE FUNCTION conversationCost (p_conversation_id INT)
RETURNS DECIMAL(10,6)
NOT DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_total DECIMAL(10,6);

    SET v_total = (
        SELECT SUM(r.cost)
        FROM message AS m
        JOIN response AS r
            ON r.message_id = m.message_id
        WHERE m.conversation_id = p_conversation_id
    );

    RETURN IF(v_total IS NULL, 0, v_total);
END //

DELIMITER ;
```

### 2. Credit Card Status

This function checks whether a credit card is valid, expired, or has an unknown expiry date.

```sql
DELIMITER //

CREATE FUNCTION checkCCStatus (p_expiry_date DATE)
RETURNS VARCHAR(10)
NOT DETERMINISTIC
NO SQL
BEGIN
    RETURN IF(
        p_expiry_date IS NULL,
        'Unknown',
        IF(
            p_expiry_date < CURDATE(),
            'Expired',
            'Valid'
        )
    );
END //

DELIMITER ;
```

### 3. Tokens Per Second

This function calculates a model's response speed using its token count and response time.

```sql
DELIMITER //

CREATE FUNCTION totalTokensPerSecond(p_tokens INT, p_time INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
NO SQL
BEGIN
    RETURN IF(
        p_time IS NULL OR p_time <= 0,
        NULL,
        ROUND(p_tokens / (p_time / 1000), 2)
    );
END //

DELIMITER ;
```

**Confirmation of Created Functions:**

![Created Functions](references/functions.png)

### Function Demonstrations

#### 1. Using conversationCost

```sql
SELECT
    title,
    conversationCost(conversation_id) AS cost
FROM conversation
ORDER BY cost DESC;
```

![Conversation Cost Results](references/costConversation.png)

#### 2. Using checkCCStatus

```sql
SELECT
    payment_type,
    last_four_digits,
    expiry_date,
    checkCCStatus(expiry_date) AS card_status
FROM payment_method;
```

![Credit Card Status Results](references/checkCCStatus.png)

#### 3. Using totalTokensPerSecond

```sql
SELECT
    mo.name AS model,
    r.tokens_received,
    r.response_time_ms,
    totalTokensPerSecond(
        r.tokens_received,
        r.response_time_ms
    ) AS tokens_per_second
FROM response r
JOIN message m
    ON r.message_id = m.message_id
JOIN model mo
    ON m.model_id = mo.model_id
ORDER BY tokens_per_second DESC;
```

![Tokens Per Second Results](references/totalTokensPerSecond.png)

---


## Stored Procedures

### 1. Human Report

This procedure generates a report of a user's conversations, including their status, creation dates, message counts, and costs.

```sql
DELIMITER //

CREATE PROCEDURE getHumanReport(IN p_human_id INT)
BEGIN
    SELECT
        c.title AS title,
        c.status AS status,
        c.created_at AS created_at,
        COUNT(m.message_id) AS total_messages,
        conversationCost(c.conversation_id) AS cost
    FROM conversation AS c
    LEFT JOIN message AS m
        ON m.conversation_id = c.conversation_id
    WHERE c.human_id = p_human_id
    GROUP BY
        c.conversation_id,
        c.title,
        c.status,
        c.created_at
    ORDER BY c.created_at;
END //

DELIMITER ;

CALL getHumanReport(1);
```

![Human Report Results](references/human_report.png)

### 2. Remove Expired Cards

This procedure removes the default payment method designation from expired credit cards and reports how many records were updated.

```sql
DELIMITER //

CREATE PROCEDURE removeExpiredCards(OUT p_cleaned INT)
BEGIN
    UPDATE payment_method
    SET is_default = FALSE
    WHERE is_default = TRUE
        AND checkCCStatus(expiry_date) = 'Expired';

    SET p_cleaned = ROW_COUNT();
END //

DELIMITER ;

CALL removeExpiredCards(@cleaned);
SELECT @cleaned AS cleaned_cards;
```

![Remove Expired Cards Results](references/remove_expired_cards.png)

### 3. Archive Old Conversations

This procedure archives active conversations that are not marked as favourites and were last updated before a specified date.

```sql
DELIMITER //

CREATE PROCEDURE archiveConversation(
    IN p_date DATETIME,
    OUT p_archived INT
)
BEGIN
    IF p_date IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid date';
    END IF;

    UPDATE conversation
    SET status = 'ARCHIVED'
    WHERE status = 'ACTIVE'
        AND is_favourite = FALSE
        AND last_updated < p_date;

    SET p_archived = ROW_COUNT();
END //

DELIMITER ;

CALL archiveConversation('2026-09-30 00:00:00', @archived);
SELECT @archived AS archived_conversations;
```

![Archived Conversations Results](references/archived_conversations.png)

---

## Group Contributions

**Sehaj Grewal:** Developed seven advanced SQL queries incorporating joins, subqueries, CTEs, aggregations, set operations, and window functions. Analyzed five queries using EXPLAIN and compared execution plans before and after index creation.

**Christian Giraldo:** Developed and documented three advanced views, three stored functions, and three stored procedures. Included SQL demonstrations and screenshots of the results.

---





