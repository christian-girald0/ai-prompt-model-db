## Procedures
---

### 1. Report for an user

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
    
    ORDER BY
        c.created_at;

END //
DELIMITER ;

CALL getHumanReport(1); -- Report for human_id 1
```

![alt text](references/human_report.png)


### 2. Removing expired cards on file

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

![alt text](references/remove_expired_cards.png)


### 3. Archive old conversations

```sql
DELIMITER //

CREATE PROCEDURE archiveConversation(IN p_date DATETIME, OUT p_archived INT)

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

![alt text](references/archived_conversations.png)