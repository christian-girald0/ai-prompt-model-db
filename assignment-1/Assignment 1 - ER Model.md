# ***Assignment 1: Database Application & ER/EER Modelling***

------

## **Group 31: AI Prompt & Model Management System**


Christian Giraldo - 169110771
Sehaj Grewal - 169091023


CP363: Database I 
Professor: Haytham Qushtom


Wilfrid Laurier University
September 27, 2026

---


This database supports a program that offers AI prompt and model management as a paid service. To design it, we made some assumptions as follows: 

- Humans pay to use the service. That's why we store their payment methods and payments.
- The program allows access to models from different providers through the use of APIs. As is common in the industry, providers may charge on a per token-basis. That's why each model stores its input and output price per million tokens.
- Every AI reply is stored as a message, and the more elaborate details of the API call (like tokens, response time and cost) are saved in a response.
- Humans are able to save prompts to reuse at a later time, if they please. Every edit made to a prompt is kept as a new version.
- Finally, paying providers is out of scope for this intended database.

Given these assumptions, we have defined the following entities and attributes for our `ai-prompt-and-model-management-system-database.`


---


# Entities and Attributes

## 1. human
- human_id `INT`, `PRIMARY KEY`
- first_name `VARCHAR(50)`, `NOT NULL`
- last_name `VARCHAR(50)`, `NOT NULL`
- preferred_name `VARCHAR(50)`
- email `VARCHAR(100)`, `NOT NULL`, `UNIQUE`
- phone `VARCHAR(25)`
- password_hash `VARCHAR(255)`, `NOT NULL`
- human_since `TIMESTAMP`, `NOT NULL`
- terms_accepted_at `TIMESTAMP`, `NOT NULL`
- last_updated `TIMESTAMP`, `NOT NULL`
- status `VARCHAR(10)`, `NOT NULL`, `DEFAULT 'ACTIVE'`

> `status` can only be ACTIVE or INACTIVE


## 2. payment_method
- payment_method_id `INT`, `PRIMARY KEY`
- human_id `INT`, `FOREIGN KEY`, `NOT NULL`
- payment_type `VARCHAR(10)`, `NOT NULL`
- last_four_digits `VARCHAR(4)`, `NOT NULL`
- billing_address `VARCHAR(255)`, `NOT NULL`
- expiry_date `DATE`, `NOT NULL`
- is_default `BOOLEAN`, `NOT NULL`, `DEFAULT FALSE`

> `payment_type` can only be VISA, AMEX or MC


## 3. payment
- payment_id `INT`, `PRIMARY KEY`
- payment_method_id `INT`, `FOREIGN KEY`, `NOT NULL`
- amount `DECIMAL(10,2)`, `NOT NULL`
- iso_payment_currency `VARCHAR(3)`, `NOT NULL`
- payment_date `TIMESTAMP`, `NOT NULL`
- status `VARCHAR(10)`, `NOT NULL`
- transaction_reference `VARCHAR(50)`, `NOT NULL`, `UNIQUE`

> - `amount` has to be >0
> - `status` can only be PENDING, PAID, FAILED


## 4. provider
- provider_id `INT`, `PRIMARY KEY`
- name `VARCHAR(100)`, `NOT NULL`, `UNIQUE`
- email `VARCHAR(100)`, `NOT NULL`
- phone `VARCHAR(25)`
- address `VARCHAR(255)`
- website `VARCHAR(255)`, `NOT NULL`
- terms_url `VARCHAR(255)`, `NOT NULL`
- provider_since `DATE`, `NOT NULL`
- status `VARCHAR(10)`, `NOT NULL`, `DEFAULT 'ACTIVE'`

> `status` can only be ACTIVE or INACTIVE


