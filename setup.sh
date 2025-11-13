#!/bin/bash

echo "🚀 Setting up RBAC MERN Application..."

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js 18+ from https://nodejs.org/"
    exit 1
fi

echo "✅ Node.js version: $(node --version)"

# Install backend dependencies
echo "📦 Installing backend dependencies..."
cd backend
npm install

# Install frontend dependencies
echo "📦 Installing frontend dependencies..."
cd ../frontend
npm install

echo "✅ All dependencies installed successfully!"

echo ""
echo "🔧 Next steps:"
echo "1. Install MongoDB locally or use Docker"
echo "2. Start MongoDB service"
echo "3. Run 'npm run seed' in backend folder to create test users"
echo "4. Run 'npm start' in backend folder to start the server"
echo "5. Run 'npm run dev' in frontend folder to start the React app"
echo ""
echo "📋 Demo credentials after seeding:"
echo "   Admin: admin / adminpass"
echo "   Editor: editor / editorpass" 
echo "   Viewer: viewer / viewerpass"