
# Relational Algebra & Optimization

## Query 1: Active Models

### SQL Query

```sql
SELECT
    p.name AS provider,
    m.name AS model,
    m.input_price_per_million_tokens,
    m.output_price_per_million_tokens
FROM model AS m
INNER JOIN provider AS p
    ON m.provider_id = p.provider_id
WHERE m.status = 'ACTIVE'
    AND p.status = 'ACTIVE'
ORDER BY m.output_price_per_million_tokens;
```

### Original Relational Algebra

```
π p.name, m.name, m.input_price_per_million_tokens,
  m.output_price_per_million_tokens
(
    σ m.status='ACTIVE' AND p.status='ACTIVE'
    (
        model m ⋈ m.provider_id=p.provider_id provider p
    )
)
```

### Optimized Relational Algebra

```
π p.name, m.name, m.input_price_per_million_tokens,
  m.output_price_per_million_tokens
(
    (σ status='ACTIVE' (model)) m
    ⋈ m.provider_id=p.provider_id
    (σ status='ACTIVE' (provider)) p
)
```

### Optimization Explanation

The original expression joins the model and provider tables before filtering active records.

The optimized expression applies selection to each table before joining them. This reduces the number of rows involved in the join and can improve query performance.

Both expressions return the same records.

The SQL query also sorts the results by output price in ascending order. This ordering is handled separately because basic relational algebra does not include an ORDER BY operator.