## 5. model
- model_id `INT`, `PRIMARY KEY`
- provider_id `INT`, `FOREIGN KEY`, `NOT NULL`
- name `VARCHAR(100)`, `NOT NULL` 
- version `VARCHAR(10)`, `NOT NULL` 
- context_window `INT`, `NOT NULL`
- effort_level `VARCHAR(10)`
- released_on `DATE`, `NOT NULL`
- input_price_per_million_tokens `DECIMAL(10,4)`, `NOT NULL` 
- output_price_per_million_tokens `DECIMAL(10,4)`, `NOT NULL`
- status `VARCHAR(10)`, `NOT NULL`, `DEFAULT 'ACTIVE'`

> - `context_window` has to be >0
> - `effort_level` is multivalued: High, Medium, Low
> - `input_price_per_million_tokens` has to be >0
> - `output_price_per_million_tokens` has to be >0
> - `status` can only be ACTIVE or INACTIVE


## 6. prompt_category
- category_id `INT`, `PRIMARY KEY` 
- category_name `VARCHAR(50)`, `NOT NULL`, `UNIQUE`
- description `VARCHAR(255)`
- created_at `TIMESTAMP`, `NOT NULL`
- last_updated `TIMESTAMP`, `NOT NULL`
- status `VARCHAR(10)`, `NOT NULL`, `DEFAULT 'ACTIVE'`

> `status` can only be ACTIVE or INACTIVE


## 7. prompt
- prompt_id `INT`, `PRIMARY KEY`
- human_id `INT`, `FOREIGN KEY`, `NOT NULL`
- category_id `INT`, `FOREIGN KEY`
- title `VARCHAR(100)`, `NOT NULL`
- created_at `TIMESTAMP`, `NOT NULL` 
- last_updated `TIMESTAMP`, `NOT NULL`
- status `VARCHAR(10)`, `NOT NULL`, `DEFAULT 'ACTIVE'`
- is_favourite `BOOLEAN`, `NOT NULL`, `DEFAULT TRUE`

> `status` can only be ACTIVE, ARCHIVED or DELETED


## 8. prompt_version
- prompt_id `INT`, `FOREIGN KEY`, `NOT NULL`
- version_number `INT`, `NOT NULL`
- prompt_text `TEXT`, `NOT NULL`
- token_count `INT`, `NOT NULL`
- change_note `VARCHAR(255)`
- created_at `TIMESTAMP`, `NOT NULL`
- `PRIMARY KEY (prompt_id, version_number)`

> `version_number` has to be >0


## 9. conversation
- conversation_id `INT`, `PRIMARY KEY` 
- human_id `INT`, `FOREIGN KEY`, `NOT NULL`
- title `VARCHAR(100)`, `NOT NULL`
- created_at `TIMESTAMP`, `NOT NULL`
- last_updated `TIMESTAMP`, `NOT NULL`
- status `VARCHAR(10)`, `NOT NULL`, `DEFAULT 'ACTIVE'`
- is_favourite `BOOLEAN`, `NOT NULL`, `DEFAULT FALSE`

> `status` can only be ACTIVE, ARCHIVED or DELETED


## 10. message
- message_id `INT`, `PRIMARY KEY`
- conversation_id `INT`, `FOREIGN KEY`, `NOT NULL`
- model_id `INT`, `FOREIGN KEY`
- sender_type `VARCHAR(10)`, `NOT NULL`
- message_text `TEXT`, `NOT NULL`
- sequence_number `INT`, `NOT NULL`
- sent_at `TIMESTAMP`, `NOT NULL`
- status `VARCHAR(10)`, `NOT NULL`, `DEFAULT 'ACTIVE'`
- effort_used `VARCHAR(10)`, `NOT NULL`
- tokens_sent `INT`, `NOT NULL` 

> - `sender_type` can only be HUMAN or AI
> - `sequence_number` has to be >0
> - `status` can only be ACTIVE or DELETED


## 11. response
- response_id `INT`, `PRIMARY KEY`
- message_id `INT`, `FOREIGN KEY`, `NOT NULL`, `UNIQUE`
- tokens_received `INT`, `NOT NULL`
- response_time_ms `INT`, `NOT NULL`
- cost `DECIMAL(10,6)`, `NOT NULL`
- received_at `TIMESTAMP`, `NOT NULL`
- status `VARCHAR(10)`, `NOT NULL`

