# 🚀 Complete Setup Guide for RBAC MERN Application

## ✅ What's Already Done
- ✅ Backend dependencies installed
- ✅ Frontend dependencies installed  
- ✅ Environment file created (.env)
- ✅ Vite configuration added
- ✅ Setup scripts created

## 📋 Prerequisites Check

Verify you have these installed:
```bash
node --version    # Should be 18+
npm --version     # Should be 9+
```

## 🗄️ Database Setup (Choose One Option)

### Option A: Local MongoDB (Recommended)
```bash
# macOS with Homebrew
brew tap mongodb/brew
brew install mongodb-community
brew services start mongodb/brew/mongodb-community

# Verify it's running
mongosh --eval "db.adminCommand('ismaster')"
```

### Option B: Docker MongoDB
```bash
docker run -d --name mongodb -p 27017:27017 mongo:6
```

### Option C: MongoDB Atlas (Cloud)
1. Create account at https://www.mongodb.com/atlas
2. Create free cluster
3. Get connection string
4. Update `MONGO_URI` in `backend/.env`

## 🎯 Quick Start (3 Steps)

### 1. Seed Database
```bash
cd backend
npm run seed
```

### 2. Start Backend
```bash
# Terminal 1
./start-backend.sh
# OR manually: cd backend && npm start
```

### 3. Start Frontend  
```bash
# Terminal 2
./start-frontend.sh
# OR manually: cd frontend && npm run dev
```

## 🔐 Demo Login Credentials

After seeding:
- **Admin**: `admin` / `adminpass`
- **Editor**: `editor` / `editorpass`  
- **Viewer**: `viewer` / `viewerpass`

## 🌐 Access URLs

- **Frontend**: http://localhost:5173
- **Backend API**: http://localhost:5000
- **Health Check**: http://localhost:5000/api/health

## 🧪 Testing

```bash
cd backend
npm test              # Run all tests
npm run test:watch    # Watch mode
npm run test:coverage # With coverage
```

## 🔧 Development Mode

```bash
# Backend with auto-restart
cd backend
npm run dev

# Frontend with hot reload  
cd frontend
npm run dev
```

## 📁 Project Structure

```
rbac-mern/
├── backend/           # Express.js API
├── frontend/          # React.js App
├── setup.sh          # Auto setup script
├── start-backend.sh  # Backend starter
├── start-frontend.sh # Frontend starter
└── MONGODB_SETUP.md  # Database setup guide
```

## 🚨 Troubleshooting

### MongoDB Connection Issues
```bash
# Check if MongoDB is running
mongosh --eval "db.adminCommand('ismaster')"

# Start MongoDB service
brew services start mongodb/brew/mongodb-community
```

### Port Already in Use
```bash
# Kill process on port 5000
lsof -ti:5000 | xargs kill -9

# Kill process on port 5173  
lsof -ti:5173 | xargs kill -9
```

### Permission Errors
```bash
# Fix script permissions
chmod +x *.sh
```

## 🎉 Success Indicators

✅ Backend: "Server running on port 5000"
✅ Frontend: "Local: http://localhost:5173"
✅ Database: Seed script completes without errors
✅ Login: Can login with demo credentials