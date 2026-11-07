
USE ai_prompt_model_db;

-- 1. Active users and their email addresses

SELECT
    human_id,
    first_name,
    last_name,
    email,
    status
FROM human
WHERE status = 'ACTIVE'
ORDER BY first_name ASC;


-- 2. Conversations created by each user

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


-- 3. Number of conversations per user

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


-- 4. Users who have created more than one prompt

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


-- 5. Most recent message in each conversation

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


-- 6. AI responses costing more than the average response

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

