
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


CREATE TABLE prompt (
    prompt_id INT PRIMARY KEY AUTO_INCREMENT,
    human_id INT NOT NULL,
    category_id INT,
    title VARCHAR(100) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    last_updated TIMESTAMP NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'ACTIVE',
    is_favourite BOOLEAN DEFAULT TRUE,

    CONSTRAINT fk_prompt_human
        FOREIGN KEY (human_id) REFERENCES human(human_id),

    CONSTRAINT fk_prompt_category
        FOREIGN KEY (category_id) REFERENCES prompt_category(category_id),

    CONSTRAINT ck_prompt_status
        CHECK(status='ACTIVE' OR status='ARCHIVED' OR status='DELETED')
);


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


CREATE TABLE conversation (
    conversation_id INT PRIMARY KEY AUTO_INCREMENT,
    human_id INT NOT NULL,
    title VARCHAR(100) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    last_updated TIMESTAMP NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'ACTIVE',
    is_favourite BOOLEAN NOT NULL DEFAULT FALSE,

    CONSTRAINT fk_conversation_human
        FOREIGN KEY (human_id) REFERENCES human(human_id),

    CONSTRAINT ck_conversation_status
        CHECK(status='ACTIVE' OR status='ARCHIVED' OR status='DELETED')
);


CREATE TABLE message (
    message_id INT PRIMARY KEY AUTO_INCREMENT,
    conversation_id INT NOT NULL,
    model_id INT,
    sender_type VARCHAR(10) NOT NULL,
    message_text TEXT NOT NULL,
    sequence_number INT NOT NULL,
    sent_at TIMESTAMP NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'ACTIVE',
    effort_used VARCHAR(10),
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

    CONSTRAINT ck_message_tokens_sent
        CHECK(tokens_sent >= 0)
);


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

    CONSTRAINT ck_response_time
        CHECK(response_time_ms >= 0),

    CONSTRAINT ck_response_cost
        CHECK(cost >= 0),

    CONSTRAINT ck_response_status
        CHECK(status='SUCCESS' OR status='FAILED')
);
