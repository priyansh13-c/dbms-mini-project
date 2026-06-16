const express = require('express');
const path = require('path');
const session = require('express-session');
const cors = require('cors');
const db = require('./database/db');

async function testDB() {
    try {
        const [rows] = await db.query('SELECT 1');
        console.log('Database Connected!');
    } catch (err) {
        console.error(err);
    }
}

testDB();
// Import Routes
const authRoutes = require('./routes/authRoutes');
const adminRoutes = require('./routes/adminRoutes');
const userRoutes = require('./routes/userRoutes');

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));
app.use(express.static(path.join(__dirname, 'public')));
app.use(express.static(path.join(__dirname, 'views'))); // Serving views as static for simplicity

// Session Configuration
app.use(session({
    secret: 'dbms_mini_project_secret',
    resave: false,
    saveUninitialized: false,
    cookie: { secure: false } // Set to true if using https
}));

// Routes
app.use('/api/auth', authRoutes);
app.use('/api/admin', adminRoutes);
app.use('/api/user', userRoutes);

// Basic Route for testing
app.get('/', (req, res) => {
    res.sendFile(path.join(__dirname, 'views', 'index.html'));
});

// Start Server
app.listen(PORT, () => {
    console.log(`Server is running on http://localhost:${PORT}`);
});
