const express = require('express');
const cors = require('cors');
const http = require('http');
const socketIo = require('socket.io');
const { Pool } = require('pg');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');

const app = express();
const server = http.createServer(app);
const io = socketIo(server, { cors: { origin: "*" } });

app.use(cors());
app.use(express.json());
app.use(express.static('public'));

// PostgreSQL connection
const pool = new Pool({
    user: 'postgres',
    password: 'postgres',
    host: 'localhost',
    port: 5432,
    database: 'smart_eat_pos'
});

// Middleware to verify JWT
const verifyToken = (req, res, next) => {
    const token = req.headers['authorization'];
    if (!token) return res.status(401).json({ error: 'No token provided' });
    
    jwt.verify(token, 'your_jwt_secret', (err, decoded) => {
        if (err) return res.status(401).json({ error: 'Invalid token' });
        req.userId = decoded.userId;
        req.userRole = decoded.role;
        next();
    });
};

// Login endpoint
app.post('/api/login', async (req, res) => {
    const { username, password } = req.body;
    const result = await pool.query('SELECT * FROM users WHERE username = $1', [username]);
    
    if (result.rows.length === 0) {
        return res.status(401).json({ error: 'Invalid credentials' });
    }
    
    const user = result.rows[0];
    const validPassword = await bcrypt.compare(password, user.password);
    
    if (!validPassword) {
        return res.status(401).json({ error: 'Invalid credentials' });
    }
    
    const token = jwt.sign({ userId: user.id, role: user.role }, 'your_jwt_secret', { expiresIn: '24h' });
    res.json({ token, user: { id: user.id, username: user.username, full_name: user.full_name, role: user.role } });
});

// Clock in/out
app.post('/api/shifts/clockin', verifyToken, async (req, res) => {
    const result = await pool.query(
        'INSERT INTO shifts (user_id, clock_in) VALUES ($1, NOW()) RETURNING *',
        [req.userId]
    );
    res.json(result.rows[0]);
});

app.post('/api/shifts/clockout', verifyToken, async (req, res) => {
    await pool.query(
        `UPDATE shifts SET clock_out = NOW(), 
         total_hours = EXTRACT(EPOCH FROM (NOW() - clock_in))/3600 
         WHERE user_id = $1 AND status = 'active'`,
        [req.userId]
    );
    res.json({ message: 'Clocked out' });
});

// Get current shift
app.get('/api/shifts/current', verifyToken, async (req, res) => {
    const result = await pool.query(
        'SELECT * FROM shifts WHERE user_id = $1 AND status = "active"',
        [req.userId]
    );
    res.json(result.rows[0] || null);
});

// Get sales per waiter
app.get('/api/reports/waiter-sales', verifyToken, async (req, res) => {
    const result = await pool.query(`
        SELECT u.full_name, u.username, COUNT(o.id) as order_count, SUM(o.total) as total_sales
        FROM orders o
        JOIN users u ON o.created_by = u.id
        WHERE o.status = 'paid'
        GROUP BY u.id
        ORDER BY total_sales DESC
    `);
    res.json(result.rows);
});

// Create order with discount
app.post('/api/orders', verifyToken, async (req, res) => {
    const { tableId, customerName, customerPhone, items, discountCode, orderType } = req.body;
    
    let subtotal = items.reduce((sum, item) => sum + (item.price * item.quantity), 0);
    let tax = subtotal * 0.16;
    let discount = 0;
    let discountDetails = null;
    
    // Apply discount if code provided
    if (discountCode) {
        const discountResult = await pool.query(
            'SELECT * FROM discounts WHERE code = $1 AND valid_until >= CURRENT_DATE AND used_count < max_uses',
            [discountCode]
        );
        
        if (discountResult.rows.length > 0) {
            const disc = discountResult.rows[0];
            if (disc.type === 'percentage') {
                discount = subtotal * (disc.value / 100);
            } else {
                discount = disc.value;
            }
            discountDetails = disc;
            
            await pool.query('UPDATE discounts SET used_count = used_count + 1 WHERE id = $1', [disc.id]);
        }
    }
    
    const total = subtotal + tax - discount;
    const orderNumber = `ORD-${Date.now()}`;
    
    const orderResult = await pool.query(
        `INSERT INTO orders (order_number, table_id, customer_name, customer_phone, total, tax, discount, status, order_type, created_by)
         VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10) RETURNING *`,
        [orderNumber, tableId, customerName, customerPhone, total, tax, discount, 'pending', orderType || 'dine_in', req.userId]
    );
    
    const order = orderResult.rows[0];
    
    for (const item of items) {
        await pool.query(
            `INSERT INTO order_items (order_id, item_name, item_price, quantity, modifiers, course_type)
             VALUES ($1, $2, $3, $4, $5, $6)`,
            [order.id, item.name, item.price, item.quantity, item.modifiers || [], item.course_type || null]
        );
    }
    
    io.emit('new_order', order);
    res.json(order);
});

// Void/Refund order
app.post('/api/orders/:id/void', verifyToken, async (req, res) => {
    const { id } = req.params;
    const { reason, voidType } = req.body;
    
    // Check if user is authorized (admin or manager only)
    if (!['admin', 'manager'].includes(req.userRole)) {
        return res.status(403).json({ error: 'Only admin/manager can void orders' });
    }
    
    const order = await pool.query('SELECT * FROM orders WHERE id = $1', [id]);
    if (order.rows.length === 0) {
        return res.status(404).json({ error: 'Order not found' });
    }
    
    await pool.query(
        `INSERT INTO void_logs (order_id, voided_by, void_type, reason, amount)
         VALUES ($1, $2, $3, $4, $5)`,
        [id, req.userId, voidType, reason, order.rows[0].total]
    );
    
    await pool.query('UPDATE orders SET status = $1 WHERE id = $2', ['voided', id]);
    
    io.emit('order_voided', { orderId: id, reason });
    res.json({ message: 'Order voided successfully' });
});

