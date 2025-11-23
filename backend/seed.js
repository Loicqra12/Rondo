require('dotenv').config();
const mongoose = require('mongoose');
const User = require('./models/User');
const Event = require('./models/Event');

const MONGO_URI = process.env.MONGO_URI;

// Seed Data
const users = [
    {
        username: 'rondo_admin',
        email: 'admin@rondo.ci',
        password: '$2a$10$abcdefghijklmnopqrstuv', // fake hash
        role: 'pro'
    }
];

const events = [
    {
        title: 'Soirée Chill @ Sky Bar',
        description: 'Ambiance décontractée avec vue panoramique sur Abidjan',
        location: {
            type: 'Point',
            coordinates: [-4.0083, 5.3600], // Zone 4
            address: 'Zone 4, Abidjan'
        },
        category: 'Lounge',
        imageUrl: ''
    },
    {
        title: 'Maquis Chez Fatou',
        description: 'Attiéké poisson grillé et ambiance locale',
        location: {
            type: 'Point',
            coordinates: [-4.0100, 5.3650], // Marcory
            address: 'Marcory Résidentiel, Abidjan'
        },
        category: 'Maquis',
        imageUrl: ''
    },
    {
        title: 'Terrasse Open Air',
        description: 'DJ set et cocktails sous les étoiles',
        location: {
            type: 'Point',
            coordinates: [-3.9900, 5.3480], // Cocody
            address: 'Cocody II Plateaux, Abidjan'
        },
        category: 'PleinAir',
        imageUrl: ''
    },
    {
        title: 'Le Hideout',
        description: 'Boîte de nuit exclusive avec les meilleurs DJs',
        location: {
            type: 'Point',
            coordinates: [-4.0200, 5.3400], // Plateau
            address: 'Plateau, Abidjan'
        },
        category: 'Boîte',
        imageUrl: ''
    },
    {
        title: 'Beach Vibes',
        description: 'Chill à la plage avec musique live',
        location: {
            type: 'Point',
            coordinates: [-4.0450, 5.2850], // Assinie (approximatif)
            address: 'Grand-Bassam, Abidjan'
        },
        category: 'Chill',
        imageUrl: ''
    }
];

async function seedDatabase() {
    try {
        // Connect to MongoDB
        await mongoose.connect(MONGO_URI);
        console.log('✅ Connected to MongoDB');

        // Clear existing data
        await User.deleteMany({});
        await Event.deleteMany({});
        console.log('🗑️  Cleared existing data');

        // Insert users
        const createdUsers = await User.insertMany(users);
        console.log(`👥 Created ${createdUsers.length} users`);

        // Attach creator ID to events
        const eventsWithCreator = events.map(event => ({
            ...event,
            creator: createdUsers[0]._id
        }));

        // Insert events
        const createdEvents = await Event.insertMany(eventsWithCreator);
        console.log(`📍 Created ${createdEvents.length} events`);

        console.log('\n🎉 Seed data successfully created!');
        process.exit(0);
    } catch (error) {
        console.error('❌ Error seeding database:', error.message);
        process.exit(1);
    }
}

seedDatabase();
