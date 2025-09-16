# Just Another Text Editor (JATE)

## Table of Contents

- [Description](#description)
- [Installation](#installation)
- [Usage](#usage)
- [Features](#features)
- [Images](#images)
- [Deployment](#deployment)

## Description

This project is a a text editor project that can be used both on the website and also be installed on your system using Webpack Configuration.

## Installation

To get started with this project, follow these steps:

1. Clone the repository to your local machine:
```bash
git clone github.com/maxmruiz/just-another-text-editor
```

2. Navigate to the project directory:
```bash
cd just-another-text-editor
```

4. Install the necessary dependencies:
```bash
npm install
```

## Usage

To start the application, run the following command in your terminal:
```bash
npm start
```

This will start the server which you can navigate to using `localhost:3000` in your browser.

## Features

In this application, you can use it as an average text editor using the language of your choice.

The key features of this application is that you can use it online via the local host or installing it on your system using it offline.

## Images

![JATE-GIF](./image/JATE-recording.gif)

## Deployment

This application can be deployed on multiple platforms. Choose the one that best fits your needs:

### 🚀 Quick Deploy Options

#### 1. Render (Recommended)
[![Deploy to Render](https://render.com/images/deploy-to-render-button.svg)](https://render.com/deploy)

1. Fork this repository
2. Connect your GitHub account to Render
3. Create a new Web Service
4. Connect your forked repository
5. Use these settings:
   - **Build Command:** `npm install && npm run build`
   - **Start Command:** `cd server && node server.js`
   - **Environment:** Node
   - Add environment variable: `NODE_ENV=production`

#### 2. Heroku
[![Deploy to Heroku](https://www.herokucdn.com/deploy/button.svg)](https://heroku.com/deploy)

1. Fork this repository
2. Create a new Heroku app
3. Connect your GitHub repository
4. Deploy from the main branch
5. The `Procfile` is already configured

#### 3. Railway
[![Deploy on Railway](https://railway.app/button.svg)](https://railway.app/new)

1. Fork this repository
2. Connect your GitHub account to Railway
3. Deploy from your forked repository
4. The `railway.toml` configuration is already set up

#### 4. Vercel
[![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new)

1. Fork this repository
2. Import your project to Vercel
3. The `vercel.json` configuration is already included

#### 5. DigitalOcean App Platform
1. Fork this repository
2. Create a new app on DigitalOcean
3. Connect your GitHub repository
4. Use the included `.do/app.yaml` specification

### 🐳 Docker Deployment

#### Option A: Build and Run Locally
```bash
# Build the Docker image
docker build -t jate-app .

# Run the container
docker run -p 3000:3000 jate-app
```

#### Option B: Using Docker Compose
```bash
# Start the application
docker-compose up -d

# Stop the application
docker-compose down
```

### 🔧 Manual Deployment (VPS/Server)

1. **Clone and install dependencies:**
```bash
git clone https://github.com/your-username/just-another-text-editor.git
cd just-another-text-editor
npm install
```

2. **Build the client:**
```bash
npm run build
```

3. **Start the application:**
```bash
npm start
```

4. **Optional: Use PM2 for production:**
```bash
npm install -g pm2
pm2 start server/server.js --name "jate-app"
pm2 save
pm2 startup
```

### 🌍 Environment Variables

For production deployments, make sure to set:
- `NODE_ENV=production`
- `PORT=3000` (or your preferred port)

### 📋 Deployment Checklist

- [ ] Repository forked/cloned
- [ ] Dependencies installed
- [ ] Application builds successfully (`npm run build`)
- [ ] Application starts without errors (`npm start`)
- [ ] Environment variables configured
- [ ] Domain/subdomain configured (if applicable)
- [ ] SSL certificate configured (if applicable)

If you would like to use this text editor, visit this [live demo](https://just-another-text-editor-2p0p.onrender.com/).
