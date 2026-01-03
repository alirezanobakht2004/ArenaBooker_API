-- Enable UUID support (Postgres)
CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- users
CREATE TABLE app_user (
                          id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                          email VARCHAR(255) NOT NULL UNIQUE,
                          password_hash VARCHAR(255) NOT NULL,
                          roles VARCHAR(255) NOT NULL,
                          created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- facilities
CREATE TABLE facility (
                          id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                          name VARCHAR(120) NOT NULL,
                          sport_type VARCHAR(50) NOT NULL,
                          city VARCHAR(80) NOT NULL,
                          price_per_hour INT NOT NULL,
                          active BOOLEAN NOT NULL DEFAULT TRUE,
                          created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- reservations
CREATE TABLE reservation (
                             id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                             user_id UUID NOT NULL,
                             facility_id UUID NOT NULL,
                             start_time TIMESTAMPTZ NOT NULL,
                             end_time TIMESTAMPTZ NOT NULL,
                             status VARCHAR(30) NOT NULL,
                             created_at TIMESTAMPTZ NOT NULL DEFAULT now(),

                             CONSTRAINT fk_res_user FOREIGN KEY (user_id) REFERENCES app_user(id),
                             CONSTRAINT fk_res_facility FOREIGN KEY (facility_id) REFERENCES facility(id),
                             CONSTRAINT chk_time_order CHECK (end_time > start_time)
);

CREATE INDEX idx_res_user ON reservation(user_id);
CREATE INDEX idx_res_facility ON reservation(facility_id);
CREATE INDEX idx_res_facility_time ON reservation(facility_id, start_time, end_time);
