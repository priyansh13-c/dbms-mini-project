const pool = require('../database/db');

// Middleware to check if user is logged in
exports.isUser = (req, res, next) => {
    if (req.session.role === 'user' && req.session.userId) {
        next();
    } else {
        res.status(403).json({ error: 'Unauthorized: User access required.' });
    }
};

exports.getQuizzes = async (req, res) => {
    try {
        const [rows] = await pool.query('SELECT * FROM quizzes ORDER BY created_at DESC');
        res.status(200).json(rows);
    } catch (error) {
        res.status(500).json({ error: 'Database error: ' + error.message });
    }
};

exports.getQuizDetails = async (req, res) => {
    const quizId = req.params.id;
    try {
        // Fetch quiz title and description
        const [[quiz]] = await pool.query('SELECT * FROM quizzes WHERE quiz_id = ?', [quizId]);
        if (!quiz) return res.status(404).json({ error: 'Quiz not found' });

        // Fetch questions for the quiz
        const [questions] = await pool.query('SELECT question_id, question_text FROM questions WHERE quiz_id = ?', [quizId]);

        // Fetch options for each question
        for (let q of questions) {
            const [options] = await pool.query('SELECT option_id, option_text FROM options WHERE question_id = ?', [q.question_id]);
            q.options = options;
        }

        res.status(200).json({ quiz, questions });
    } catch (error) {
        res.status(500).json({ error: 'Database error: ' + error.message });
    }
};

exports.submitQuiz = async (req, res) => {
    const { quiz_id, answers } = req.body; // answers is an object like { questionId: optionId }
    const userId = req.session.userId;
    let score = 0;

    try {
        // Calculate score
        for (let questionId in answers) {
            const optionId = answers[questionId];
            const [[option]] = await pool.query(
                'SELECT is_correct FROM options WHERE option_id = ? AND question_id = ?',
                [optionId, questionId]
            );
            if (option && option.is_correct) {
                score++;
            }
        }

        // Save attempt
        const [result] = await pool.query(
            'INSERT INTO quiz_attempts (user_id, quiz_id, score) VALUES (?, ?, ?)',
            [userId, quiz_id, score]
        );

        res.status(201).json({ message: 'Quiz submitted successfully', score: score });
    } catch (error) {
        res.status(500).json({ error: 'Database error: ' + error.message });
    }
};

exports.getMyAttempts = async (req, res) => {
    const userId = req.session.userId;
    try {
        // Query from instructions
        const query = `
            SELECT q.title, qa.score, qa.attempted_at 
            FROM quiz_attempts qa 
            JOIN quizzes q ON qa.quiz_id = q.quiz_id 
            WHERE qa.user_id = ?
            ORDER BY qa.attempted_at DESC
        `;
        const [rows] = await pool.query(query, [userId]);
        res.status(200).json(rows);
    } catch (error) {
        res.status(500).json({ error: 'Database error: ' + error.message });
    }
};
