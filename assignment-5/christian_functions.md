## FUNCTIONS
---

### 1. Total cost for a single conversation
To calculate the cost of a conversation

```sql
DELIMITER //

CREATE FUNCTION conversationCost (p_conversation_id INT)
RETURNS DECIMAL(10,6)
NOT DETERMINISTIC
READS SQL DATA

BEGIN
    DECLARE v_total DECIMAL(10,6);
    SET v_total = (
        SELECT 
            SUM(r.cost)

        FROM message AS m

        JOIN response AS r
            ON r.message_id = m.message_id
        
        WHERE m.conversation_id = p_conversation_id
    );

RETURN IF (v_total IS NULL, 0, v_total);

END //
DELIMITER ;
```


### 2. Status of a credit card 
To check whether a stored card is expired, valid, or not known

```sql
DELIMITER //

CREATE FUNCTION checkCCStatus (p_expiry_date DATE)
RETURNS VARCHAR(10)
NOT DETERMINISTIC
NO SQL

BEGIN
    RETURN IF (
        p_expiry_date is NULL, 
        'Unknown',
        IF (
            p_expiry_date < CURDATE(),
            'Expired',
            'Valid')
    );

END //
DELIMITER ;
```


### 3. How fast a model answers
To calculate how fast a model answers using tokens per second

```sql
DELIMITER //

CREATE FUNCTION totalTokensPerSecond(p_tokens INT, p_time INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
NO SQL

BEGIN
    RETURN IF(
        p_time IS NULL 
        OR p_time <= 0,
        NULL,
        ROUND(p_tokens / (p_time/1000), 2)
    );

END //
DELIMITER ;
```


---
Confirmation for all functions inserted

![alt text](references/functions.png)


---
Using functions with data: 

### 1. Using conversationCost
```sql
SELECT 
    title, 
    conversationCost(conversation_id) AS cost

FROM conversation

ORDER BY 
    cost DESC;
```

![alt text](references/costConversation.png)


### 2. Using checkCCStatus
```sql
SELECT 
    payment_type, 
    last_four_digits, 
    expiry_date,
    checkCCStatus(expiry_date) AS card_status

FROM payment_method;
```

![alt text](references/checkCCStatus.png)


### 3. Using totalTokensPerSecond
```sql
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
```

![alt text](references/totalTokensPerSecond.png)