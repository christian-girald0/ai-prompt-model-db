# ***Assignment 4: Normalisation to 3NF and BCNF***

------

## **Group 31: AI Prompt & Model Management System**


Christian Giraldo - 169110771
Sehaj Grewal - 169091023


CP363: Database I 
Professor: Haytham Qushtom


Wilfrid Laurier University
November 08, 2026


---

This database supports a program that offers AI prompt and model management as a paid service. To design it, we made some assumptions as follows: 

- Humans pay to use the service. That's why we store their payment methods and payments.
- The program allows access to models from different providers through the use of APIs. As is common in the industry, providers may charge on a per token-basis. That's why each model stores its input and output price per million tokens.
- Every AI reply is stored as a message, and the more elaborate details of the API call (like tokens, response time and cost) are saved in a response.
- Humans are able to save prompts to reuse at a later time, if they please. Every edit made to a prompt is kept as a new version.
- Finally, paying providers is out of scope for this intended database.

Under those assumptions and following Assignment 2's schema, an analysis of normal form is shown below. 

---

## `provider`

provider(provider_id, name, email, phone, address, website, terms_url, provider_since, status)

<u>**Candidate keys:**</u>
- provider_id PRIMARY KEY
- name UNIQUE NOT NULL

**Functional Dependencies**

1. *FD1:*
    provider_id -> name, email, phone, address, website, terms_url, provider_since, status
    Since provider_id is the primary key, each provider then has one value for each attribute.

2. *FD2:*
    name -> provider_id, email, phone, address, website, terms_url, provider_since, status. 
    Since name is unique and not null, each name identifies one provider. 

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


## `prompt_category`

prompt_category(category_id, category_name, description, created_at, last_updated, status)

<u>**Candidate keys:**</u>
- category_id PRIMARY KEY
- category_name UNIQUE NOT NULL

**Functional Dependencies**

1. *FD1:*
    category_id -> category_name, description, created_at, last_updated, status

    Since category_id is the primary key, each category then has one value for each attribute.

2. *FD2:*
    category_name -> category_id, description, created_at, last_updated, status
    
    Since category_name is unique and not null, each category name identifies one category

- *Partial dependencies:*
    There are none as both candidate keys are single attributes and no FD has part of a key on its left side
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute

- *Determinants*
    - category_id (FD1)
    - category_name (FD2)

**Normal Forms**

> `prompt_category` is in 1NF because every attribute has a single value and `prompt_category` has a primary key

> `prompt_category` is in 2NF because it is in 1NF and every non-key column depends on the whole of each candidate key

> `prompt_category` is in 3NF because it is in 2NF with no transitive dependencies 

> `prompt_category` is in BCNF because every determinant in the table is a candidate key

Therefore, decomposition is not needed for `prompt_category`


## `model`

model(model_id, provider_id, name, version, context_window, released_on, input_price_per_million_tokens, output_price_per_million_tokens, status)

<u>**Candidate keys:**</u>
- model_id PRIMARY KEY

**Functional Dependencies**

1. *FD1:*
    model_id -> provider_id, name, version, context_window, released_on, input_price_per_million_tokens, output_price_per_million_tokens, status

    Since model_id is the primary key, each model then has one value for each attribute.

- *Partial dependencies:*
    There are none as the only candidate key is a single attribute and no FD has part of a key on its left side
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute

- *Determinants*
    - model_id (FD1)

**Normal Forms**

> `model` is in 1NF because every attribute has a single value and `model` has a primary key. The multivalued `effort_level` attribute was moved to its own table

> `model` is in 2NF because it is in 1NF and every non-key column depends on the whole of each candidate key

> `model` is in 3NF because it is in 2NF with no transitive dependencies 

> `model` is in BCNF because every determinant in the table is a candidate key

Therefore, decomposition is not needed for `model`


## `effort_level`

effort_level(model_id, effort_level)

<u>**Candidate keys:**</u>
- (model_id, effort_level) PRIMARY KEY

**Functional Dependencies**

1. *FD1:*
    model_id, effort_level -> model_id, effort_level

    This is a trivial functional dependency because the right side is already in the left side. So, model_id does not determine effort_level because a model can support multiple levels and effort_level doesn't determine model_id because multiple models can share the same level. Therefore, no non-trivial FD holds.

- *Partial dependencies:*
    There are none as the key has two attributes and neither key attribute determines the other
- *Transitive dependencies*
    There are none as the table has no non-key attributes 

- *Determinants*
    - (model_id, effort_level) (FD1)

**Normal Forms**

> `effort_level` is in 1NF because every row has a single model and a single effort_level. Also, effort_level has a primary key. 

> `effort_level` is in 2NF because it is in 1NF and has no non-key attributes that could partially depend on the composite key

> `effort_level` is in 3NF because it is in 2NF with no transitive dependencies 

> `effort_level` is in BCNF because its only determinant is the candidate key

Therefore, decomposition is not needed for `effort_level`


## `payment_method`

payment_method(payment_method_id, human_id, payment_type, last_four_digits, billing_address, expiry_date, is_default)

<u>**Candidate keys:**</u>
- payment_method_id PRIMARY KEY

**Functional Dependencies**

1. *FD1:*
    payment_method_id -> human_id, payment_type, last_four_digits, billing_address, expiry_date, is_default

    Since payment_method_id is the primary key, each payment method then has one value for each attribute

- *Partial dependencies:*
    There are none as the only candidate key is a single attribute and no FD has part of a key on its left side
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute

- *Determinants*
    - payment_method_id (FD1)

**Normal Forms**

> `payment_method` is in 1NF because every attribute has a single value and `payment_method` has a primary key

> `payment_method` is in 2NF because it is in 1NF and every non-key column depends on the whole of each candidate key

> `payment_method` is in 3NF because it is in 2NF with no transitive dependencies 

> `payment_method` is in BCNF because every determinant in the table is a candidate key

Therefore, decomposition is not needed for `payment_method`


## `payment`

payment(payment_id, payment_method_id, amount, iso_payment_currency, payment_date, status, transaction_reference)

<u>**Candidate keys:**</u>
- payment_id PRIMARY KEY
- transaction_reference UNIQUE NOT NULL

**Functional Dependencies**

1. *FD1:*
    payment_id -> payment_method_id, amount, iso_payment_currency, payment_date, status, transaction_reference

    Since payment_id is the primary key, each payment then has one value for each attribute

2. *FD2:*
    transaction_reference -> payment_id, payment_method_id, amount, iso_payment_currency, payment_date, status

    Since transaction_reference is unique and not null, each reference identifies one payment

- *Partial dependencies:*
    There are none as both candidate keys are single attributes and no FD has part of a key on its left side
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute

- *Determinants*
    - payment_id (FD1)
    - transaction_reference (FD2)

**Normal Forms**

> `payment` is in 1NF because every attribute has a single value and `payment` has a primary key

> `payment` is in 2NF because it is in 1NF and every non-key column depends on the whole of each candidate key

> `payment` is in 3NF because it is in 2NF with no transitive dependencies 

> `payment` is in BCNF because every determinant in the table is a candidate key

Therefore, decomposition is not needed for `payment`
