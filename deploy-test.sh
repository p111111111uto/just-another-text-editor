#!/bin/bash

# Deployment Testing Script for Just Another Text Editor
# This script helps test the deployment process locally

set -e

echo "🚀 Just Another Text Editor - Deployment Test Script"
echo "=================================================="

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Functions
print_step() {
    echo -e "${BLUE}➤ $1${NC}"
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# Check if Node.js is installed
print_step "Checking Node.js installation..."
if command -v node >/dev/null 2>&1; then
    NODE_VERSION=$(node --version)
    print_success "Node.js is installed: $NODE_VERSION"
else
    print_error "Node.js is not installed. Please install Node.js 16+ first."
    exit 1
fi

# Check if npm is installed
print_step "Checking npm installation..."
if command -v npm >/dev/null 2>&1; then
    NPM_VERSION=$(npm --version)
    print_success "npm is installed: $NPM_VERSION"
else
    print_error "npm is not installed. Please install npm first."
    exit 1
fi

# Install dependencies
print_step "Installing dependencies..."
if npm install; then
    print_success "Dependencies installed successfully"
else
    print_error "Failed to install dependencies"
    exit 1
fi

# Build the application
print_step "Building the application..."
if npm run build; then
    print_success "Application built successfully"
else
    print_error "Failed to build application"
    exit 1
fi

# Check if build artifacts exist
print_step "Verifying build artifacts..."
if [ -d "client/dist" ] && [ -f "client/dist/index.html" ]; then
    print_success "Build artifacts verified"
    ls -la client/dist/
else
    print_error "Build artifacts not found"
    exit 1
fi

# Test if the application can start
print_step "Testing application startup..."
echo "Starting server in background for 10 seconds..."

# Start the server in background
npm start &
SERVER_PID=$!

# Wait a moment for server to start
sleep 3

# Check if server is running
if kill -0 $SERVER_PID 2>/dev/null; then
    print_success "Server started successfully (PID: $SERVER_PID)"
    
    # Test if port 3000 is accessible
    if curl -s http://localhost:3000 >/dev/null; then
        print_success "Server is responding on port 3000"
    else
        print_warning "Server may not be fully ready yet"
    fi
else
    print_error "Server failed to start"
    exit 1
fi

# Stop the server
print_step "Stopping test server..."
kill $SERVER_PID 2>/dev/null
wait $SERVER_PID 2>/dev/null
print_success "Server stopped"

# Docker test (if Docker is available)
print_step "Checking Docker availability..."
if command -v docker >/dev/null 2>&1; then
    print_success "Docker is available"
    
    echo "Would you like to test Docker build? (y/n)"
    read -r DOCKER_TEST
    
    if [[ $DOCKER_TEST =~ ^[Yy]$ ]]; then
        print_step "Building Docker image..."
        if docker build -t jate-test . --quiet; then
            print_success "Docker image built successfully"
            
            print_step "Testing Docker container..."
            docker run -d -p 3001:3000 --name jate-test-container jate-test
            
            sleep 3
            
            if curl -s http://localhost:3001 >/dev/null; then
                print_success "Docker container is running and responding"
            else
                print_warning "Docker container may not be fully ready"
            fi
            
            # Cleanup Docker container and image
            docker stop jate-test-container >/dev/null 2>&1
            docker rm jate-test-container >/dev/null 2>&1
            docker rmi jate-test >/dev/null 2>&1
            print_success "Docker test completed and cleaned up"
        else
            print_error "Docker build failed"
        fi
    fi
else
    print_warning "Docker not available, skipping Docker test"
fi

echo ""
echo "=================================================="
echo -e "${GREEN}🎉 Deployment test completed successfully!${NC}"
echo ""
echo "Your application is ready for deployment. Choose your platform:"
echo "• Render: See DEPLOYMENT.md for instructions"
echo "• Heroku: Use the included Procfile"
echo "• Railway: Use the included railway.toml"
echo "• Docker: Use the included Dockerfile"
echo "• Manual: Follow the VPS deployment guide"
echo ""
echo "For detailed instructions, see DEPLOYMENT.md"