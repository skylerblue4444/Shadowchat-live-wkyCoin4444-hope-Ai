#!/bin/bash

# ShadowChat v111 Enterprise - 1-Click Startup Script
# This script handles everything needed to run the application

set -e

echo "🚀 ShadowChat v111 Enterprise - Starting..."
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo -e "${RED}❌ Node.js is not installed. Please install Node.js first.${NC}"
    exit 1
fi

echo -e "${BLUE}✓ Node.js version:${NC} $(node --version)"

# Check if pnpm is installed
if ! command -v pnpm &> /dev/null; then
    echo -e "${BLUE}📦 Installing pnpm...${NC}"
    npm install -g pnpm
fi

echo -e "${BLUE}✓ pnpm version:${NC} $(pnpm --version)"
echo ""

# Install dependencies if needed
if [ ! -d "node_modules" ]; then
    echo -e "${BLUE}📦 Installing dependencies...${NC}"
    pnpm install
    echo ""
fi

# Build if dist doesn't exist
if [ ! -d "dist" ] || [ ! -f "dist/index.js" ]; then
    echo -e "${BLUE}🔨 Building application...${NC}"
    npm run build
    echo ""
fi

# Check if .env exists, if not create a template
if [ ! -f ".env" ]; then
    echo -e "${BLUE}📝 Creating .env file...${NC}"
    cat > .env << 'EOF'
# Database Configuration
DATABASE_URL=sqlite:./shadowchat.db

# Server Configuration
PORT=3000
NODE_ENV=production

# JWT Configuration
JWT_SECRET=your-secret-key-change-this-in-production

# OAuth Configuration
OAUTH_SERVER_URL=https://api.manus.im
VITE_OAUTH_PORTAL_URL=https://oauth.manus.im

# App Configuration
VITE_APP_ID=your-app-id
OWNER_OPEN_ID=your-owner-id
OWNER_NAME=Admin

# Storage Configuration
BUILT_IN_FORGE_API_URL=https://api.manus.im
BUILT_IN_FORGE_API_KEY=your-api-key
VITE_FRONTEND_FORGE_API_KEY=your-frontend-key
VITE_FRONTEND_FORGE_API_URL=https://api.manus.im

# Analytics
VITE_ANALYTICS_ENDPOINT=https://analytics.manus.im
VITE_ANALYTICS_WEBSITE_ID=your-website-id
EOF
    echo -e "${GREEN}✓ .env file created${NC}"
    echo -e "${RED}⚠️  Please update .env with your configuration${NC}"
    echo ""
fi

# Start the application
echo -e "${GREEN}✅ Starting ShadowChat v111 Enterprise...${NC}"
echo -e "${BLUE}📍 Server will be available at: http://localhost:3000${NC}"
echo ""
echo -e "${GREEN}Press Ctrl+C to stop the server${NC}"
echo ""

# Start the server
NODE_ENV=production node dist/index.js
