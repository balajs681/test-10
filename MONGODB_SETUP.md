# MongoDB Setup Guide

## Option 1: MongoDB Atlas (Cloud - Recommended for Beginners)

### Step 1: Create MongoDB Atlas Account
1. Go to https://www.mongodb.com/cloud/atlas
2. Click "Sign Up"
3. Fill in your information
4. Click "Create Account"
5. Verify your email address

### Step 2: Create a Free Cluster
1. Sign in to MongoDB Atlas
2. Click "Build a Cluster"
3. Choose **FREE** tier
4. Select a region closest to you
5. Click "Create Cluster" (takes 2-3 minutes)

### Step 3: Create Database User
1. In the left menu, click "Database Access"
2. Click "Add New Database User"
3. Enter username: `eventtracker`
4. Enter password: `YourStrongPassword123`
5. Click "Add User"

### Step 4: Add IP Address
1. In the left menu, click "Network Access"
2. Click "Add IP Address"
3. Click "Allow Access from Anywhere" (for development)
4. Click "Confirm"

### Step 5: Get Connection String
1. Go back to "Clusters"
2. Click "Connect" button
3. Choose "Connect your application"
4. Copy the connection string
5. It should look like: `mongodb+srv://eventtracker:password@cluster.mongodb.net/event-tracker`

### Step 6: Update .env File
1. Open the `.env` file in your project folder
2. Find the line: `MONGODB_URI=mongodb://localhost:27017/event-tracker`
3. Replace it with your connection string:
   `MONGODB_URI=mongodb+srv://eventtracker:YourStrongPassword123@cluster.mongodb.net/event-tracker`
4. Save the file

---

## Option 2: MongoDB Local Installation

### For Windows:

1. Download MongoDB Community Edition:
   https://www.mongodb.com/try/download/community

2. Run the installer (.msi file)

3. Choose "Complete" installation

4. Install as Windows Service (recommended)

5. MongoDB will start automatically

6. Verify installation by opening PowerShell and running:
   ```bash
   mongosh
   ```

7. Your .env file already has the correct local connection string:
   `MONGODB_URI=mongodb://localhost:27017/event-tracker`

### For Mac:

1. Install Homebrew if not already installed:
   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```

2. Install MongoDB:
   ```bash
   brew tap mongodb/brew
   brew install mongodb-community
   ```

3. Start MongoDB:
   ```bash
   brew services start mongodb-community
   ```

4. Verify:
   ```bash
   mongosh
   ```

### For Linux (Ubuntu):

1. Import the GPG key:
   ```bash
   curl -fsSL https://www.mongodb.org/static/pgp/server-6.0.asc | sudo apt-key add -
   ```

2. Add MongoDB repository:
   ```bash
   echo "deb [ arch=amd64,arm64 ] https://repo.mongodb.org/apt/ubuntu focal/mongodb-org/6.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-6.0.list
   ```

3. Install MongoDB:
   ```bash
   sudo apt-get update
   sudo apt-get install -y mongodb-org
   ```

4. Start MongoDB:
   ```bash
   sudo systemctl start mongod
   ```

5. Verify:
   ```bash
   mongosh
   ```

---

## Testing Your Connection

After setting up MongoDB, test if it's working:

1. Open PowerShell or Command Prompt

2. Run:
   ```bash
   mongosh
   ```

3. You should see a connection prompt

4. Type `exit` to quit

If successful, MongoDB is ready! You can now run the backend server.

---

## Troubleshooting

### "mongosh: command not found"
- MongoDB is not properly installed
- Add MongoDB to your PATH or reinstall

### "connect ECONNREFUSED"
- MongoDB is not running
- Start MongoDB service (mongod or brew services start mongodb-community)

### Connection string not working
- Verify username and password in connection string
- Check IP address is whitelisted in MongoDB Atlas
- Make sure database name matches

### Still having issues?
1. Check MongoDB is running: `net start MongoDB` (Windows)
2. Verify in MongoDB Atlas that cluster is active
3. Check the connection string format
4. Review the backend server logs for errors
