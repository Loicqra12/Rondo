const express = require('express');
const router = express.Router();
const Event = require('../models/Event');
// Middleware to verify token (Mock for now, should be implemented properly)
const auth = require('../middleware/auth');

// @route   GET /api/events
// @desc    Get all events
// @access  Public
router.get('/', async (req, res) => {
    try {
        const events = await Event.find().populate('creator', 'username avatar');
        res.json(events);
    } catch (err) {
        console.error(err.message);
        res.status(500).send('Server Error');
    }
});

// @route   POST /api/events
// @desc    Create a new event
// @access  Private
router.post('/', auth, async (req, res) => {
    try {
        const newEvent = new Event({
            title: req.body.title,
            description: req.body.description,
            location: req.body.location,
            category: req.body.category,
            creator: req.user.id, // From auth middleware
            imageUrl: req.body.imageUrl
        });

        const event = await newEvent.save();
        res.json(event);
    } catch (err) {
        console.error(err.message);
        res.status(500).send('Server Error');
    }
});

module.exports = router;
