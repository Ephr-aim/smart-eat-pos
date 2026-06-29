const express = require('express');
const cors = require('cors');
const http = require('http');
const socketIo = require('socket.io');
const path = require('path');
const { Pool } = require('pg');
const fs = require('fs');

const app = express();
const server = http.createServer(app);
const io = socketIo(server, { cors: { origin: "*" } });

app.use(cors());
app.use(express.json());
app.use(express.static(path.join(__dirname, '..', 'public')));

// Database connection - uses DATABASE_URL on Render, falls back to local
const pool = new Pool({
    connectionString: process.env.DATABASE_URL,
    ssl: process.env.DATABASE_URL ? { rejectUnauthorized: false } : false
});

// If DATABASE_URL is not set, use local configuration
if (!process.env.DATABASE_URL) {
    pool.options.user = 'postgres';
    pool.options.password = 'pass@123';
    pool.options.database = 'bulanda_canteen';
    pool.options.host = 'localhost';
    pool.options.port = 5432;
}

pool.connect((err, client, release) => {
    if (err) {
        console.error('Error connecting to database:', err.stack);
    } else {
        console.log('✅ Connected to PostgreSQL database');
        release();
    }
});

app.get('/', (req, res) => {
    res.sendFile(path.join(__dirname, '../public/index.html'));
});

// ============ MENU ENDPOINTS ============
app.get('/api/menu', async (req, res) => {
    try {
        const result = await pool.query('SELECT * FROM menu_items ORDER BY category, name');
        res.json(result.rows);
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Database error' });
    }
});

app.post('/api/menu', async (req, res) => {
    const { name, category, price, description } = req.body;
    try {
        const result = await pool.query(
            'INSERT INTO menu_items (name, category, price, description, available) VALUES ($1, $2, $3, $4, true) RETURNING *',
            [name, category, price, description]
        );
        res.json(result.rows[0]);
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Failed to add menu item' });
    }
});

