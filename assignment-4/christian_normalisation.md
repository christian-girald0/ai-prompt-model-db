## `provider`

provider(provider_id, name, email, phone, address, website, terms_url, provider_since, status)

<u>**Candidate keys:**</u>
- provider_id PRIMARY KEY
- name UNIQUE NOT NULL

**Functional Dependencies**

1. *FD1:*
    provider_id -> name, email, phone, address, website, terms_url, provider_since, status

    since provider_id is the primary key, each provider then has one value for each attribute.

2. *FD2:*
    name -> provider_id, email, phone, address, website, terms_url, provider_since, status. Since name is unique and not null, each name identifies one provider. 

- *Partial dependencies:*
    There are none as both candidate keys are single attributes and no FD has part of a key on its left side
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute

- *Determinants*
    - provider_id (FD1)
    - name (FD2)

**Normal Forms**

> `provider` is in 1NF because every attribute has a single value and `provider` has a primary key

> `provider` is in 2NF because it is in 1NF and every non-key column depends on the whole of each candidate key

> `provider` is in 3NF because it is in 2NF with no transitive dependencies 

> `provider` is in BCNF because every determinant in the table is a candidate key

Therefore, decomposition is not needed for `provider`


