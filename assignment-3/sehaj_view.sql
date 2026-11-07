
USE ai_prompt_model_db;

CREATE VIEW user_conversation_summary AS
    SELECT
        h.first_name AS first_name,
        h.last_name AS last_name,
        COUNT(c.conversation_id) AS total_conversations,
        SUM(CASE WHEN c.status = 'ACTIVE' THEN 1 ELSE 0 END) AS active_conversations,
        SUM(CASE WHEN c.is_favourite = TRUE THEN 1 ELSE 0 END) AS favourite_conversations

    FROM human AS h

    LEFT JOIN conversation AS c
        ON h.human_id = c.human_id

    GROUP BY
        h.human_id,
        h.first_name,
        h.last_name

    ORDER BY total_conversations DESC;


CREATE VIEW model_response_summary AS
    SELECT
        m.name AS model_name,
        COUNT(r.response_id) AS total_responses,
        ROUND(AVG(r.response_time_ms), 2) AS average_response_time,
        ROUND(AVG(r.cost), 6) AS average_response_cost,
        SUM(r.cost) AS total_response_cost

    FROM model AS m

    INNER JOIN message AS msg
        ON m.model_id = msg.model_id

    INNER JOIN response AS r
        ON msg.message_id = r.message_id

    GROUP BY
        m.model_id,
        m.name

    ORDER BY total_response_cost DESC;

