
## `human`

human(human_id, first_name, last_name, preferred_name, email, phone, password_hash, human_since, terms_accepted_at, last_updated, status)

<u>**Candidate keys:**</u>
- human_id PRIMARY KEY
- email UNIQUE NOT NULL

**Functional Dependencies**

1. *FD1:*
    human_id -> first_name, last_name, preferred_name, email, phone, password_hash, human_since, terms_accepted_at, last_updated, status

    Since human_id is the primary key, each human has one value for each attribute.

2. *FD2:*
    email -> human_id, first_name, last_name, preferred_name, phone, password_hash, human_since, terms_accepted_at, last_updated, status

    Since email is unique and not null, each email identifies one human.

- *Partial dependencies:*
    There are none as both candidate keys are single attributes and no FD has part of a key on its left side.
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute.

- *Determinants*
    - human_id (FD1)
    - email (FD2)

**Normal Forms**

> `human` is in 1NF because every attribute has a single value and `human` has a primary key

> `human` is in 2NF because it is in 1NF and every non-key column depends on the whole of each candidate key

> `human` is in 3NF because it is in 2NF with no transitive dependencies

> `human` is in BCNF because every determinant in the table is a candidate key

Therefore, decomposition is not needed for `human`


## `prompt`

prompt(prompt_id, human_id, category_id, title, created_at, last_updated, status, is_favourite)

<u>**Candidate keys:**</u>
- prompt_id PRIMARY KEY

**Functional Dependencies**

1. *FD1:*
    prompt_id -> human_id, category_id, title, created_at, last_updated, status, is_favourite

    Since prompt_id is the primary key, each prompt has one value for each attribute.

- *Partial dependencies:*
    There are none as the only candidate key is a single attribute and no FD has part of a key on its left side.
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute.

- *Determinants*
    - prompt_id (FD1)

**Normal Forms**

> `prompt` is in 1NF because every attribute has a single value and `prompt` has a primary key

> `prompt` is in 2NF because it is in 1NF and every non-key column depends on the whole of the candidate key

> `prompt` is in 3NF because it is in 2NF with no transitive dependencies

> `prompt` is in BCNF because every determinant in the table is a candidate key

Therefore, decomposition is not needed for `prompt`


## `prompt_version`

prompt_version(prompt_id, version_number, prompt_text, change_note, created_at, token_count)

<u>**Candidate keys:**</u>
- (prompt_id, version_number) PRIMARY KEY

**Functional Dependencies**

1. *FD1:*
    (prompt_id, version_number) -> prompt_text, change_note, created_at, token_count

    Since the primary key contains both prompt_id and version_number, each combination identifies one specific version of a prompt and determines its attributes.

- *Partial dependencies:*
    There are none because prompt_id can have multiple versions and version_number can belong to different prompts. Both attributes are needed to identify a specific version.
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute.

- *Determinants*
    - (prompt_id, version_number) (FD1)

**Normal Forms**

> `prompt_version` is in 1NF because every attribute has a single value and `prompt_version` has a composite primary key

> `prompt_version` is in 2NF because it is in 1NF and every non-key column depends on the whole composite key rather than part of it

> `prompt_version` is in 3NF because it is in 2NF with no transitive dependencies

> `prompt_version` is in BCNF because its only non-trivial determinant is the composite candidate key

Therefore, decomposition is not needed for `prompt_version`


## `conversation`

conversation(conversation_id, human_id, title, created_at, last_updated, status, is_favourite)

<u>**Candidate keys:**</u>
- conversation_id PRIMARY KEY

**Functional Dependencies**

1. *FD1:*
    conversation_id -> human_id, title, created_at, last_updated, status, is_favourite

    Since conversation_id is the primary key, each conversation has one value for each attribute.

- *Partial dependencies:*
    There are none as the only candidate key is a single attribute and no FD has part of a key on its left side.
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute.

- *Determinants*
    - conversation_id (FD1)

**Normal Forms**

> `conversation` is in 1NF because every attribute has a single value and `conversation` has a primary key

> `conversation` is in 2NF because it is in 1NF and every non-key column depends on the whole of the candidate key

> `conversation` is in 3NF because it is in 2NF with no transitive dependencies

> `conversation` is in BCNF because every determinant in the table is a candidate key

Therefore, decomposition is not needed for `conversation`


## `message`

message(message_id, conversation_id, model_id, sender_type, message_text, sequence_number, sent_at, status, effort_used, tokens_sent)

<u>**Candidate keys:**</u>
- message_id PRIMARY KEY

**Functional Dependencies**

1. *FD1:*
    message_id -> conversation_id, model_id, sender_type, message_text, sequence_number, sent_at, status, effort_used, tokens_sent

    Since message_id is the primary key, each message has one value for each attribute.

- *Partial dependencies:*
    There are none as the only candidate key is a single attribute and no FD has part of a key on its left side.
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute.

- *Determinants*
    - message_id (FD1)

**Normal Forms**

> `message` is in 1NF because every attribute has a single value and `message` has a primary key

> `message` is in 2NF because it is in 1NF and every non-key column depends on the whole of the candidate key

> `message` is in 3NF because it is in 2NF with no transitive dependencies

> `message` is in BCNF because every determinant in the table is a candidate key

Therefore, decomposition is not needed for `message`


## `response`

response(response_id, message_id, tokens_received, response_time_ms, cost, received_at, status)

<u>**Candidate keys:**</u>
- response_id PRIMARY KEY
- message_id UNIQUE NOT NULL

**Functional Dependencies**

1. *FD1:*
    response_id -> message_id, tokens_received, response_time_ms, cost, received_at, status

    Since response_id is the primary key, each response has one value for each attribute.

2. *FD2:*
    message_id -> response_id, tokens_received, response_time_ms, cost, received_at, status

    Since message_id is unique and not null, each message_id identifies one response.

- *Partial dependencies:*
    There are none as both candidate keys are single attributes and no FD has part of a key on its left side.
- *Transitive dependencies*
    There are none as non-key attributes don't determine another non-key attribute.

- *Determinants*
    - response_id (FD1)
    - message_id (FD2)

**Normal Forms**

> `response` is in 1NF because every attribute has a single value and `response` has a primary key

> `response` is in 2NF because it is in 1NF and every non-key column depends on the whole of each candidate key

> `response` is in 3NF because it is in 2NF with no transitive dependencies

> `response` is in BCNF because every determinant in the table is a candidate key

Therefore, decomposition is not needed for `response`
