DROP DATABASE IF EXISTS ai_prompt_model_db;

CREATE DATABASE ai_prompt_model_db;
USE ai_prompt_model_db;


-- 1. HUMAN
CREATE TABLE human (
    human_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    preferred_name VARCHAR(50),
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(25),
    password_hash VARCHAR(255) NOT NULL,
    human_since TIMESTAMP NOT NULL,
    terms_accepted_at TIMESTAMP NOT NULL,
    last_updated TIMESTAMP NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'ACTIVE',

    CONSTRAINT ck_human_status
        CHECK(status='ACTIVE' OR status='INACTIVE')
);


-- 2. PROVIDER
CREATE TABLE provider (
    provider_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(25),
    address VARCHAR(255),
    website VARCHAR(255) NOT NULL,
    terms_url VARCHAR(255) NOT NULL,
    provider_since DATE NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'ACTIVE',

    CONSTRAINT ck_provider_status
        CHECK(status='ACTIVE' OR status='INACTIVE')
);


-- 3. MODEL
CREATE TABLE model (
    model_id INT PRIMARY KEY AUTO_INCREMENT,
    provider_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    version VARCHAR(10) NOT NULL,
    context_window INT NOT NULL,
    released_on DATE NOT NULL,
    input_price_per_million_tokens DECIMAL(10,4) NOT NULL,
    output_price_per_million_tokens DECIMAL(10,4) NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'ACTIVE',

    CONSTRAINT fk_model_provider
        FOREIGN KEY (provider_id) REFERENCES provider (provider_id)
        ON DELETE RESTRICT,

    CONSTRAINT ck_model_context_window
        CHECK(context_window > 0),

    CONSTRAINT ck_model_input_price_per_million_tokens
        CHECK(input_price_per_million_tokens > 0),

    CONSTRAINT ck_model_output_price_per_million_tokens
        CHECK(output_price_per_million_tokens > 0),

    CONSTRAINT ck_model_status
        CHECK(status='ACTIVE' OR status='INACTIVE')
);


-- 4. EFFORT LEVEL
CREATE TABLE effort_level (
    model_id INT NOT NULL,
    effort_level VARCHAR(10) NOT NULL,

    CONSTRAINT fk_effort_level_model
        FOREIGN KEY (model_id) REFERENCES model (model_id)
        ON DELETE CASCADE,

    CONSTRAINT pk_effort_level
        PRIMARY KEY (model_id, effort_level),

    CONSTRAINT ck_effort_level
        CHECK(effort_level='HIGH' OR effort_level='MEDIUM' OR effort_level='LOW')
);


-- 5. PROMPT CATEGORY
CREATE TABLE prompt_category (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255),
    created_at TIMESTAMP NOT NULL,
    last_updated TIMESTAMP NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'ACTIVE',

    CONSTRAINT ck_prompt_category_status
        CHECK(status='ACTIVE' OR status='INACTIVE')
);


-- 6. PROMPT
CREATE TABLE prompt (
    prompt_id INT PRIMARY KEY AUTO_INCREMENT,
    human_id INT NOT NULL,
    category_id INT,
    title VARCHAR(100) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    last_updated TIMESTAMP NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'ACTIVE',
    is_favourite BOOLEAN NOT NULL DEFAULT TRUE,

    CONSTRAINT fk_prompt_human
        FOREIGN KEY (human_id) REFERENCES human (human_id),

    CONSTRAINT fk_prompt_category
        FOREIGN KEY (category_id) REFERENCES prompt_category(category_id),

    CONSTRAINT ck_prompt_status
        CHECK(status='ACTIVE' OR status='ARCHIVED' OR status='DELETED')
);


-- 7. PROMPT VERSION
CREATE TABLE prompt_version (
    prompt_id INT NOT NULL,
    version_number INT NOT NULL,
    prompt_text TEXT NOT NULL,
    change_note VARCHAR(255),
    created_at TIMESTAMP NOT NULL,
    token_count INT NOT NULL,

    CONSTRAINT pk_prompt_version
        PRIMARY KEY (prompt_id, version_number),

    CONSTRAINT fk_prompt_version_prompt
        FOREIGN KEY (prompt_id) REFERENCES prompt(prompt_id),

    CONSTRAINT ck_prompt_version_number
        CHECK(version_number > 0),

    CONSTRAINT ck_prompt_version_token_count
        CHECK(token_count >= 0)
);


