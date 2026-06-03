@echo off
REM ShadowChat v111 Enterprise - 1-Click Startup (Windows)

echo.
echo ========================================
echo ShadowChat v111 Enterprise - Starting...
echo ========================================
echo.

REM Check if Node.js is installed
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo ERROR: Node.js is not installed or not in PATH
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)

echo Node.js version:
node --version
echo.

REM Check if pnpm is installed
where pnpm >nul 2>nul
if %errorlevel% neq 0 (
    echo Installing pnpm...
    npm install -g pnpm
)

echo pnpm version:
pnpm --version
echo.

REM Install dependencies if needed
if not exist "node_modules" (
    echo Installing dependencies...
    call pnpm install
    echo.
)

REM Build if needed
if not exist "dist\index.js" (
    echo Building application...
    call npm run build
    echo.
)

REM Create .env if it doesn't exist
if not exist ".env" (
    echo Creating .env file...
    (
        echo # Database Configuration
        echo DATABASE_URL=sqlite:./shadowchat.db
        echo.
        echo # Server Configuration
        echo PORT=3000
        echo NODE_ENV=production
        echo.
        echo # JWT Configuration
        echo JWT_SECRET=your-secret-key-change-this-in-production
        echo.
        echo # OAuth Configuration
        echo OAUTH_SERVER_URL=https://api.manus.im
        echo VITE_OAUTH_PORTAL_URL=https://oauth.manus.im
        echo.
        echo # App Configuration
        echo VITE_APP_ID=your-app-id
        echo OWNER_OPEN_ID=your-owner-id
        echo OWNER_NAME=Admin
        echo.
        echo # Storage Configuration
        echo BUILT_IN_FORGE_API_URL=https://api.manus.im
        echo BUILT_IN_FORGE_API_KEY=your-api-key
        echo VITE_FRONTEND_FORGE_API_KEY=your-frontend-key
        echo VITE_FRONTEND_FORGE_API_URL=https://api.manus.im
        echo.
        echo # Analytics
        echo VITE_ANALYTICS_ENDPOINT=https://analytics.manus.im
        echo VITE_ANALYTICS_WEBSITE_ID=your-website-id
    ) > .env
    echo .env file created
    echo WARNING: Please update .env with your configuration
    echo.
)

REM Start the application
echo.
echo ========================================
echo Starting ShadowChat v111 Enterprise...
echo ========================================
echo.
echo Server will be available at: http://localhost:3000
echo.
echo Press Ctrl+C to stop the server
echo.

set NODE_ENV=production
node dist/index.js

pause
