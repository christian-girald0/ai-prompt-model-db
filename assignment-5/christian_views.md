## VIEWS
---

### 1. Prompt Overview

```sql
CREATE VIEW prompt_overview AS (
    SELECT 
        prompt.title AS prompt_title,
        human.first_name AS human,
        (SELECT
            category_name 
        FROM prompt_category
        WHERE category_id = prompt.category_id) AS prompt_category,
        (SELECT
            COUNT(*) 
        FROM prompt_version
        WHERE prompt_id = prompt.prompt_id) AS number_of_versions,
        (SELECT
            MAX(created_at) 
        FROM primpt_version
        WHERE prompt_id = prompt.prompt_id) AS last_edited_on
    
    FROM prompt

    JOIN human
        ON prompt.human_id = human.human_id
);
```


### 2. Usage

```sql
CREATE VIEW usage AS (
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
            SUM(m.tokens_received) AS tokens_received,
            SUM(conversation_cost) AS cost,
            ROUND(AVG(conversation_cost)) AS average_cost_per_conversation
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
    )

    GROUP BY
        human_id,
        first_name
);
```

## 3. Active models that aren't used

``` sql
```