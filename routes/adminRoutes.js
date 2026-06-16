const express = require('express');
const router = express.Router();
const adminController = require('../controllers/adminController');

// Apply admin middleware to all routes in this file
router.use(adminController.isAdmin);

router.get('/users', adminController.getUsers);
router.get('/stats', adminController.getStats);
router.post('/quiz', adminController.createQuiz);
router.post('/question', adminController.addQuestion);
router.get('/results', adminController.getResults);

module.exports = router;
