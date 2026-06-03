# ShadowChat v111 Enterprise — Permanent Deployment Guide

**Status**: ✅ **PRODUCTION-READY** | **Version**: 111.0.0

---

## 🚀 Quick Deploy (Choose One)

### **Option 1: Railway (Recommended - Easiest)**

1. **Sign up** at https://railway.app
2. **Connect GitHub** or upload repo
3. **Create new project**
4. **Add service** → Select Node.js
5. **Configure environment**:
   ```
   NODE_ENV=production
   DATABASE_URL=sqlite:./shadowchat.db
   JWT_SECRET=your-secret-key
   ```
6. **Deploy** → Click "Deploy"
7. **Access** → Get your Railway URL

**Cost**: Free tier available, $5/month for production

---

### **Option 2: Vercel (Fast & Simple)**

1. **Sign up** at https://vercel.com
2. **Import project** → GitHub/GitLab/Bitbucket
3. **Configure**:
   - Framework: Other
   - Build Command: `npm run build`
   - Start Command: `node dist/index.js`
4. **Environment Variables**:
   ```
   NODE_ENV=production
   DATABASE_URL=sqlite:./shadowchat.db
   JWT_SECRET=your-secret-key
   ```
5. **Deploy** → Click "Deploy"
6. **Access** → Get your Vercel URL

**Cost**: Free tier available, $20/month for production

---

### **Option 3: Docker (Full Control)**

#### **Local Docker**

```bash
# Build image
docker build -t shadowchat:latest .

# Run container
docker run -d \
  --name shadowchat \
  -p 3000:3000 \
  -e NODE_ENV=production \
  -e JWT_SECRET=your-secret-key \
  -v shadowchat-db:/app \
  shadowchat:latest

# Access
open http://localhost:3000
```

#### **Docker Compose (Recommended)**

```bash
# Start all services
docker-compose up -d

# View logs
docker-compose logs -f shadowchat

# Stop
docker-compose down

# Restart
docker-compose restart
```

---

### **Option 4: AWS (Enterprise)**

#### **Using AWS App Runner**

1. **Push to GitHub** (or ECR)
2. **AWS Console** → App Runner
3. **Create service** → Select GitHub repo
4. **Configure**:
   - Build: Automatic
   - Runtime: Node.js 22
   - Port: 3000
5. **Environment Variables** → Add all required vars
6. **Deploy** → Click "Create & Deploy"
7. **Access** → Get your App Runner URL

#### **Using AWS ECS + RDS**

1. **Create RDS MySQL** database
2. **Create ECS cluster**
3. **Create task definition**:
   ```json
   {
     "containerDefinitions": [{
       "name": "shadowchat",
       "image": "your-ecr-image:latest",
       "portMappings": [{"containerPort": 3000}],
       "environment": [
         {"name": "NODE_ENV", "value": "production"},
         {"name": "DATABASE_URL", "value": "mysql://..."}
       ]
     }]
   }
   ```
4. **Create service** → Select task definition
5. **Configure load balancer** → ALB
6. **Deploy** → Access via load balancer URL

---

### **Option 5: Google Cloud (Scalable)**

#### **Using Cloud Run**

```bash
# Authenticate
gcloud auth login

# Build and push image
gcloud builds submit --tag gcr.io/PROJECT_ID/shadowchat

# Deploy
gcloud run deploy shadowchat \
  --image gcr.io/PROJECT_ID/shadowchat \
  --platform managed \
  --region us-central1 \
  --port 3000 \
  --set-env-vars NODE_ENV=production,JWT_SECRET=your-secret-key

# Access
gcloud run services describe shadowchat --platform managed
```

---

### **Option 6: Azure (Enterprise)**

#### **Using Azure App Service**

1. **Azure Portal** → App Services
2. **Create** → Node.js 22
3. **Configure**:
   - Runtime: Node.js 22
   - Startup Command: `node dist/index.js`
4. **Application Settings**:
   ```
   NODE_ENV=production
   JWT_SECRET=your-secret-key
   DATABASE_URL=your-db-connection
   ```
5. **Deploy** → Via GitHub Actions or ZIP
6. **Access** → Get your App Service URL

---

### **Option 7: Self-Hosted (Full Control)**

#### **Linux Server (Ubuntu/Debian)**

```bash
# SSH into server
ssh user@your-server.com

# Install Node.js
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt-get install -y nodejs

# Install pnpm
npm install -g pnpm

# Clone repository
git clone https://github.com/skylerblue4444/shadowchat-v111-enterprise.git
cd shadowchat-v111-enterprise

# Install dependencies
pnpm install

# Build
npm run build

# Create .env
cat > .env << 'EOF'
NODE_ENV=production
DATABASE_URL=sqlite:./shadowchat.db
JWT_SECRET=your-secret-key
PORT=3000
EOF

# Install PM2 (process manager)
npm install -g pm2

# Start with PM2
pm2 start dist/index.js --name "shadowchat"
pm2 save
pm2 startup

# Setup Nginx reverse proxy
sudo apt-get install -y nginx

# Create Nginx config
sudo cat > /etc/nginx/sites-available/shadowchat << 'EOF'
server {
    listen 80;
    server_name your-domain.com;

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}
EOF

# Enable site
sudo ln -s /etc/nginx/sites-available/shadowchat /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl restart nginx

# Setup SSL (Let's Encrypt)
sudo apt-get install -y certbot python3-certbot-nginx
sudo certbot --nginx -d your-domain.com

# Access
open https://your-domain.com
```