> `status` can only be SUCCESS or FAILED


---


# Relationships

**1. PROVIDER - PROVIDES - MODEL**
A provider can provide many models, while each model is provided by one provider. The cardinality is 1:N. PROVIDER has partial participation, while MODEL has total participation.

**2. MODEL — GENERATES — MESSAGE**
A model can create multiple AI messages, however, each individual AI message is created by only a single model. Cardinality is 1:N, MODEL has partial participation, and MESSAGE has partial because a human does not generate a model.

**3. MESSAGE — TRACKED_BY — RESPONSE**
For AI messages, there can only be one response, while a human message has no response. The cardinality is 1:1. MESSAGE has partial participation and RESPONSE total participation.

**4. CONVERSATION — CREATES — MESSAGE**
One conversation can consist of multiple messages while each message belongs to a single conversation. Cardinality: 1:N, CONVERSATION participates; MESSAGE total participations.

**5. HUMAN — STARTS — CONVERSATION**
Many conversations can be started by one human whilst each conversation is initiated by 1 human. The cardinality is 1:N HUMAN (partial) CONVERSATION.

**6. HUMAN — CREATES — PROMPT**
One human can write a lot, and one prompt is written by one human. Since to Implement one in many. The participation shall HUMAN be partial and prompt total.

**7. HUMAN — OWNS — PAYMENT_METHOD**
One human may own many PaymentMethods but each PaymentMethod belongs to one human. Cardinality is 1:N, with HUMAN having partial participation and PAYMENT_METHOD, total participation.

**8. PAYMENT_METHOD — USED_FOR — PAYMENT**
One payment method can be used in several payments but one payment only uses one payment method. Cardinality 1:N Partial on PAYMENT_METHOD Total on PAYMENT.

**9. PROMPT_CATEGORY — CLASSIFIES — PROMPT**
A category prompt can contain many prompts, whilst a prompt belongs to one category. The cardinality is 1:N, PROMPT_CATEGORY partial participation, PROMPT partial participation.

**10. PROMPT — HAS_VERSION — PROMPT_VERSION**
One prompt can have multiple prompt versions and each prompt version can only belong to one particular prompt. The cardinality is 1:N and PROMPT_VERSION is totally characterized because it has to exist with its parent which is PROMPT.


---


# Business Rules

1. A human can create zero or many prompts, but each one must only be created by one human.

2. A human has zero or many payment_methods, but a payment_method must belong to exactly one human.

3. Zero or many payments are related to a payment_method and every payment is associated with exactly one payment method.

4. A provider can provide 0 or many models, but given a model it must have only one provider.

5. prompt_category: Can classify 0 or more prompts. but A prompt belongs to 0 or 1 prompt_category

6. One or many prompt versions can belong to one prompt but prompt_version must belong to a single prompt. A prompt version has to comply with its parent prompt, they cannot exist independently.

7. The combination of prompt_id and version_number must be unique for each prompt_version.

8. One human can have zero or many conversations, but each belongs to exactly one Human.

9. Because a conversation has zero or many messages, but each message relates to exactly one conversation.

10. A model can create zero or several AI messages. Human message = no model needed, AI message = need a model.

11. Each AI message has exactly one response, and each response belongs to exactly one AI message. Human messages have no response.


---


# Weak Entity

A `prompt_version` is a weak entity because it can't exist without its prompt. That means, a `prompt_version` like "version 1" has a meaningful definition only when we know what prompt it belongs to. That's why each version is identified by its `prompt_id` + the partial key: `version_number`.
This can be relevant when letting humans keep the full story of every change made to a prompt with concrete timelines. 

---


# Multivalued Attribute

We've got `effort_level` as a multivalued attribute. This means that one model can provide different effort levels at the same time. In our case, we have chosen *High*, *Medium* and *Low*, and each model supports one or more. 
When a human creates a message, the `effort_used` is one of `effort_level` offered by the model chosen.

---


# Entity-Relationship diagram

![Entity-Relationship diagram](er-diagram.png)
