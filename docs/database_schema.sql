-- ==========================================
-- Database Schema for n8n Automation Platform
-- ==========================================
-- This file contains all required tables for the 6 workflows
-- ==========================================

-- ==========================================
-- Table: weather_events
-- Purpose: Store weather alert history
-- Used by: Workflow 1 (Weather Alert)
-- ==========================================
CREATE TABLE IF NOT EXISTS weather_events (
    id SERIAL PRIMARY KEY,
    event_date DATE NOT NULL DEFAULT CURRENT_DATE,
    city VARCHAR(100) NOT NULL,
    temperature_kelvin DECIMAL(6,2),
    temperature_celsius DECIMAL(5,2),
    weather_condition VARCHAR(100),
    alert_triggered BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- Table: github_issues
-- Purpose: Track GitHub issues from webhooks
-- Used by: Workflow 2 (GitHub Tracker)
-- ==========================================
CREATE TABLE IF NOT EXISTS github_issues (
    id SERIAL PRIMARY KEY,
    issue_id BIGINT UNIQUE NOT NULL,
    title VARCHAR(500) NOT NULL,
    issue_url TEXT,
    repository VARCHAR(200),
    labels TEXT,
    state VARCHAR(50),
    created_by VARCHAR(100),
    created_at TIMESTAMP,
    received_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- Table: contact_submissions
-- Purpose: Store contact form submissions
-- Used by: Workflow 3 (Contact Form)
-- ==========================================
CREATE TABLE IF NOT EXISTS contact_submissions (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    email VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,
    subject VARCHAR(300),
    ip_address INET,
    confirmation_sent BOOLEAN DEFAULT FALSE,
    admin_notified BOOLEAN DEFAULT FALSE,
    received_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- Table: daily_sales
-- Purpose: Store sales data for daily reports
-- Used by: Workflow 4 (Daily Sales Report)
-- ==========================================
CREATE TABLE IF NOT EXISTS daily_sales (
    id SERIAL PRIMARY KEY,
    sale_date DATE NOT NULL DEFAULT CURRENT_DATE,
    order_id VARCHAR(100) UNIQUE NOT NULL,
    customer_email VARCHAR(200),
    amount DECIMAL(10,2) NOT NULL,
    currency VARCHAR(10) DEFAULT 'EUR',
    product_category VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- Table: health_checks
-- Purpose: Monitor application health
-- Used by: Workflow 5 (Health Monitor)
-- ==========================================
CREATE TABLE IF NOT EXISTS health_checks (
    id SERIAL PRIMARY KEY,
    check_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    service_name VARCHAR(100) NOT NULL,
    status_code INTEGER,
    response_time_ms INTEGER,
    is_healthy BOOLEAN,
    error_message TEXT
);

-- ==========================================
-- Table: user_registrations
-- Purpose: Track new user signups
-- Used by: Workflow 6 (Welcome Flow)
-- ==========================================
CREATE TABLE IF NOT EXISTS user_registrations (
    id SERIAL PRIMARY KEY,
    user_id VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    email VARCHAR(200) NOT NULL,
    plan_type VARCHAR(50),
    registered_at TIMESTAMP,
    welcome_email_sent BOOLEAN DEFAULT FALSE,
    team_notified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- Indexes for Performance Optimization
-- ==========================================
CREATE INDEX IF NOT EXISTS idx_weather_events_date ON weather_events(event_date);
CREATE INDEX IF NOT EXISTS idx_github_issues_received ON github_issues(received_at);
CREATE INDEX IF NOT EXISTS idx_contact_submissions_email ON contact_submissions(email);
CREATE INDEX IF NOT EXISTS idx_sales_date ON daily_sales(sale_date);
CREATE INDEX IF NOT EXISTS idx_health_checks_time ON health_checks(check_time);
CREATE INDEX IF NOT EXISTS idx_user_registrations_email ON user_registrations(email);

-- ==========================================
-- Sample Data (Optional - for testing)
-- ==========================================

-- Sample weather events
INSERT INTO weather_events (city, temperature_kelvin, temperature_celsius, weather_condition, alert_triggered) VALUES
('Paris', 288.15, 15.0, 'Clear Sky', false),
('London', 283.15, 10.0, 'Rainy', true),
('Berlin', 278.15, 5.0, 'Snow', true);

-- Sample GitHub issues
INSERT INTO github_issues (issue_id, title, issue_url, repository, labels, state, created_by, created_at) VALUES
(1001, 'Bug in login flow', 'https://github.com/user/repo/issues/1001', 'user/repo', 'bug, critical', 'open', 'john_dev', CURRENT_TIMESTAMP),
(1002, 'Feature request: Dark mode', 'https://github.com/user/repo/issues/1002', 'user/repo', 'enhancement', 'open', 'jane_user', CURRENT_TIMESTAMP);

-- Sample contact submissions
INSERT INTO contact_submissions (name, email, message, subject, confirmation_sent, admin_notified) VALUES
('John Doe', 'john@example.com', 'I need help with my account', 'Support Request', true, true),
('Jane Smith', 'jane@example.com', 'Great product! Thank you!', 'Feedback', true, true);

-- Sample sales data
INSERT INTO daily_sales (order_id, customer_email, amount, currency, product_category) VALUES
('ORD-001', 'customer1@example.com', 99.99, 'EUR', 'Electronics'),
('ORD-002', 'customer2@example.com', 49.50, 'EUR', 'Books'),
('ORD-003', 'customer3@example.com', 199.99, 'EUR', 'Electronics');

-- Sample health checks
INSERT INTO health_checks (service_name, status_code, response_time_ms, is_healthy, error_message) VALUES
('main-app', 200, 150, true, NULL),
('api-service', 200, 250, true, NULL),
('database', 200, 50, true, NULL);

-- Sample user registrations
INSERT INTO user_registrations (user_id, name, email, plan_type, registered_at, welcome_email_sent, team_notified) VALUES
('usr_001', 'Alice Johnson', 'alice@example.com', 'premium', CURRENT_TIMESTAMP, true, true),
('usr_002', 'Bob Williams', 'bob@example.com', 'free', CURRENT_TIMESTAMP, true, true);
