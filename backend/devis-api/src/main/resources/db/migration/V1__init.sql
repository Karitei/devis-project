-- ============================================================================
-- V1 — initial schema
-- ============================================================================

CREATE TABLE client(
    id          UUID           PRIMARY KEY,
    name        VARCHAR(50)    NOT NULL,
    email       VARCHAR(255)    NOT NULL,
    company     VARCHAR(50),
    address      VARCHAR(255),
    created_at  TIMESTAMPTZ    NOT NULL,
    updated_at  TIMESTAMPTZ    NOT NULL,
    created_by  VARCHAR(255),
    updated_by  VARCHAR(255),
    version     BIGINT         NOT NULL DEFAULT 0
);

CREATE TABLE quotation  (
    id            UUID            PRIMARY KEY,
    client_id     UUID            NOT NULL,
    quote_number  VARCHAR(20)     NOT NULL,
    issue_date    DATE            NOT NULL,
    status        VARCHAR(25)     NOT NULL,
    subtotal      NUMERIC(12,2)   NOT NULL,
    tax_total     NUMERIC(12,2)   NOT NULL,
    total         NUMERIC(12,2)   NOT NULL,
    created_at    TIMESTAMPTZ     NOT NULL,
    updated_at    TIMESTAMPTZ     NOT NULL,
    created_by    VARCHAR(255),
    updated_by    VARCHAR(255),
    version       BIGINT          NOT NULL DEFAULT 0,
    CONSTRAINT fk_client_id FOREIGN KEY (client_id) REFERENCES client(id),
    CONSTRAINT uq_quote_number UNIQUE (quote_number)
);

CREATE TABLE quotation_line(
    id              UUID            PRIMARY KEY,
    quote_id        UUID            NOT NULL,
    description     VARCHAR(500)    NOT NULL,
    quantity        INTEGER         NOT NULL,
    unit_price      NUMERIC(12,2)   NOT NULL ,
    sort_order      INTEGER         NOT NULL,
    created_at    TIMESTAMPTZ       NOT NULL,
    updated_at    TIMESTAMPTZ       NOT NULL,
    created_by    VARCHAR(255),
    updated_by    VARCHAR(255),
    version       BIGINT          NOT NULL DEFAULT 0,
    CONSTRAINT fk_quote_id FOREIGN KEY (quote_id) REFERENCES quotation(id) ON DELETE CASCADE
);

CREATE INDEX idx_line_quote ON quotation_line(quote_id);