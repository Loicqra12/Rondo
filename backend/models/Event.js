const mongoose = require('mongoose');

const EventSchema = new mongoose.Schema({
    title: {
        type: String,
        required: true,
        trim: true
    },
    description: {
        type: String,
        required: true
    },
    location: {
        type: {
            type: String,
            enum: ['Point'],
            default: 'Point'
        },
        coordinates: {
            type: [Number], // [longitude, latitude]
            required: true
        },
        address: String
    },
    category: {
        type: String,
        enum: ['Chill', 'Maquis', 'Boîte', 'PleinAir', 'Lounge'],
        required: true
    },
    creator: {
        type: mongoose.Schema.Types.ObjectId,
        ref: 'User',
        required: true
    },
    date: {
        type: Date,
        default: Date.now
    },
    imageUrl: {
        type: String,
        default: ''
    }
});

// Create index for geospatial queries
EventSchema.index({ location: '2dsphere' });

module.exports = mongoose.model('Event', EventSchema);
