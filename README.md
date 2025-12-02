# Event Tracker Application - Setup Guide

## Project Structure

```
event-tracker/
├── jhon.html              # Frontend web application
├── server.js              # Express.js backend server
├── package.json          # Node.js dependencies
├── .env                  # Environment variables
└── README.md             # This file
```

## Prerequisites

Before running this application, ensure you have installed:

1. **Node.js** (v14 or higher)
   - Download from: https://nodejs.org/
   - Verify installation: `node --version` and `npm --version`

2. **MongoDB** (Local or Cloud)
   - Local: https://docs.mongodb.com/manual/installation/
   - Cloud: MongoDB Atlas (https://www.mongodb.com/cloud/atlas)

## Installation Steps

### 1. Install Dependencies

```bash
npm install
```

This will install all required packages:
- Express.js - Web server framework
- Mongoose - MongoDB object modeling
- CORS - Cross-Origin Resource Sharing
- dotenv - Environment variable management
- bcryptjs - Password hashing (for future auth features)
- jsonwebtoken - JWT authentication

### 2. Configure Environment Variables

Edit the `.env` file and update:

```env
MONGODB_URI=mongodb://localhost:27017/event-tracker
PORT=5000
NODE_ENV=development
JWT_SECRET=your_jwt_secret_key_here
API_BASE_URL=http://localhost:5000
```

**For MongoDB Atlas (Cloud):**
```env
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/event-tracker
```

### 3. Start MongoDB

**Local MongoDB:**
```bash
mongod
```

**MongoDB Atlas:** Skip this step (cloud-hosted)

### 4. Start the Backend Server

```bash
# Development mode (with auto-restart)
npm run dev

# Production mode
npm start
```

The server will run on `http://localhost:5000`

### 5. Access the Frontend

Open `jhon.html` in your web browser or serve it with a local server:

```bash
# Using Python 3
python -m http.server 8000

# Using Node.js http-server
npx http-server
```

Then navigate to `http://localhost:8000/jhon.html`

## API Endpoints

### Events Management

- **GET** `/api/events` - Get all events
- **GET** `/api/events/:id` - Get single event
- **POST** `/api/events` - Create new event
- **PUT** `/api/events/:id` - Update event
- **DELETE** `/api/events/:id` - Delete event

### Analytics

- **GET** `/api/analytics` - Get event analytics and statistics
- **GET** `/api/events/range/:startDate/:endDate` - Get events by date range

### Data Export

- **GET** `/api/export/csv` - Export all events as CSV

### Health Check

- **GET** `/api/health` - Server status

## Features

### Data Collection
- ✅ Event Information (name, type, date, location)
- ✅ Attendance Metrics (attendees, tickets, pricing)
- ✅ Engagement & Feedback (satisfaction, social media metrics)
- ✅ Performance Metrics (revenue, costs, profit)
- ✅ Participant Experience (ratings for various aspects)
- ✅ Event Outcomes (achievements, challenges, improvements)

### Analytics Dashboard
- ✅ Total events recorded
- ✅ Total attendees across events
- ✅ Average satisfaction rating
- ✅ Total revenue generated
- ✅ Event breakdown by type
- ✅ Data visualization

### Data Management
- ✅ View all event records in a table
- ✅ Export data to CSV format
- ✅ Delete individual events
- ✅ Clear all data
- ✅ Real-time data sync with backend

## Troubleshooting

### "Cannot connect to MongoDB"
- Ensure MongoDB is running
- Check MONGODB_URI in .env file
- Verify network connectivity

### "Cannot reach localhost:5000"
- Ensure backend server is running
- Check if port 5000 is available
- Look for error messages in terminal

### "CORS error"
- CORS is configured on the backend
- Ensure you're accessing from correct origin
- Check browser console for specific error

### Frontend not updating
- Hard refresh browser (Ctrl+Shift+R)
- Check browser console for errors
- Verify API_BASE_URL matches backend URL

## Development

### Running Tests
```bash
npm test
```

### Development Mode with Auto-Restart
```bash
npm run dev
```

### Debug Mode
```bash
node --inspect server.js
```

## Production Deployment

### Build for Production
```bash
NODE_ENV=production npm start
```

### Environment Variables for Production
- Update .env with production database URL
- Use strong JWT_SECRET
- Set NODE_ENV=production
- Configure CORS for production domain

### Recommended Hosting
- **Backend**: Heroku, AWS EC2, DigitalOcean
- **Database**: MongoDB Atlas
- **Frontend**: Netlify, Vercel, GitHub Pages

## Database Schema

### Event Document
```javascript
{
  _id: ObjectId,
  eventName: String,
  eventType: String (enum: ['cultural', 'sports', 'festival', 'workshop', 'competition']),
  eventDate: Date,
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
  createdAt: Date,
  updatedAt: Date
}
```

## Future Enhancements

- User authentication and authorization
- Advanced analytics and reporting
- Real-time notifications
- Mobile app
- Integration with calendar APIs
- Automated reporting email
- Multiple user roles (admin, organizer, participant)
- Advanced filtering and search
- Data visualization charts
- API rate limiting and security

## Support

For issues or questions:
1. Check the troubleshooting section
2. Review error messages in console
3. Check server logs for backend errors
4. Verify all configuration settings

## License

MIT License - Feel free to use and modify as needed.

## Author

Created for Event Data Tracking and Analysis

---

**Last Updated:** November 2024
