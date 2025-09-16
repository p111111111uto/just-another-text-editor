# 🚀 Comprehensive Deployment Guide

This guide covers all available deployment options for the Just Another Text Editor application.

## Table of Contents

- [Platform as a Service (PaaS)](#platform-as-a-service-paas)
  - [Render](#render)
  - [Heroku](#heroku)
  - [Railway](#railway)
  - [Vercel](#vercel)
  - [DigitalOcean App Platform](#digitalocean-app-platform)
- [Containerized Deployment](#containerized-deployment)
  - [Docker](#docker)
  - [Docker Compose](#docker-compose)
- [Manual Deployment](#manual-deployment)
  - [VPS/Server Deployment](#vpsserver-deployment)
  - [PM2 Process Manager](#pm2-process-manager)
- [Environment Configuration](#environment-configuration)
- [Troubleshooting](#troubleshooting)

## Platform as a Service (PaaS)

### Render

**Recommended for beginners**

1. **Fork this repository** to your GitHub account

2. **Create Render account** at [render.com](https://render.com)

3. **Create new Web Service:**
   - Connect your GitHub account
   - Select your forked repository
   - Choose "Web Service"

4. **Configure the service:**
   ```
   Name: just-another-text-editor
   Environment: Node
   Branch: main
   Build Command: npm install && npm run build
   Start Command: cd server && node server.js
   ```

5. **Add environment variables:**
   - `NODE_ENV` = `production`

6. **Deploy** - Render will automatically build and deploy your app

**Alternative: Use render.yaml**
- The included `render.yaml` file can be used for automatic configuration
- Simply connect the repository and Render will use the configuration file

### Heroku

1. **Install Heroku CLI** from [heroku.com/cli](https://devcenter.heroku.com/articles/heroku-cli)

2. **Fork this repository** to your GitHub account

3. **Create Heroku app:**
   ```bash
   heroku create your-app-name
   ```

4. **Connect to GitHub repository:**
   - Go to Heroku Dashboard
   - Select your app → Deploy tab
   - Choose GitHub deployment method
   - Connect your forked repository

5. **Enable automatic deploys** (optional)

6. **Set environment variables:**
   ```bash
   heroku config:set NODE_ENV=production
   ```

7. **Deploy** - The `Procfile` is already configured

### Railway

1. **Create Railway account** at [railway.app](https://railway.app)

2. **Fork this repository** to your GitHub account

3. **Create new project:**
   - Click "New Project"
   - Choose "Deploy from GitHub repo"
   - Select your forked repository

4. **Configure settings:**
   - Railway will automatically detect the Node.js project
   - The `railway.toml` file provides configuration

5. **Set environment variables:**
   - Go to Variables tab
   - Add: `NODE_ENV` = `production`

6. **Deploy** - Railway will build and deploy automatically

### Vercel

**Note:** Vercel is optimized for serverless/JAMstack applications. This configuration uses Vercel's Node.js runtime.

1. **Fork this repository** to your GitHub account

2. **Create Vercel account** at [vercel.com](https://vercel.com)

3. **Import project:**
   - Click "New Project"
   - Import from GitHub
   - Select your forked repository

4. **Configure project:**
   - Framework preset: Other
   - Build command: `npm run build`
   - Output directory: `client/dist`

5. **Deploy** - The `vercel.json` configuration handles routing

### DigitalOcean App Platform

1. **Fork this repository** to your GitHub account

2. **Create DigitalOcean account** at [digitalocean.com](https://digitalocean.com)

3. **Create new App:**
   - Go to App Platform
   - Click "Create App"
   - Connect your GitHub account
   - Select your forked repository

4. **Use App Spec:**
   - Choose "Edit App Spec"
   - Replace with contents of `.do/app.yaml`
   - Or manually configure:
     ```yaml
     Build Command: npm install && npm run build
     Run Command: npm start
     Environment Variables: NODE_ENV=production
     ```

5. **Review and Deploy**

## Containerized Deployment

### Docker

**Prerequisites:** Docker installed on your system

1. **Clone the repository:**
   ```bash
   git clone https://github.com/your-username/just-another-text-editor.git
   cd just-another-text-editor
   ```

2. **Build the Docker image:**
   ```bash
   docker build -t jate-app .
   ```

3. **Run the container:**
   ```bash
   docker run -d -p 3000:3000 --name jate-container jate-app
   ```

4. **Access the application** at `http://localhost:3000`

5. **Stop the container:**
   ```bash
   docker stop jate-container
   docker rm jate-container
   ```

### Docker Compose

**Prerequisites:** Docker and Docker Compose installed

1. **Clone the repository:**
   ```bash
   git clone https://github.com/your-username/just-another-text-editor.git
   cd just-another-text-editor
   ```

2. **Start the application:**
   ```bash
   docker-compose up -d
   ```

3. **Access the application** at `http://localhost:3000`

4. **View logs:**
   ```bash
   docker-compose logs -f
   ```

5. **Stop the application:**
   ```bash
   docker-compose down
   ```

## Manual Deployment

### VPS/Server Deployment

**Prerequisites:** Node.js 16+ and npm installed on your server

1. **Clone the repository:**
   ```bash
   git clone https://github.com/your-username/just-another-text-editor.git
   cd just-another-text-editor
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

3. **Build the client:**
   ```bash
   npm run build
   ```

4. **Start the application:**
   ```bash
   NODE_ENV=production npm start
   ```

5. **Access the application** at `http://your-server-ip:3000`

### PM2 Process Manager

**For production servers with process management**

1. **Install PM2 globally:**
   ```bash
   npm install -g pm2
   ```

2. **Start the application with PM2:**
   ```bash
   pm2 start server/server.js --name "jate-app"
   ```

3. **Configure PM2 to start on boot:**
   ```bash
   pm2 startup
   pm2 save
   ```

4. **PM2 management commands:**
   ```bash
   pm2 list                 # List all processes
   pm2 restart jate-app     # Restart the app
   pm2 stop jate-app        # Stop the app
   pm2 logs jate-app        # View logs
   pm2 monit               # Monitor processes
   ```

## Environment Configuration

### Required Environment Variables

- `NODE_ENV`: Set to `production` for production deployments
- `PORT`: Port number (default: 3000)

### Setting Environment Variables

**For local development (.env file):**
```
NODE_ENV=development
PORT=3000
```

**For cloud platforms:**
- Most platforms have a dashboard where you can set environment variables
- Alternatively, use their CLI tools

**For manual deployment:**
```bash
export NODE_ENV=production
export PORT=3000
npm start
```

## Troubleshooting

### Common Issues

1. **Build fails - "npm install" errors:**
   - Check Node.js version (requires 16+)
   - Clear npm cache: `npm cache clean --force`
   - Delete node_modules and package-lock.json, then reinstall

2. **Application doesn't start:**
   - Check if port 3000 is available
   - Verify all dependencies are installed
   - Check build output for errors

3. **404 errors after deployment:**
   - Ensure the build command ran successfully
   - Check if the `client/dist` directory was created
   - Verify server routing configuration

4. **Static files not loading:**
   - Check the static file path in `server/server.js`
   - Ensure the build process completed successfully

5. **Docker build fails:**
   - Check Docker daemon is running
   - Ensure sufficient disk space
   - Review Docker logs for specific errors

### Getting Help

- Check the application logs for detailed error messages
- Verify environment variables are set correctly
- Ensure all required files are present after deployment

### Performance Optimization

- Enable gzip compression on your server/platform
- Configure proper caching headers
- Use a CDN for static assets (if needed)
- Monitor application performance and resource usage

---

For additional support, please create an issue in the GitHub repository.