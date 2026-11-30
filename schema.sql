DROP TABLE IF EXISTS soa_items CASCADE;
CREATE TABLE soa_items (
    item_id SERIAL PRIMARY KEY,
    soa_id INTEGER NOT NULL REFERENCES statements_of_account(soa_id) ON DELETE CASCADE,
    fee_type_id INTEGER REFERENCES genericreference(seqnum),
    tournament_id INTEGER REFERENCES tournaments(tournament_id) ON DELETE SET NULL,
    description VARCHAR(200) NOT NULL,
    amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);


DROP TABLE IF EXISTS soa_settings CASCADE;
CREATE TABLE soa_settings (
    setting_id SERIAL PRIMARY KEY,
    training_billing_mode VARCHAR(30) NOT NULL DEFAULT 'fixed_monthly',
    monthly_training_fee NUMERIC(10, 2) NOT NULL DEFAULT 1500.00,
    per_session_fee NUMERIC(10, 2) NOT NULL DEFAULT 250.00,
    default_registration_fee NUMERIC(10, 2) NOT NULL DEFAULT 500.00,
    default_jersey_fee NUMERIC(10, 2) NOT NULL DEFAULT 800.00,
    default_due_day INTEGER NOT NULL DEFAULT 15,
    scholar_exempt_training BOOLEAN NOT NULL DEFAULT TRUE,
    auto_pull_tournaments BOOLEAN NOT NULL DEFAULT TRUE,
    require_parent_consent_for_tournament_fee BOOLEAN NOT NULL DEFAULT FALSE,
    updated_by INTEGER REFERENCES users(user_id) ON DELETE SET NULL,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO soa_settings (setting_id) VALUES (1) ON CONFLICT (setting_id) DO NOTHING;


