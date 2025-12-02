# Complete Step-by-Step Setup Guide

## 📋 What You'll Do

This guide will take you through setting up the entire Event Tracker application from scratch, step by step.

---

## 🎯 Step 1: Verify Node.js is Installed

### What is Node.js?
Node.js is a runtime that lets you run JavaScript code outside of a browser. We need it to run the backend server.

### Check if You Have It

**Windows:**
1. Open PowerShell or Command Prompt
2. Type: `node --version`
3. You should see a version number like `v18.12.0` or similar

**If you see "command not found" or similar:**

1. Download Node.js from https://nodejs.org/
2. Download the LTS version (Long Term Support)
3. Run the installer
4. Click "Next" through all prompts
5. Choose "Install" when asked
6. Restart your computer
7. Try `node --version` again

---

## 🎯 Step 2: Install Dependencies

This installs all the software packages your app needs.

### Method 1: Using Quick Start Menu (Easiest)

1. Go to your project folder: `c:\Users\mahen\OneDrive\Desktop\test 10\`
2. Right-click in the folder
3. Click "Open in PowerShell"
4. Type: `.\quick-start.bat`
5. Choose option 1 (Install Dependencies)
6. Wait for it to finish (takes 2-5 minutes)

### Method 2: Direct Installation

1. Go to your project folder
2. Open PowerShell there
3. Type: `.\install.bat`
4. Wait for installation to complete

### What It Does
- Downloads Express (web server)
- Downloads MongoDB driver (database connection)
- Downloads other required packages
- Creates a `node_modules` folder

**You'll know it worked when you see a `node_modules` folder in your project directory.**

---

## 🎯 Step 3: Set Up MongoDB

### Choose Your Path

#### Path A: MongoDB Atlas (Cloud - Recommended)
✅ No installation needed  
✅ Free tier available  
✅ Works from anywhere  

**Instructions:**
1. Open `MONGODB_SETUP.md` in your project folder
2. Follow "Option 1: MongoDB Atlas (Cloud)"
3. When done, return here

#### Path B: MongoDB Local
✅ No internet needed after setup  
✅ Faster for development  
⚠️ Needs installation  

**Instructions:**
1. Open `MONGODB_SETUP.md`
2. Follow "Option 2: MongoDB Local Installation" for your OS
3. When done, return here

---

## 🎯 Step 4: Start the Backend Server

### Using Quick Start Menu

1. Open PowerShell in your project folder
2. Type: `.\quick-start.bat`
3. Choose option 2 (Start Backend Server)
4. Wait for message: "Server running on port 5000"
5. ✅ Backend is now running!

### Direct Method

1. Open PowerShell in your project folder
2. Type: `.\start-server.bat`
3. Wait for "Server running on port 5000"

### What It Does
- Starts an Express web server
- Connects to MongoDB
- Listens for requests from the app
- Logs all activities

**You'll know it worked when you see:**
```
Server running on port 5000
MongoDB connected successfully
```

**Note:** Keep this window open while using the app. Don't close it!

---

## 🎯 Step 5: Open the Application

### Using Quick Start Menu

1. Open a NEW PowerShell window (keep the server running)
2. Go to your project folder
3. Type: `.\quick-start.bat`
4. Choose option 3 (Open Application)

### Direct Method

1. Go to your project folder
2. Double-click `jhon.html`
3. It opens in your default browser

### What You'll See
- Beautiful dashboard with input forms
- Statistics showing total events, attendees, etc.
- Ability to record event data
- Table showing all recorded events

---

## 🎯 Step 6: Test the App

1. **Create an Event:**
   - Fill in event name (e.g., "Music Festival 2025")
   - Select event type (e.g., "Cultural Event")
   - Pick a date and time
   - Enter location
   - Click "Record Event"
   - Should see success message

2. **Add Attendance Data:**
   - Enter number of attendees
   - Enter ticket information
   - Click "Save Attendance Data"

3. **Check the Table:**
   - Scroll down to see your event in the table
   - Stats should update automatically

4. **Refresh Page:**
   - Close and reopen jhon.html
   - Your data should still be there!
   - ✅ Data is being saved

---

## ✅ Success Checklist

- [ ] Node.js is installed (checked with `node --version`)
- [ ] Dependencies installed (see `node_modules` folder)
- [ ] MongoDB is set up (tested connection)
- [ ] Backend server running (see "Server running on port 5000")
- [ ] Application opens in browser
- [ ] Can create events
- [ ] Data persists after refresh
- [ ] Dashboard shows statistics

---

## 🚀 Using the App Going Forward

**Every time you want to use the app:**

1. **Start Backend (in one PowerShell window):**
   ```bash
   npm run dev
   ```
   OR
   ```bash
   .\start-server.bat
   ```

2. **Open App (in browser):**
   - Double-click `jhon.html`
   - OR navigate to it in your browser

3. **When Done:**
   - Close your browser tab
   - Stop backend server (press Ctrl+C in PowerShell)

---

## 📞 Troubleshooting

### "npm is not recognized"
- Node.js not properly installed
- Restart computer and try again
- Reinstall Node.js if needed

### "Cannot find MongoDB"
- Make sure MongoDB is running
- For local: Run `mongod` in another terminal
- For Atlas: Check connection string in .env

### "Cannot connect to localhost:5000"
- Backend server not started
- Run `npm run dev` first
- Check that no other app is using port 5000

### "No data saves"
- Check browser console (F12) for errors
- Verify backend is running
- Try reloading the page

### App looks broken/weird
- Hard refresh: Ctrl+Shift+R (Windows) or Cmd+Shift+R (Mac)
- Clear browser cache
- Close all browser tabs with the app and reopen

---

## 📚 File Descriptions

| File | Purpose |
|------|---------|
| `jhon.html` | Main web application (open in browser) |
| `server.js` | Backend server code |
| `package.json` | List of required packages |
| `.env` | Configuration file (MongoDB connection) |
| `install.bat` | Automated dependency installer |
| `start-server.bat` | Automated backend starter |
| `quick-start.bat` | Menu for easy startup |
| `MONGODB_SETUP.md` | MongoDB setup instructions |

---

## 🎓 Learning More

- **Express.js Docs:** https://expressjs.com/
- **MongoDB Docs:** https://docs.mongodb.com/
- **JavaScript Async/Await:** https://developer.mozilla.org/en-US/docs/Learn/JavaScript/Asynchronous/Promises

---

## 💡 Next Steps After Setup

Once everything is working:

1. **Create multiple events** to test the system
2. **Export data to CSV** for analysis
3. **Review the code** to understand how it works
4. **Customize the app** to your needs
5. **Deploy to production** when ready

---

**Need Help?**
- Check the error message carefully
- Search the message online
- Review the relevant section in MONGODB_SETUP.md
- Check browser console (F12 → Console tab)
- Check server logs in the terminal

**Good luck! You've got this! 🎉**