---

## 🔧 Environment Variables

### **Required**
```env
NODE_ENV=production
JWT_SECRET=your-secret-key-change-this
DATABASE_URL=sqlite:./shadowchat.db
PORT=3000
```

### **Optional**
```env
OAUTH_SERVER_URL=https://api.manus.im
VITE_OAUTH_PORTAL_URL=https://oauth.manus.im
VITE_APP_ID=your-app-id
OWNER_OPEN_ID=your-owner-id
OWNER_NAME=Admin
BUILT_IN_FORGE_API_URL=https://api.manus.im
BUILT_IN_FORGE_API_KEY=your-api-key
VITE_FRONTEND_FORGE_API_KEY=your-frontend-key
VITE_FRONTEND_FORGE_API_URL=https://api.manus.im
VITE_ANALYTICS_ENDPOINT=https://analytics.manus.im
VITE_ANALYTICS_WEBSITE_ID=your-website-id
```

---

## 📊 Deployment Comparison

| Platform | Cost | Setup Time | Scalability | Support |
|----------|------|-----------|-------------|---------|
| **Railway** | $5-50/mo | 5 min | ⭐⭐⭐ | Good |
| **Vercel** | $20-100/mo | 5 min | ⭐⭐⭐⭐ | Excellent |
| **Docker** | Varies | 15 min | ⭐⭐⭐⭐⭐ | Community |
| **AWS** | $20-500/mo | 30 min | ⭐⭐⭐⭐⭐ | Excellent |
| **Google Cloud** | $20-500/mo | 30 min | ⭐⭐⭐⭐⭐ | Excellent |
| **Azure** | $20-500/mo | 30 min | ⭐⭐⭐⭐⭐ | Excellent |
| **Self-Hosted** | $5-50/mo | 1 hour | ⭐⭐⭐⭐ | DIY |

---

## ✅ Post-Deployment Checklist

- [ ] Server is running
- [ ] Health check passes
- [ ] Database is connected
- [ ] Can access http://your-domain.com
- [ ] Can create account
- [ ] Can send messages
- [ ] File uploads work
- [ ] Admin dashboard accessible
- [ ] Logs are being recorded
- [ ] Backups are configured
- [ ] SSL certificate is valid
- [ ] Monitoring is enabled

---

## 🔒 Security Checklist

- [ ] Change JWT_SECRET to a strong random value
- [ ] Enable HTTPS/SSL
- [ ] Configure firewall rules
- [ ] Enable database backups
- [ ] Setup monitoring & alerts
- [ ] Enable audit logging
- [ ] Configure rate limiting
- [ ] Setup DDoS protection
- [ ] Enable 2FA for admin
- [ ] Regular security updates

---

## 📈 Monitoring & Maintenance

### **View Logs**

**Railway**:
```bash
railway logs
```

**Vercel**:
```bash
vercel logs
```

**Docker**:
```bash
docker logs shadowchat -f
```

**Self-Hosted**:
```bash
pm2 logs shadowchat
```

### **Update Application**

```bash
# Pull latest code
git pull origin main

# Rebuild
npm run build

# Restart
pm2 restart shadowchat  # or docker-compose restart
```

### **Database Backup**

```bash
# SQLite
cp shadowchat.db shadowchat.db.backup

# MySQL
mysqldump -u user -p database > backup.sql
```

---

## 🚨 Troubleshooting

### **Port Already in Use**
```bash
# Find process using port 3000
lsof -i :3000

# Kill it
kill -9 <PID>
```

### **Database Connection Error**
```bash
# Check DATABASE_URL
echo $DATABASE_URL

# Verify database file exists
ls -la shadowchat.db
```

### **Out of Memory**
```bash
# Increase Node memory
NODE_OPTIONS=--max-old-space-size=2048 node dist/index.js
```

### **High CPU Usage**
```bash
# Check for infinite loops
pm2 monit

# Profile the application
node --prof dist/index.js
```

---

## 🎯 Recommended Setup

For production, I recommend:

1. **Platform**: Railway or Vercel (easiest)
2. **Database**: PostgreSQL (more reliable than SQLite)
3. **Backup**: Automated daily backups
4. **Monitoring**: Sentry for error tracking
5. **CDN**: Cloudflare for performance
6. **SSL**: Let's Encrypt (free)
7. **Domain**: Custom domain with DNS
8. **Email**: SendGrid for notifications

---

## 📞 Support

For deployment issues:
- Check platform documentation
- Review error logs
- Verify environment variables
- Test locally first
- Check GitHub issues
- Contact platform support

---

**Status**: ✅ **READY FOR PERMANENT DEPLOYMENT**

**Your ShadowChat v111 Enterprise is ready to go live.** 🚀
