const express = require('express');
const router = express.Router();
const userController = require('../controllers/userController');

// Apply user middleware
router.use(userController.isUser);

router.get('/quizzes', userController.getQuizzes);
router.get('/quiz/:id', userController.getQuizDetails);
router.post('/quiz/submit', userController.submitQuiz);
router.get('/my-attempts', userController.getMyAttempts);

module.exports = router;
