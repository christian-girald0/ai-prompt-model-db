DROP DATABASE IF EXISTS ai_prompt_model_db;


CREATE DATABASE ai_prompt_model_db;
USE ai_prompt_model_db;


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
    -- effort_level VARCHAR(10), #It's own table now
    released_on DATE NOT NULL,
    input_price_per_million_tokens DECIMAL(10,4) NOT NULL,
    output_price_per_million_tokens DECIMAL(10,4) NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'ACTIVE',

    CONSTRAINT fk_model_provider
        FOREIGN KEY (provider_id) REFERENCES provider (provider_id),

    CONSTRAINT ck_model_context_window
        CHECK (context_window > 0),
    CONSTRAINT ck_model_input_price_per_million_tokens
        CHECK (input_price_per_million_tokens > 0),
    CONSTRAINT ck_model_output_price_per_million_tokens
        CHECK (output_price_per_million_tokens > 0),
    CONSTRAINT ck_model_status
        CHECK(status='ACTIVE' OR status='INACTIVE')
);


CREATE TABLE effort_level (
    model_id INT NOT NULL,
    effort_level VARCHAR(10) NOT NULL,

    CONSTRAINT fk_effort_level_model
        FOREIGN KEY (model_id) REFERENCES model (model_id),

    CONSTRAINT pk_effort_level
        PRIMARY KEY (model_id, effort_level)
);


CREATE TABLE prompt_category (
    category_id INT PRIMARY KEY AUTO_INCREMENT
);


CREATE TABLE payment_method (
    payment_method_id INT PRIMARY KEY AUTO_INCREMENT
);


CREATE TABLE payment (
    payment_id INT PRIMARY KEY AUTO_INCREMENT
);
