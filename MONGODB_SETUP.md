# MongoDB Setup Guide

## Option 1: Install MongoDB Locally (Recommended)

### For macOS:
```bash
# Install Homebrew if not installed
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Install MongoDB
brew tap mongodb/brew
brew install mongodb-community

# Start MongoDB
brew services start mongodb/brew/mongodb-community
```

### For Windows:
1. Download MongoDB Community Server from https://www.mongodb.com/try/download/community
2. Run the installer and follow the setup wizard
3. Start MongoDB service from Services or run `mongod` in command prompt

### For Linux (Ubuntu/Debian):
```bash
# Import MongoDB public key
wget -qO - https://www.mongodb.org/static/pgp/server-6.0.asc | sudo apt-key add -

# Add MongoDB repository
echo "deb [ arch=amd64,arm64 ] https://repo.mongodb.org/apt/ubuntu focal/mongodb-org/6.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-6.0.list

# Install MongoDB
sudo apt-get update
sudo apt-get install -y mongodb-org

# Start MongoDB
sudo systemctl start mongod
sudo systemctl enable mongod
```

## Option 2: Use Docker

```bash
# Install Docker Desktop from https://www.docker.com/products/docker-desktop

# Run MongoDB container
docker run -d --name mongodb -p 27017:27017 mongo:6

# Or use the provided docker-compose.yml
cd backend
docker compose up -d mongo
```

## Option 3: Use MongoDB Atlas (Cloud)

1. Go to https://www.mongodb.com/atlas
2. Create a free account
3. Create a new cluster
4. Get connection string
5. Update MONGO_URI in .env file with your Atlas connection string

## Verify Installation

```bash
# Test MongoDB connection
mongosh --eval "db.adminCommand('ismaster')"
```