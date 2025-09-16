# Use Node.js official image
FROM node:18-alpine

# Set working directory
WORKDIR /app

# Copy package files first for better caching
COPY package*.json ./
COPY client/package*.json ./client/
COPY server/package*.json ./server/

# Install dependencies - using --omit=dev instead of --production
RUN npm config set strict-ssl false && npm install --omit=dev

# Install client dependencies (needed for build)
WORKDIR /app/client
RUN npm config set strict-ssl false && npm install

# Install server dependencies
WORKDIR /app/server
RUN npm config set strict-ssl false && npm install --omit=dev

# Go back to root directory
WORKDIR /app

# Copy source code
COPY . .

# Build the client
RUN npm run build

# Expose port
EXPOSE 3000

# Set environment variable for production
ENV NODE_ENV=production

# Start the application
CMD ["npm", "start"]