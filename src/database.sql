-- Create database
CREATE DATABASE smart_eat_pos;

-- Connect to database
\c smart_eat_pos;

-- Users table
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(200) NOT NULL,
    role VARCHAR(50) CHECK (role IN ('admin', 'manager', 'waiter', 'cashier', 'kitchen')) NOT NULL,
    pin_code VARCHAR(10),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Shifts table
CREATE TABLE shifts (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    clock_in TIMESTAMP NOT NULL,
    clock_out TIMESTAMP,
    total_hours DECIMAL(5,2),
    status VARCHAR(20) DEFAULT 'active'
);

-- Orders table
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    order_number VARCHAR(50) UNIQUE NOT NULL,
    table_id INTEGER,
    customer_name VARCHAR(200),
    customer_phone VARCHAR(20),
    total DECIMAL(10,2) NOT NULL,
    tax DECIMAL(10,2) DEFAULT 0,
    discount DECIMAL(10,2) DEFAULT 0,
    status VARCHAR(50) DEFAULT 'pending',
    order_type VARCHAR(50) DEFAULT 'dine_in',
    created_by INTEGER REFERENCES users(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Order items with modifiers
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id),
    item_name VARCHAR(200),
    item_price DECIMAL(10,2),
    quantity INTEGER,
    modifiers TEXT[],
    course_type VARCHAR(50)
);

-- Void/refund logs
CREATE TABLE void_logs (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id),
    voided_by INTEGER REFERENCES users(id),
    void_type VARCHAR(50) CHECK (void_type IN ('void', 'refund', 'discount')),
    reason TEXT,
    amount DECIMAL(10,2),
    approved_by INTEGER REFERENCES users(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Discounts
CREATE TABLE discounts (
    id SERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE,
    description TEXT,
    type VARCHAR(20) CHECK (type IN ('percentage', 'fixed')),
    value DECIMAL(10,2),
    valid_until DATE,
    max_uses INTEGER,
    used_count INTEGER DEFAULT 0
);

-- Insert default users (password = "password123" for all)
-- admin, manager, waiter1, cashier1, kitchen1
INSERT INTO users (username, password, full_name, role, pin_code) VALUES
('admin', '$2b$10$YourHashHere', 'System Admin', 'admin', '1234'),
('manager', '$2b$10$YourHashHere', 'Restaurant Manager', 'manager', '2222'),
('waiter1', '$2b$10$YourHashHere', 'John Waiter', 'waiter', '1111'),
('cashier1', '$2b$10$YourHashHere', 'Mary Cashier', 'cashier', '3333'),
('kitchen1', '$2b$10$YourHashHere', 'Chef James', 'kitchen', '4444');

-- Insert sample discounts
INSERT INTO discounts (code, description, type, value, valid_until, max_uses) VALUES
('WELCOME10', '10% off first order', 'percentage', 10, '2025-12-31', 100),
('FREESHIP', 'Free delivery', 'fixed', 5, '2025-12-31', 50);
