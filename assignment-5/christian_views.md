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




