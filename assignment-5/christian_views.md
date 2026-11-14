## VIEWS
---

### 1. Prompt Overview
We want to answer the question, what are my stats for every prompt?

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
        FROM prompt_version
        WHERE prompt_id = prompt.prompt_id) AS last_edited_on
    
    FROM prompt

    JOIN human
        ON prompt.human_id = human.human_id
);
```

![alt text](references/prompt_overview.png)


### 2. Usage
We want to answer the question, what are my user's usage like?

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

    GROUP BY
        human_id,
        first_name
);
```

![alt text](references/usage_overview.png)


### 3. Active models that aren't used
We want to answer the question, what models have not been used?

``` sql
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
        AND m.model_id NOT IN (SELECT model_id FROM message WHERE model_id IS NOT NULL)
);
```

![alt text](references/active_models_not_used.png)


---
Confirmation for all views inserted

![alt text](references/all_views.png)
