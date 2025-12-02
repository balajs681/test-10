#!/bin/bash

echo "========================================"
echo "Event Tracker Application Setup"
echo "========================================"
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "ERROR: Node.js is not installed"
    echo "Please download and install Node.js from https://nodejs.org/"
    exit 1
fi

echo "✓ Node.js is installed"
node --version
echo ""

# Install dependencies
echo "Installing dependencies..."
npm install

if [ $? -ne 0 ]; then
    echo "ERROR: Failed to install dependencies"
    exit 1
fi

echo ""
echo "✓ Dependencies installed successfully"
echo ""
echo "========================================"
echo "Setup Complete!"
echo "========================================"
echo ""
echo "Next steps:"
echo "1. Ensure MongoDB is running locally or configure MongoDB Atlas"
echo "2. Update .env file with your database URL if needed"
echo "3. Run: npm run dev (for development)"
echo "4. Open jhon.html in your browser"
echo ""
