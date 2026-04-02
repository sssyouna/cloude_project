# Quick Start Guide

## Getting Started in 5 Minutes

### Step 1: Copy Environment File
```bash
cd project-7-n8n-automation
cp .env.example .env
```

### Step 2: Edit Configuration
Open `.env` and update at minimum:
```bash
POSTGRES_PASSWORD=YourSecurePassword123!
N8N_ENCRYPTION_KEY=YourSecretKeyChangeThis!
```

### Step 3: Start the Platform

**Option A: Use Setup Script (Recommended)**
```bash
chmod +x scripts/setup.sh
./scripts/setup.sh
```

**Option B: Manual Docker Commands**
```bash
docker compose up -d
```

### Step 4: Verify Services
```bash
docker compose ps
```

You should see:
- ✅ n8n_postgres (healthy)
- ✅ n8n_app
- ✅ n8n_nginx

### Step 5: Access n8n Dashboard
Open your browser: **http://localhost**

---

## First Time Setup

### 1. Create Initial User Account
When you first access n8n, you'll be prompted to create:
- Email address
- Password
- Name

### 2. Set Up PostgreSQL Credentials
1. In n8n, go to **Credentials**
2. Click **Add Credential** → **PostgreSQL**
3. Configure:
   - Host: `postgres`
   - Port: `5432`
   - Database: `n8n`
   - User: `n8nuser`
   - Password: (from your .env file)
4. Save as "Postgres account"

### 3. Import Database Schema
```bash
# Access database container
docker exec -it n8n_postgres psql -U n8nuser -d n8n

# Or run from host with SQL file
docker exec -i n8n_postgres psql -U n8nuser -d n8n < docs/database_schema.sql
```

### 4. Import Workflows
For each workflow (repeat 6 times):
1. In n8n dashboard, click **Workflows** → **Add workflow**
2. Click three dots (⋮) → **Import from File**
3. Select one JSON file from `workflows/` folder
4. Configure credentials for nodes
5. Click **Activate**

---

## Testing Your First Workflow

### Test Weather Alert Workflow
1. Get API key from https://openweathermap.org/api
2. Add to `.env`: `OPENWEATHER_API_KEY=your_key`
3. Restart n8n: `docker compose restart n8n`
4. Wait for scheduled trigger (or manually trigger in editor)
5. Check database: 
   ```bash
   docker exec -it n8n_postgres psql -U n8nuser -d n8n -c "SELECT * FROM weather_events;"
   ```

### Test Contact Form Workflow
```bash
curl -X POST http://localhost/webhook/contact-form \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test User",
    "email": "test@example.com",
    "message": "Testing the workflow!"
  }'
```

Check if data was stored:
```bash
docker exec -it n8n_postgres psql -U n8nuser -d n8n \
  -c "SELECT * FROM contact_submissions ORDER BY id DESC LIMIT 1;"
```

---

## Common Commands Cheat Sheet

### Service Management
```bash
# Start all services
docker compose up -d

# Stop all services
docker compose down

# Restart a service
docker compose restart n8n

# View logs
docker compose logs -f n8n

# Check status
docker compose ps
```

### Database Access
```bash
# Connect to PostgreSQL
docker exec -it n8n_postgres psql -U n8nuser -d n8n

# Run SQL query
docker exec -it n8n_postgres psql -U n8nuser -d n8n -c "SELECT COUNT(*) FROM weather_events;"

# Backup database
docker exec n8n_postgres pg_dump -U n8nuser n8n > backup.sql
```

### Container Debugging
```bash
# Access n8n container shell
docker exec -it n8n_app /bin/sh

# Access nginx container
docker exec -it n8n_nginx /bin/sh

# View resource usage
docker stats
```

---

## Troubleshooting

### Issue: Can't access http://localhost
**Solution:**
- Check if port 80 is already in use: `sudo lsof -i :80`
- Try direct access: `http://localhost:5678`
- Check nginx logs: `docker compose logs nginx`

### Issue: Database connection error
**Solution:**
- Wait for postgres health check (check with `docker compose ps`)
- Verify credentials in `.env` match
- Check network: `docker network inspect project-7-n8n-automation_n8n_network`

### Issue: Workflows not executing
**Solution:**
- Check if workflow is activated (toggle switch in top right)
- Verify credentials are configured
- Check execution logs in n8n dashboard

### Issue: External APIs not working
**Solution:**
- Verify API keys in `.env` file
- Check container can reach internet: `docker exec n8n_app ping google.com`
- Review firewall settings

---

## Next Steps

After basic setup:
1. ✅ Import all 6 workflows
2. ✅ Configure external API credentials (OpenWeather, Slack, Gmail)
3. ✅ Test each workflow individually
4. ✅ Set up proper SSL/HTTPS for production
5. ✅ Configure backup strategy
6. ✅ Set up monitoring and alerts

---

## Production Deployment Checklist

Before deploying to production:

- [ ] Change all default passwords in `.env`
- [ ] Generate strong N8N_ENCRYPTION_KEY
- [ ] Remove port 5432 exposure from docker-compose.yml
- [ ] Enable HTTPS with SSL certificates
- [ ] Set up regular database backups
- [ ] Configure log rotation
- [ ] Set up monitoring (Prometheus/Grafana)
- [ ] Restrict webhook access with authentication
- [ ] Review security best practices in README.md

---

**Need Help?**
- Full documentation: [README.md](README.md)
- Workflow details: [docs/workflow_documentation.md](docs/workflow_documentation.md)
- Database schema: [docs/database_schema.sql](docs/database_schema.sql)
- Official n8n docs: https://docs.n8n.io/