-- 8. CONVERSATION
CREATE TABLE conversation (
    conversation_id INT PRIMARY KEY AUTO_INCREMENT,
    human_id INT NOT NULL,
    title VARCHAR(100) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    last_updated TIMESTAMP NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'ACTIVE',
    is_favourite BOOLEAN NOT NULL DEFAULT FALSE,

    CONSTRAINT fk_conversation_human
        FOREIGN KEY (human_id) REFERENCES human (human_id),

    CONSTRAINT ck_conversation_status
        CHECK(status='ACTIVE' OR status='ARCHIVED' OR status='DELETED')
);


-- 9. MESSAGE
CREATE TABLE message (
    message_id INT PRIMARY KEY AUTO_INCREMENT,
    conversation_id INT NOT NULL,
    model_id INT,
    sender_type VARCHAR(10) NOT NULL,
    message_text TEXT NOT NULL,
    sequence_number INT NOT NULL,
    sent_at TIMESTAMP NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'ACTIVE',
    effort_used VARCHAR(10) NOT NULL,
    tokens_sent INT NOT NULL,

    CONSTRAINT fk_message_conversation
        FOREIGN KEY (conversation_id) REFERENCES conversation(conversation_id),

    CONSTRAINT fk_message_model
        FOREIGN KEY (model_id) REFERENCES model(model_id),

    CONSTRAINT ck_message_sender_type
        CHECK(sender_type='HUMAN' OR sender_type='AI'),

    CONSTRAINT ck_message_sequence_number
        CHECK(sequence_number > 0),

    CONSTRAINT ck_message_status
        CHECK(status='ACTIVE' OR status='DELETED'),
    
    CONSTRAINT ck_message_effort_used
        CHECK(effort_used='HIGH' OR effort_used='MEDIUM' OR effort_used='LOW'),

    CONSTRAINT ck_message_tokens_sent
        CHECK(tokens_sent >= 0)
);


-- 10. RESPONSE
CREATE TABLE response (
    response_id INT PRIMARY KEY AUTO_INCREMENT,
    message_id INT NOT NULL UNIQUE,
    tokens_received INT NOT NULL,
    response_time_ms INT NOT NULL,
    cost DECIMAL(10,6) NOT NULL,
    received_at TIMESTAMP NOT NULL,
    status VARCHAR(10) NOT NULL,

    CONSTRAINT fk_response_message
        FOREIGN KEY (message_id) REFERENCES message(message_id),

    CONSTRAINT ck_response_tokens_received
        CHECK(tokens_received >= 0),

    CONSTRAINT ck_response_response_time_ms
        CHECK(response_time_ms >= 0),

    CONSTRAINT ck_response_cost
        CHECK(cost >= 0),

    CONSTRAINT ck_response_status
        CHECK(status='SUCCESS' OR status='FAILED')
);


-- 11. PAYMENT METHOD
CREATE TABLE payment_method (
    payment_method_id INT PRIMARY KEY AUTO_INCREMENT,
    human_id INT NOT NULL,
    payment_type VARCHAR(10) NOT NULL,
    last_four_digits VARCHAR(4) NOT NULL,
    billing_address VARCHAR(255) NOT NULL,
    expiry_date DATE NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,

    CONSTRAINT fk_payment_method_human
        FOREIGN KEY (human_id) REFERENCES human (human_id)
        ON DELETE RESTRICT,

    CONSTRAINT ck_payment_method_payment_type
        CHECK(payment_type='VISA' OR payment_type='AMEX' OR payment_type='MC')
);


-- 12. PAYMENT
CREATE TABLE payment (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    payment_method_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    iso_payment_currency VARCHAR(3) NOT NULL,
    payment_date TIMESTAMP NOT NULL,
    status VARCHAR(10) NOT NULL,
    transaction_reference VARCHAR(50) NOT NULL UNIQUE,

    CONSTRAINT fk_payment_payment_method
        FOREIGN KEY (payment_method_id) REFERENCES payment_method (payment_method_id)
        ON DELETE RESTRICT,

    CONSTRAINT ck_payment_amount
        CHECK(amount > 0),

    CONSTRAINT ck_payment_status
        CHECK(status='PENDING' OR status='PAID' OR status='FAILED')
);