// Apply discount to order
app.post('/api/orders/:id/discount', verifyToken, async (req, res) => {
    const { id } = req.params;
    const { discountCode, approvedBy } = req.body;
    
    const order = await pool.query('SELECT * FROM orders WHERE id = $1', [id]);
    if (order.rows.length === 0) {
        return res.status(404).json({ error: 'Order not found' });
    }
    
    const discountResult = await pool.query(
        'SELECT * FROM discounts WHERE code = $1',
        [discountCode]
    );
    
    if (discountResult.rows.length === 0) {
        return res.status(404).json({ error: 'Discount code not found' });
    }
    
    const discount = discountResult.rows[0];
    let discountAmount = 0;
    
    if (discount.type === 'percentage') {
        discountAmount = order.rows[0].total * (discount.value / 100);
    } else {
        discountAmount = discount.value;
    }
    
    await pool.query(
        `INSERT INTO void_logs (order_id, voided_by, void_type, reason, amount, approved_by)
         VALUES ($1, $2, 'discount', $3, $4, $5)`,
        [id, req.userId, `Discount applied: ${discountCode}`, discountAmount, approvedBy]
    );
    
    const newTotal = order.rows[0].total - discountAmount;
    await pool.query('UPDATE orders SET total = $1, discount = $2 WHERE id = $3', [newTotal, discountAmount, id]);
    
    res.json({ message: 'Discount applied', newTotal });
});

// Get all orders with filters
app.get('/api/orders', verifyToken, async (req, res) => {
    const { status, startDate, endDate } = req.query;
    let query = 'SELECT * FROM orders';
    let params = [];
    
    if (status || startDate) {
        query += ' WHERE';
        if (status) {
            params.push(status);
            query += ` status = $${params.length}`;
        }
        if (startDate && endDate) {
            if (status) query += ' AND';
            params.push(startDate, endDate);
            query += ` created_at BETWEEN $${params.length-1} AND $${params.length}`;
        }
    }
    
    query += ' ORDER BY created_at DESC';
    const result = await pool.query(query, params);
    
    // Get items for each order
    for (const order of result.rows) {
        const items = await pool.query('SELECT * FROM order_items WHERE order_id = $1', [order.id]);
        order.items = items.rows;
    }
    
    res.json(result.rows);
});

// Update order status
app.put('/api/orders/:id/status', verifyToken, async (req, res) => {
    const { id } = req.params;
    const { status } = req.body;
    
    await pool.query('UPDATE orders SET status = $1, updated_at = NOW() WHERE id = $2', [status, id]);
    const order = await pool.query('SELECT * FROM orders WHERE id = $1', [id]);
    
    io.emit('order_status_changed', order.rows[0]);
    res.json(order.rows[0]);
});

// Get performance metrics
app.get('/api/reports/performance', verifyToken, async (req, res) => {
    const today = new Date().toISOString().split('T')[0];
    
    const totalSales = await pool.query(
        "SELECT COALESCE(SUM(total), 0) as total FROM orders WHERE status = 'paid' AND DATE(created_at) = $1",
        [today]
    );
    
    const avgPrepTime = await pool.query(`
        SELECT AVG(EXTRACT(EPOCH FROM (updated_at - created_at))/60) as avg_minutes
        FROM orders WHERE status IN ('ready', 'paid')
    `);
    
    const voidCount = await pool.query(
        "SELECT COUNT(*) as count, COALESCE(SUM(amount), 0) as total FROM void_logs WHERE DATE(created_at) = $1",
        [today]
    );
    
    res.json({
        todaySales: totalSales.rows[0].total,
        avgPrepTimeMinutes: avgPrepTime.rows[0].avg_minutes || 0,
        voidsToday: voidCount.rows[0].count,
        voidAmountToday: voidCount.rows[0].total
    });
});

// Get menu (from memory for now)
const menu = [
    { id: 1, name: "Margherita Pizza", price: 1299, category: "Pizza", prep_time: 15 },
    { id: 2, name: "Pepperoni Pizza", price: 1499, category: "Pizza", prep_time: 15 },
    { id: 3, name: "Caesar Salad", price: 899, category: "Salad", prep_time: 8 },
    { id: 4, name: "Burger", price: 1099, category: "Main", prep_time: 12 },
    { id: 5, name: "Coke", price: 299, category: "Drinks", prep_time: 2 }
];

app.get('/api/menu', (req, res) => res.json(menu));
app.get('/api/tables', (req, res) => res.json([
    { id: 1, number: "Table 1", status: "free", seats: 4 },
    { id: 2, number: "Table 2", status: "occupied", seats: 2 },
    { id: 3, number: "Table 3", status: "free", seats: 4 },
    { id: 4, number: "Table 4", status: "free", seats: 6 }
]));

// WebSocket
io.on('connection', (socket) => {
    console.log('Client connected:', socket.id);
    socket.on('disconnect', () => console.log('Client disconnected:', socket.id));
});

const PORT = 5000;
server.listen(PORT, () => console.log(`🚀 Server on http://localhost:${PORT}`));
