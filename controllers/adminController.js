const pool = require('../database/db');

// Middleware to check if user is admin
exports.isAdmin = (req, res, next) => {
    if (req.session.role === 'admin' && req.session.adminId) {
        next();
    } else {
        res.status(403).json({ error: 'Unauthorized: Admin access required.' });
    }
};

exports.getUsers = async (req, res) => {
    try {
        const [rows] = await pool.query('SELECT user_id, name, email, created_at FROM users');
        res.status(200).json(rows);
    } catch (error) {
        res.status(500).json({ error: 'Database error: ' + error.message });
    }
};

exports.getStats = async (req, res) => {
    try {
        const [[{ totalUsers }]] = await pool.query('SELECT COUNT(*) as totalUsers FROM users');
        const [[{ totalQuizzes }]] = await pool.query('SELECT COUNT(*) as totalQuizzes FROM quizzes');
        res.status(200).json({ totalUsers, totalQuizzes });
    } catch (error) {
        res.status(500).json({ error: 'Database error: ' + error.message });
    }
};

exports.createQuiz = async (req, res) => {
    const { title, description } = req.body;
    const adminId = req.session.adminId;
    try {
        const [result] = await pool.query(
            'INSERT INTO quizzes (title, description, created_by) VALUES (?, ?, ?)',
            [title, description, adminId]
        );
        res.status(201).json({ message: 'Quiz created successfully', quizId: result.insertId });
    } catch (error) {
        res.status(500).json({ error: 'Database error: ' + error.message });
    }
};

exports.addQuestion = async (req, res) => {
    const { quiz_id, question_text, option_a, option_b, option_c, option_d, correct_option } = req.body;
    
    // Start a transaction since we are inserting into multiple tables
    const connection = await pool.getConnection();
    try {
        await connection.beginTransaction();

        // Insert question
        const [qResult] = await connection.query(
            'INSERT INTO questions (quiz_id, question_text) VALUES (?, ?)',
            [quiz_id, question_text]
        );
        const questionId = qResult.insertId;

        // Prepare options array
        const options = [
            { text: option_a, isCorrect: correct_option === 'A' },
            { text: option_b, isCorrect: correct_option === 'B' },
            { text: option_c, isCorrect: correct_option === 'C' },
            { text: option_d, isCorrect: correct_option === 'D' }
        ];

        // Insert options
        for (let opt of options) {
            await connection.query(
                'INSERT INTO options (question_id, option_text, is_correct) VALUES (?, ?, ?)',
                [questionId, opt.text, opt.isCorrect]
            );
        }

        await connection.commit();
        res.status(201).json({ message: 'Question and options added successfully' });
    } catch (error) {
        await connection.rollback();
        res.status(500).json({ error: 'Transaction failed: ' + error.message });
    } finally {
        connection.release();
    }
};

exports.getResults = async (req, res) => {
    try {
        // Query requested in the instructions
        const query = `
            SELECT u.name, q.title, qa.score, qa.attempted_at 
            FROM quiz_attempts qa 
            JOIN users u ON qa.user_id = u.user_id 
            JOIN quizzes q ON qa.quiz_id = q.quiz_id
            ORDER BY qa.attempted_at DESC
        `;
        const [rows] = await pool.query(query);
        res.status(200).json(rows);
    } catch (error) {
        res.status(500).json({ error: 'Database error: ' + error.message });
    }
};
