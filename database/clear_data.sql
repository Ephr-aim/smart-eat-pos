-- Clear all transactional data, keep structure and reference data
TRUNCATE orders CASCADE;
TRUNCATE order_items CASCADE;
TRUNCATE shifts CASCADE;
TRUNCATE shift_transactions CASCADE;
TRUNCATE audit_logs CASCADE;
TRUNCATE void_logs CASCADE;

-- Remove all non-admin users (keep only default admin)
DELETE FROM users WHERE role != 'admin';

-- Reset sequences
ALTER SEQUENCE orders_id_seq RESTART WITH 1;
ALTER SEQUENCE order_items_id_seq RESTART WITH 1;

-- Reset shift tracking
UPDATE system_settings SET updated_at = NOW() WHERE id = 1;

SELECT 'Data cleared successfully. Menu and admin account preserved.' as status;
