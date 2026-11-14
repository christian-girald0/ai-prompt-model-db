USE ai_prompt_model_db;


-- 1. Conversation cost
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


-- 2. CC status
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


-- 3. Total tokens per second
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