#!/bin/bash
# ==========================================
# Setup Script for Project 7 - n8n Automation Platform
# ==========================================

echo "🚀 Setting up Project 7: Cloud Automation Platform"
echo "=================================================="

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

# Check if Docker Compose is available
if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

echo "✅ Docker is installed and running"

# Create .env file from template
if [ ! -f .env ]; then
    echo "📝 Creating .env file from template..."
    cp .env.example .env
    echo "⚠️  IMPORTANT: Edit .env file and update credentials before starting!"
else
    echo "✅ .env file already exists"
fi

# Create necessary directories
echo "📁 Creating directory structure..."
mkdir -p workflows backups docs scripts

# Pull Docker images
echo "🐳 Pulling Docker images..."
docker compose pull

# Start services
echo "🚀 Starting services..."
docker compose up -d

# Wait for services to be ready
echo "⏳ Waiting for services to start (30 seconds)..."
sleep 30

# Check service status
echo "📊 Service Status:"
docker compose ps

# Show access information
echo ""
echo "✅ Setup Complete!"
echo "==================="
echo "📌 Access n8n: http://localhost"
echo "📌 Direct n8n access: http://localhost:5678"
echo "📌 Health check: curl http://localhost/health"
echo ""
echo "🔧 Useful Commands:"
echo "   - View logs: docker compose logs -f"
echo "   - Stop services: docker compose down"
echo "   - Restart services: docker compose restart"
echo "   - Access database: docker exec -it n8n_postgres psql -U n8nuser -d n8n"
echo ""
echo "⚠️  Next Steps:"
echo "   1. Edit .env file with your actual credentials"
echo "   2. Import workflow JSON files into n8n"
echo "   3. Set up external API credentials (OpenWeather, Slack, Gmail)"
echo "   4. Run database schema: docs/database_schema.sql"
echo ""
