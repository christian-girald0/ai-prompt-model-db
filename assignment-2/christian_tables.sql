DROP DATABASE IF EXISTS ai_prompt_model_db;


CREATE DATABASE ai_prompt_model_db;
USE ai_prompt_model_db;


-- TEMP, waiting for Sehaj
CREATE TABLE human (
    human_id INT PRIMARY KEY AUTO_INCREMENT

);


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


CREATE TABLE model (
    model_id INT PRIMARY KEY AUTO_INCREMENT,
    provider_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    version VARCHAR(10) NOT NULL,
    context_window INT NOT NULL,
    -- effort_level VARCHAR(10), #Its own table now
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