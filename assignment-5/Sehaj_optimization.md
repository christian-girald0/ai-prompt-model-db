
# CP363 Assignment 5 - Query Optimization Analysis

**Database:** AI Prompt & Model Management System  
**Student:** Sehaj Grewal  
**DBMS:** MySQL

## 1. Introduction

This report analyzes the execution plans of five advanced SQL queries using MySQL EXPLAIN. The goal was to identify inefficient operations, apply indexes, and compare the execution plans before and after optimization.

The main operations examined were table scans, index lookups, nested loop joins, sorting, and temporary tables.

## 2. Optimizations Applied

The following indexes were created:

```sql
CREATE INDEX idx_response_status
ON response(status);

CREATE INDEX idx_payment_status
ON payment(status);

CREATE INDEX idx_prompt_version_prompt_tokens
ON prompt_version(prompt_id, token_count);
```

These indexes were added to support filtering and joining operations. Existing primary keys and foreign key indexes were also used by MySQL.

## 3. Query 1 - Provider Cost Ranking

**Purpose:** Rank AI providers based on successful response costs using aggregation and window functions.

### Before Optimization
- MySQL performed a table scan on the response table.
- Primary key indexes were used for joins with message, model, and provider.
- Temporary tables and sorting were needed for aggregation and ranking.

### Optimization Applied
Created `idx_response_status` on `response(status)` to support filtering for successful responses.

### After Optimization
- MySQL used `idx_response_status` to access successful responses.
- The plan still estimated eight matching response rows.
- Temporary tables and sorting were still required for the window functions.

**Conclusion:** The index changed the access method from a table scan to an index lookup. However, because the dataset is small and all eight responses matched, a performance improvement was not demonstrated.

**Evidence:**
- `Q1_explain_before.png`
- `Q1_explain_after.png`

## 4. Query 2 - Customers with Successful Payments

**Purpose:** Find customers with at least one paid transaction and no failed transactions using EXISTS and NOT EXISTS.

### Before Optimization
- MySQL scanned the payment table for paid transactions.
- Existing indexes supported joins between payment, payment_method, and human.
- The query used nested loop joins and filtering.

### Optimization Applied
Created `idx_payment_status` on `payment(status)`.

### After Optimization
- MySQL continued using existing payment method and foreign key indexes.
- The new status index was not selected.
- The estimated query cost increased from approximately 10.4 to 20.2.

**Conclusion:** The new index did not improve the execution plan. MySQL preferred existing indexes, likely because the payment table contains only 16 records. This shows that creating an index does not always improve query performance.

**Evidence:**
- `Q2_explain_before.png`
- `Q2_explain_after.png`

## 5. Query 3 - Prompt Category Complexity

**Purpose:** Identify prompt categories with above-average token usage across prompt versions using a common table expression, aggregation, and HAVING.

### Before Optimization
- MySQL materialized the prompt_metrics common table expression.
- Temporary tables were used for aggregation.
- Primary key lookups were used to access prompt versions.
- Sorting was required for the final results.

### Optimization Applied
Created the composite index `idx_prompt_version_prompt_tokens` on `prompt_version(prompt_id, token_count)`.

### After Optimization
- MySQL continued using the primary key for prompt version lookups.
- The estimated join cost changed from approximately 10.9 to 4.9.
- Temporary tables and sorting remained necessary.

**Conclusion:** The estimated join cost decreased, but MySQL did not select the new composite index. Therefore, the lower estimated cost cannot be confidently attributed to the new index.

**Evidence:**
- `Q3_explain_before.png`
- `Q3_explain_after.png`

## 6. Query 4 - Model Performance Ranking

**Purpose:** Compare model response times within each provider using aggregation and window functions.

### Before Optimization
- MySQL performed a table scan on the response table.
- Primary key indexes supported joins.
- Temporary tables and sorting were used to calculate rankings.

### Optimization Applied
Reused `idx_response_status`, created for Query 1.

### After Optimization
- MySQL used `idx_response_status` to access successful responses.
- The estimated join cost increased from approximately 4.0 to 18.9.
- Sorting and temporary tables were still required.

**Conclusion:** The index changed the response access method, but the estimated cost increased. Therefore, the optimization did not demonstrate a performance improvement.

**Evidence:**
- `Q4_explain_before.png`
- `Q4_explain_after.png`

## 7. Query 5 - Active Prompt Users with Successful Responses

**Purpose:** Find users with active prompts and successful AI responses using joins, EXISTS, aggregation, and HAVING.

### Before Optimization
- MySQL scanned the response table to filter successful responses.
- Primary key and foreign key indexes supported joins.
- Grouping and sorting were required to calculate total AI cost.

### Optimization Applied
Reused `idx_response_status`, created for Query 1.

### After Optimization
- MySQL used an index lookup on response.message_id.
- The new response status index was not selected.
- The estimated join cost increased from approximately 3.12 to 5.73.
- The execution plan continued to use grouping and sorting.

**Conclusion:** MySQL selected a different join order and used existing indexes instead of the new status index. No performance improvement was demonstrated.

**Evidence:**
- `Q5_explain_before.png`
- `Q5_explain_after.png`

## 8. Overall Comparison

| Query | Optimization | Result |
|---|---|---|
| Q1 | Index on response.status | Index used; no confirmed speed improvement |
| Q2 | Index on payment.status | Index not selected; estimated cost increased |
| Q3 | Composite index on prompt_version | Index not selected; estimated join cost decreased |
| Q4 | Reused response.status index | Index used; estimated cost increased |
| Q5 | Reused response.status index | Index not selected; estimated cost increased |

## 9. Overall Conclusion

Five advanced SQL queries were analyzed using MySQL EXPLAIN before and after creating indexes.

The results showed that indexes can change how MySQL accesses records, but they do not always improve performance. The database contains a small number of records, so table scans and existing primary key indexes may be more efficient than newly created indexes.

Queries involving aggregation and window functions still required sorting and temporary tables.

The comparison demonstrates the importance of checking execution plans instead of assuming that adding indexes will automatically make queries faster.

The observed differences are based on optimizer estimates and execution plans, not measured runtime improvements.