app.put('/api/menu/:id', async (req, res) => {
    const { id } = req.params;
    const { name, category, price, description } = req.body;
    try {
        await pool.query('UPDATE menu_items SET name = $1, category = $2, price = $3, description = $4 WHERE id = $5', [name, category, price, description, id]);
        res.json({ message: 'Updated' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Failed to update menu item' });
    }
});

app.put('/api/menu/:id/toggle', async (req, res) => {
    const { id } = req.params;
    const { available } = req.body;
    try {
        await pool.query('UPDATE menu_items SET available = $1 WHERE id = $2', [available, id]);
        res.json({ message: 'Toggled' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Failed to toggle menu item' });
    }
});

app.delete('/api/menu/:id', async (req, res) => {
    const { id } = req.params;
    try {
        await pool.query('DELETE FROM menu_items WHERE id = $1', [id]);
        res.json({ message: 'Deleted' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Failed to delete menu item' });
    }
});

// ============ ORDERS ENDPOINTS ============
app.get('/api/orders', async (req, res) => {
    try {
        const ordersResult = await pool.query('SELECT * FROM orders ORDER BY id DESC');
        for (let order of ordersResult.rows) {
            const itemsResult = await pool.query('SELECT * FROM order_items WHERE order_id = $1', [order.id]);
            order.items = itemsResult.rows;
        }
        res.json(ordersResult.rows);
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Database error' });
    }
});

app.post('/api/orders', async (req, res) => {
    const { tableId, customerName, customerPhone, items, orderType, total, containerFee, deliveryFee, subtotal, waiter } = req.body;
    const orderNumber = `ORD-${Date.now()}`;
    try {
        const orderResult = await pool.query(
            `INSERT INTO orders (order_number, table_id, customer_name, customer_phone, total, order_type, status, waiter)
             VALUES ($1, $2, $3, $4, $5, $6, 'pending', $7) RETURNING *`,
            [orderNumber, tableId || 0, customerName, customerPhone || '', total, orderType || 'dine_in', waiter || null]
        );
        const order = orderResult.rows[0];
        for (const item of items) {
            await pool.query(
                `INSERT INTO order_items (order_id, item_name, item_price, quantity, modifiers)
                 VALUES ($1, $2, $3, $4, $5)`,
                [order.id, item.name, item.price, item.quantity, item.modifiers || []]
            );
        }
        io.emit('new_order', order);
        res.json(order);
    } catch (err) {
        console.error('Error creating order:', err);
        res.status(500).json({ error: 'Failed to create order' });
    }
});

app.put('/api/orders/:id', async (req, res) => {
    const { id } = req.params;
    console.log("PUT order:", id);
    const { waiter, tableId, customerName, customerPhone, items, orderType, total } = req.body;
    try {
        await pool.query(
            `UPDATE orders SET
                waiter = $1,
                table_id = $2,
                customer_name = $3,
                customer_phone = $4,
                order_type = $5,
                total = $6,
                updated_at = NOW()
             WHERE id = $7`,
            [waiter, tableId || 0, customerName, customerPhone || '', orderType || 'dine_in', total, id]
        );
        await pool.query('DELETE FROM order_items WHERE order_id = $1', [id]);
        for (const item of items) {
            await pool.query(
                `INSERT INTO order_items (order_id, item_name, item_price, quantity, modifiers)
                 VALUES ($1, $2, $3, $4, $5)`,
                [id, item.name, item.price, item.quantity, item.modifiers || []]
            );
        }
        const result = await pool.query('SELECT * FROM orders WHERE id = $1', [id]);
        const itemsResult = await pool.query('SELECT * FROM order_items WHERE order_id = $1', [id]);
        result.rows[0].items = itemsResult.rows;
        io.emit('order_updated', result.rows[0]);
        res.json(result.rows[0]);
    } catch (err) {
        console.error('PUT order error:', err);
        res.status(500).json({ error: 'Failed to update order' });
    }
});

app.put('/api/orders/:id/status', async (req, res) => {
    const { id } = req.params;
    const { status, paid_by, payment_method, void_reason, amount_paid } = req.body;
    try {
        if (status === 'paid') {
            await pool.query('UPDATE orders SET status = $1, updated_at = NOW(), paid_at = NOW(), paid_by = $2, payment_method = $3, amount_paid = total WHERE id = $4', [status, paid_by || null, payment_method || null, id]);
        } else if (status === 'voided') {
            await pool.query('UPDATE orders SET status = $1, updated_at = NOW(), voided_by = $3, void_reason = $4, voided_at = NOW() WHERE id = $2', [status, id, paid_by || null, void_reason || null]);
        } else if (status === 'partial') {
            await pool.query('UPDATE orders SET status = $1, updated_at = NOW(), amount_paid = $3 WHERE id = $2', [status, id, amount_paid || 0]);
        } else {
            await pool.query('UPDATE orders SET status = $1, updated_at = NOW() WHERE id = $2', [status, id]);
        }
        const result = await pool.query('SELECT * FROM orders WHERE id = $1', [id]);
        io.emit('order_status_changed', result.rows[0]);
        res.json(result.rows[0]);
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Failed to update order' });
    }
});

app.post('/api/orders/:id/void', async (req, res) => {
    const { id } = req.params;
    const { reason } = req.body;
    try {
        const orderResult = await pool.query('SELECT * FROM orders WHERE id = $1', [id]);
        if (orderResult.rows.length === 0) return res.status(404).json({ error: 'Order not found' });
        await pool.query('UPDATE orders SET status = $1, updated_at = NOW() WHERE id = $2', ['voided', id]);
        await pool.query(`INSERT INTO void_logs (order_id, void_type, reason, amount) VALUES ($1, 'void', $2, $3)`, [id, reason, orderResult.rows[0].total]);
        res.json({ message: 'Order voided successfully' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Failed to void order' });
    }
});

app.post('/api/orders/:id/discount', async (req, res) => {
    res.json({ message: 'Discount applied' });
});

// ============ TABLES ENDPOINTS ============
app.get('/api/tables', (req, res) => {
    const tables = [1,2,3,4,5,6,7,8,9,10].map(i => ({ id: i, number: `Table ${i}`, status: "free" }));
    res.json(tables);
});

// ============ USERS/STAFF ENDPOINTS ============
app.get('/api/users', async (req, res) => {
    try {
        const result = await pool.query('SELECT id, username, full_name, role, pin_code, is_active, created_at FROM users ORDER BY id');
        res.json(result.rows);
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Database error' });
    }
});

app.post('/api/users', async (req, res) => {
    const { username, full_name, role, pin_code } = req.body;
    try {
        const result = await pool.query(
            'INSERT INTO users (username, full_name, role, pin_code, is_active, password) VALUES ($1, $2, $3, $4, true, $5) RETURNING *',
            [username, full_name, role, pin_code, pin_code + 'hash']
        );
        res.json(result.rows[0]);
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Failed to add user' });
    }
});

app.put('/api/users/:id', async (req, res) => {
    const { id } = req.params;
    const { full_name, role, pin_code } = req.body;
    try {
        await pool.query('UPDATE users SET full_name = $1, role = $2, pin_code = $3 WHERE id = $4', [full_name, role, pin_code, id]);
        res.json({ message: 'Updated' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Failed to update user' });
    }
});

app.put('/api/users/:id/toggle', async (req, res) => {
    const { id } = req.params;
    const { active } = req.body;
    try {
        await pool.query('UPDATE users SET is_active = $1 WHERE id = $2', [active, id]);
        res.json({ message: 'Toggled' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Failed to toggle user' });
    }
});

app.delete('/api/users/:id', async (req, res) => {
    const { id } = req.params;
    try {
        await pool.query('DELETE FROM users WHERE id = $1', [id]);
        res.json({ message: 'Deleted' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Failed to delete user' });
    }
});

// ============ DISCOUNTS ENDPOINTS ============
app.get('/api/discounts', async (req, res) => {
    try {
        const result = await pool.query('SELECT * FROM discounts ORDER BY id');
        res.json(result.rows);
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Database error' });
    }
});

app.post('/api/discounts', async (req, res) => {
    const { code, description, type, value, valid_until } = req.body;
    try {
        const result = await pool.query(
            'INSERT INTO discounts (code, description, type, value, valid_until, max_uses, active) VALUES ($1, $2, $3, $4, $5, 100, true) RETURNING *',
            [code, description, type, value, valid_until]
        );
        res.json(result.rows[0]);
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Failed to add discount' });
    }
});

app.put('/api/discounts/:id/toggle', async (req, res) => {
    const { id } = req.params;
    const { active } = req.body;
    try {
        await pool.query('UPDATE discounts SET active = $1 WHERE id = $2', [active, id]);
        res.json({ message: 'Toggled' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Failed to toggle discount' });
    }
});

app.delete('/api/discounts/:id', async (req, res) => {
    const { id } = req.params;
    try {
        await pool.query('DELETE FROM discounts WHERE id = $1', [id]);
        res.json({ message: 'Deleted' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Failed to delete discount' });
    }
});

// ============ SYSTEM SETTINGS ENDPOINTS ============
app.get('/api/settings', async (req, res) => {
    try {
        const result = await pool.query('SELECT * FROM system_settings LIMIT 1');
        if (result.rows.length === 0) {
            await pool.query('INSERT INTO system_settings (restaurant_name) VALUES ($1)', ['Smart Eat POS']);
            const newResult = await pool.query('SELECT * FROM system_settings LIMIT 1');
            res.json(newResult.rows[0]);
        } else {
            res.json(result.rows[0]);
        }
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Database error' });
    }
});

app.put('/api/settings', async (req, res) => {
    const { restaurant_name, restaurant_phone, restaurant_email, restaurant_address, receipt_header, receipt_footer, vat_rate, service_charge } = req.body;
    try {
        await pool.query(`UPDATE system_settings SET
            restaurant_name = $1, restaurant_phone = $2, restaurant_email = $3, restaurant_address = $4,
            receipt_header = $5, receipt_footer = $6, vat_rate = $7, service_charge = $8, updated_at = NOW()`,
            [restaurant_name, restaurant_phone, restaurant_email, restaurant_address, receipt_header, receipt_footer, vat_rate, service_charge]);
        res.json({ message: 'Settings updated' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Failed to update settings' });
    }
});

// ============ REPORTS ENDPOINTS ============
app.get('/api/reports/performance', async (req, res) => {
    try {
        const today = new Date().toISOString().split('T')[0];
        const salesResult = await pool.query("SELECT COALESCE(SUM(total), 0) as total FROM orders WHERE status = 'paid' AND DATE(paid_at) = $1", [today]);
        const voidResult = await pool.query("SELECT COUNT(*) as count, COALESCE(SUM(amount), 0) as total FROM void_logs WHERE DATE(created_at) = $1", [today]);
        res.json({ todaySales: salesResult.rows[0].total, voidsToday: voidResult.rows[0].count, voidAmountToday: voidResult.rows[0].total, avgPrepTimeMinutes: 0 });
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Database error' });
    }
});

app.get('/api/reports/waiter-sales', async (req, res) => {
    try {
        const result = await pool.query(`
            SELECT COALESCE(o.waiter, 'Unknown') as waiter_name, COUNT(o.id) as order_count, COALESCE(SUM(o.total), 0) as total_sales
            FROM orders o WHERE o.status = 'paid' GROUP BY o.waiter ORDER BY total_sales DESC
        `);
        res.json(result.rows);
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Database error' });
    }
});

// ============ AUDIT LOGS ============
app.post("/api/audit-logs", async (req, res) => {
    const { user_name, user_role, action, details, ip_address } = req.body;
    try {
        await pool.query(
            "INSERT INTO audit_logs (user_name, user_role, action, details, ip_address) VALUES ($1, $2, $3, $4, $5)",
            [user_name, user_role, action, details, ip_address]
        );
        res.json({ message: "Logged" });
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: "Failed to log" });
    }
});

app.get("/api/audit-logs", async (req, res) => {
    try {
        const result = await pool.query("SELECT * FROM audit_logs ORDER BY created_at DESC LIMIT 500");
        res.json(result.rows);
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: "Database error" });
    }
});

// ============ BACKUP ENDPOINTS ============
app.get('/api/backups', (req, res) => {
    const backupDir = path.join(__dirname, '../backups');
    if (!fs.existsSync(backupDir)) {
        return res.json([]);
    }
    const files = fs.readdirSync(backupDir)
        .filter(f => f.startsWith('smart_eat_backup_') && f.endsWith('.json'))
        .map(f => {
            const stats = fs.statSync(path.join(backupDir, f));
            return { name: f, date: stats.mtime, size: stats.size };
        })
        .sort((a, b) => b.date - a.date);
    res.json(files);
});

app.get('/api/backups/download/:filename', (req, res) => {
    const filepath = path.join(__dirname, '../backups', req.params.filename);
    if (fs.existsSync(filepath)) {
        res.download(filepath);
    } else {
        res.status(404).json({ error: 'File not found' });
    }
});

app.post('/api/backups/create', (req, res) => {
    const { exec } = require('child_process');
    exec('/home/ephraim/smart-eat-pos/scripts/backup.sh', (error, stdout, stderr) => {
        if (error) {
            console.error(error);
            return res.status(500).json({ error: 'Backup failed' });
        }
        res.json({ message: 'Backup created successfully', output: stdout });
    });
});

// ============ WEB SOCKET ============
io.on('connection', (socket) => {
    console.log('Client connected:', socket.id);
    socket.on('disconnect', () => console.log('Client disconnected:', socket.id));
});

const PORT = process.env.PORT || 3000;
server.listen(PORT, "0.0.0.0", () => {
    console.log(`🚀 Server running on http://localhost:${PORT}`);
    console.log(`📦 Database: ${process.env.DATABASE_URL ? 'Render PostgreSQL' : 'Local PostgreSQL'}`);
    console.log(`🍕 Smart Eat POS System Ready`);
});
