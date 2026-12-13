DROP TABLE IF EXISTS soa_settings CASCADE;

ALTER TABLE players
ADD COLUMN IF NOT EXISTS is_scholar BOOLEAN NOT NULL DEFAULT FALSE;

ALTER TABLE training_sessions
ADD COLUMN IF NOT EXISTS age_category_ids TEXT;

ALTER TABLE training_sessions
ADD COLUMN IF NOT EXISTS remarks TEXT;

CREATE TABLE IF NOT EXISTS coach_attendance (
    coach_attendance_id SERIAL PRIMARY KEY,
    session_id INTEGER NOT NULL REFERENCES training_sessions(session_id) ON DELETE CASCADE,
    coach_user_id INTEGER NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    status_id INTEGER REFERENCES genericreference(seqnum),
    check_in_time TIMESTAMPTZ,
    remarks TEXT,
    recorded_by INTEGER REFERENCES users(user_id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(session_id, coach_user_id)
);

ALTER TABLE statements_of_account
ADD COLUMN IF NOT EXISTS last_overdue_email_at TIMESTAMPTZ;

ALTER TABLE statements_of_account
ADD COLUMN IF NOT EXISTS email_sent_at TIMESTAMPTZ;

CREATE TABLE IF NOT EXISTS soa_items (
    item_id SERIAL PRIMARY KEY,
    soa_id INTEGER NOT NULL REFERENCES statements_of_account(soa_id) ON DELETE CASCADE,
    fee_type_id INTEGER REFERENCES genericreference(seqnum),
    tournament_id INTEGER REFERENCES tournaments(tournament_id) ON DELETE SET NULL,
    description VARCHAR(200) NOT NULL,
    amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE soa_items
ADD COLUMN IF NOT EXISTS tournament_id INTEGER REFERENCES tournaments(tournament_id) ON DELETE SET NULL;

CREATE TABLE IF NOT EXISTS soa_fees (
    fee_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    fee NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    billing_type VARCHAR(30) NOT NULL DEFAULT 'fixed',
    sessions INTEGER,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_by INTEGER REFERENCES users(user_id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE soa_fees
ADD COLUMN IF NOT EXISTS billing_type VARCHAR(30) NOT NULL DEFAULT 'fixed';

ALTER TABLE soa_fees
ADD COLUMN IF NOT EXISTS sessions INTEGER;

ALTER TABLE players
ADD COLUMN IF NOT EXISTS training_fee_id INTEGER REFERENCES soa_fees(fee_id) ON DELETE SET NULL;