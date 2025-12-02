const express = require('express');
const mongoose = require('mongoose');
const cors = require('cors');
const dotenv = require('dotenv');
const path = require('path');

dotenv.config();

const app = express();

// Middleware
app.use(cors());
app.use(express.json());
app.use(express.static(path.join(__dirname, 'public')));

// MongoDB Connection
mongoose.connect(process.env.MONGODB_URI || 'mongodb://localhost:27017/event-tracker', {
    useNewUrlParser: true,
    useUnifiedTopology: true,
})
.then(() => console.log('MongoDB connected successfully'))
.catch(err => console.log('MongoDB connection error:', err));

// Event Schema
const eventSchema = new mongoose.Schema({
    eventName: {
        type: String,
        required: true
    },
    eventType: {
        type: String,
        enum: ['cultural', 'sports', 'festival', 'workshop', 'competition'],
        required: true
    },
    eventDate: {
        type: Date,
        required: true
    },
    eventTime: String,
    eventLocation: String,
    attendance: {
        totalAttendees: Number,
        totalTickets: Number,
        ticketPrice: Number,
        ageGroup: Number,
        attendeeNotes: String,
        recordedAt: Date
    },
    engagement: {
        satisfactionRate: Number,
        socialMediaEngagement: Number,
        feedbackCount: Number,
        generalFeedback: String,
        recordedAt: Date
    },
    performance: {
        revenueGenerated: Number,
        costsIncurred: Number,
        profit: Number,
        participationRate: Number,
        performanceNotes: String,
        recordedAt: Date
    },
    experience: {
        easeOfRegistration: Number,
        venueRating: Number,
        programQuality: Number,
        staffRating: Number,
        averageRating: Number,
        recordedAt: Date
    },
    outcomes: {
        keyOutcomes: String,
        challenges: String,
        improvements: String,
        recordedAt: Date
    },
    createdAt: {
        type: Date,
        default: Date.now
    },
    updatedAt: {
        type: Date,
        default: Date.now
    }
});

const Event = mongoose.model('Event', eventSchema);

// Routes

// GET all events
app.get('/api/events', async (req, res) => {
    try {
        const events = await Event.find().sort({ createdAt: -1 });
        res.json(events);
    } catch (error) {
        res.status(500).json({ error: error.message });
    }
});

// GET single event
app.get('/api/events/:id', async (req, res) => {
    try {
        const event = await Event.findById(req.params.id);
        if (!event) return res.status(404).json({ error: 'Event not found' });
        res.json(event);
    } catch (error) {
        res.status(500).json({ error: error.message });
    }
});

// POST create event
app.post('/api/events', async (req, res) => {
    try {
        const newEvent = new Event(req.body);
        const savedEvent = await newEvent.save();
        res.status(201).json(savedEvent);
    } catch (error) {
        res.status(400).json({ error: error.message });
    }
});

// PUT update event
app.put('/api/events/:id', async (req, res) => {
    try {
        req.body.updatedAt = new Date();
        const updatedEvent = await Event.findByIdAndUpdate(
            req.params.id,
            req.body,
            { new: true }
        );
        if (!updatedEvent) return res.status(404).json({ error: 'Event not found' });
        res.json(updatedEvent);
    } catch (error) {
        res.status(400).json({ error: error.message });
    }
});

// DELETE event
app.delete('/api/events/:id', async (req, res) => {
    try {
        const deletedEvent = await Event.findByIdAndDelete(req.params.id);
        if (!deletedEvent) return res.status(404).json({ error: 'Event not found' });
        res.json({ message: 'Event deleted successfully' });
    } catch (error) {
        res.status(500).json({ error: error.message });
    }
});

// GET analytics
app.get('/api/analytics', async (req, res) => {
    try {
        const events = await Event.find();
        
        const analytics = {
            totalEvents: events.length,
            totalAttendees: 0,
            totalRevenue: 0,
            averageSatisfaction: 0,
            eventsByType: {},
            totalProfit: 0
        };

        let satisfactionSum = 0;
        let satisfactionCount = 0;

        events.forEach(event => {
            // Count attendees
            if (event.attendance) {
                analytics.totalAttendees += event.attendance.totalAttendees || 0;
            }

            // Count revenue
            if (event.performance) {
                analytics.totalRevenue += event.performance.revenueGenerated || 0;
                analytics.totalProfit += event.performance.profit || 0;
            }

            // Calculate average satisfaction
            if (event.engagement) {
                satisfactionSum += event.engagement.satisfactionRate || 0;
                satisfactionCount++;
            }

            // Count by type
            analytics.eventsByType[event.eventType] = 
                (analytics.eventsByType[event.eventType] || 0) + 1;
        });

        analytics.averageSatisfaction = satisfactionCount > 0 
            ? Math.round(satisfactionSum / satisfactionCount) 
            : 0;

        res.json(analytics);
    } catch (error) {
        res.status(500).json({ error: error.message });
    }
});

// GET events by date range
app.get('/api/events/range/:startDate/:endDate', async (req, res) => {
    try {
        const events = await Event.find({
            eventDate: {
                $gte: new Date(req.params.startDate),
                $lte: new Date(req.params.endDate)
            }
        });
        res.json(events);
    } catch (error) {
        res.status(500).json({ error: error.message });
    }
});

// Export data as CSV
app.get('/api/export/csv', async (req, res) => {
    try {
        const events = await Event.find();
        
        let csv = 'Event Name,Type,Date,Location,Total Attendees,Satisfaction Rate,Revenue,Profit\n';
        
        events.forEach(event => {
            const attendance = event.attendance?.totalAttendees || 'N/A';
            const satisfaction = event.engagement?.satisfactionRate || 'N/A';
            const revenue = event.performance?.revenueGenerated || 'N/A';
            const profit = event.performance?.profit || 'N/A';
            
            csv += `"${event.eventName}","${event.eventType}","${event.eventDate}","${event.eventLocation}",${attendance},${satisfaction},${revenue},${profit}\n`;
        });
        
        res.header('Content-Type', 'text/csv');
        res.header('Content-Disposition', 'attachment; filename=events.csv');
        res.send(csv);
    } catch (error) {
        res.status(500).json({ error: error.message });
    }
});

// Health check
app.get('/api/health', (req, res) => {
    res.json({ status: 'Server is running', timestamp: new Date() });
});

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`);
});
