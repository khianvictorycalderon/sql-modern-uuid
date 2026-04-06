-- MySQL table creation
CREATE TABLE users (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    name VARCHAR(100) NOT NULL,
    age INT
);

-- PostgreSQL table creation
CREATE EXTENSION IF NOT EXISTS pgcrypto;
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100) NOT NULL,
    age INT
);

-- Insert sample data (For both)
INSERT INTO users (name, age) VALUES
    ('Alice Johnson', 28),
    ('Brian Smith', 35),
    ('Carla Reyes', 22),
    ('David Kim', 40),
    ('Eva Martinez', 31),
    ('Frank Liu', 27),
    ('Grace Patel', 29),
    ('Henry Thompson', 33),
    ('Isla Roberts', 24),
    ('Jack Wilson', 38);

-- Select everything
SELECT * FROM users;