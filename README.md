# Project 7: Cloud Automation Platform with Containerized n8n

A self-hosted automation platform that connects different services and automates tasks without writing code. Think of it as your own version of Zapier or Make.com, running entirely on your infrastructure.

## 📋 Table of Contents

- [Architecture Overview](#architecture-overview)
- [Tech Stack](#tech-stack)
- [Prerequisites](#prerequisites)
- [Quick Start](#quick-start)
- [Project Structure](#project-structure)
- [Workflows](#workflows)
- [Database Schema](#database-schema)
- [Configuration](#configuration)
- [Testing & Verification](#testing--verification)
- [Troubleshooting](#troubleshooting)
- [Deliverables](#deliverables)

## 🏗️ Architecture Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                    CLOUD AUTOMATION PLATFORM                     │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│   ┌──────────┐    ┌──────────┐    ┌──────────┐    ┌──────────┐  │
│   │  Nginx   │───▶│    n8n   │───▶│PostgreSQL│◀───│ Workflows│  │
│   │ (Proxy)  │    │(Engine)  │    │(Database)│    │ (Logic)  │  │
│   └──────────┘    └──────────┘    └──────────┘    └──────────┘  │
│        ▲                                          │              │
│        │                                          ▼              │
│   External                                   External APIs       │
│   Users                                      (Slack, Gmail,      │
│                                              Weather, etc.)      │
└─────────────────────────────────────────────────────────────────┘
```

## 🛠️ Tech Stack

| Component | Purpose | Why It's Used |
|-----------|---------|---------------|
| **n8n** | Visual workflow builder | 400+ integrations, self-hosted, node-based |
| **PostgreSQL** | Database | Reliable, ACID-compliant, officially supported by n8n |
| **Nginx** | Reverse proxy | Industry-standard, lightweight, WebSocket support |
| **Docker** | Containerization | Easy deployment, reproducible environments |

## 📦 Prerequisites

### Required Software
- Docker Desktop (Windows/Mac) OR Docker Engine + Compose (Linux)
- Git (for version control)
- Text editor (VS Code recommended)
- Web browser
- Postman or curl (for API testing)

### System Requirements
- **Minimum:** 4 GB RAM (8 GB recommended), 10 GB free disk space
- **Recommended:** 8 GB RAM, SSD storage, multi-core processor

## 🚀 Quick Start

### 1. Clone or Setup Project
```bash
mkdir -p ~/projects/project-7-n8n-automation
cd ~/projects/project-7-n8n-automation
```

### 2. Copy Environment File
```bash
cp .env.example .env
# Edit .env with your credentials
```

### 3. Start the Stack
```bash
docker compose up -d
```

### 4. Verify Services
```bash
docker compose ps
# Should show 3 containers running: n8n_postgres, n8n_app, n8n_nginx
```

### 5. Access n8n
Open your browser: `http://localhost`

## 📁 Project Structure

```
project-7-n8n-automation/
├── docker-compose.yml          # Main Docker Compose configuration
├── nginx.conf                  # Nginx reverse proxy configuration
├── .env                        # Environment variables (DO NOT COMMIT)
├── .env.example               # Environment template (safe to commit)
├── README.md                  # This file
├── workflows/                 # n8n workflow JSON exports
│   ├── weather_alert.json
│   ├── github_tracker.json
│   ├── contact_form.json
│   ├── daily_sales_report.json
│   ├── health_monitor.json
│   └── welcome_flow.json
├── backups/                   # Database backups
├── docs/                      # Documentation
│   ├── database_schema.sql
│   └── workflow_documentation.md
└── scripts/                   # Utility scripts
```

## 🔄 Workflows

### Workflow 1: Weather Alert System
- **Trigger:** Schedule (every hour)
- **Actions:** Fetch weather data → Check thresholds → Store in DB → Send Slack alert
- **Purpose:** Monitor weather conditions and alert on extreme temperatures

### Workflow 2: GitHub Issue Tracker
- **Trigger:** Webhook (GitHub)
- **Actions:** Receive webhook → Parse data → Store in DB → Notify Slack
- **Purpose:** Automatically track and notify when new issues are created

### Workflow 3: Contact Form Pipeline
- **Trigger:** Webhook (form submission)
- **Actions:** Validate → Send confirmation email → Notify admin → Store in DB
- **Purpose:** Handle website contact form submissions

### Workflow 4: Daily Sales Report
- **Trigger:** Schedule (daily at 6 PM)
- **Actions:** Query sales data → Calculate metrics → Send Slack summary → Email HTML report
- **Purpose:** Generate and distribute daily sales summaries

### Workflow 5: Server Health Monitor
- **Trigger:** Schedule (every 5 minutes)
- **Actions:** Check endpoints → Measure response time → Alert on failure → Log results
- **Purpose:** Monitor application health and uptime

### Workflow 6: New User Welcome Flow
- **Trigger:** Webhook (user registration)
- **Actions:** Store user data → Send welcome email → Notify team on Slack
- **Purpose:** Welcome new users and keep team informed

## 💾 Database Schema

The platform uses 6 PostgreSQL tables:

1. **weather_events** - Weather alert history
2. **github_issues** - GitHub issue tracking
3. **contact_submissions** - Contact form data
4. **daily_sales** - Sales transaction records
5. **health_checks** - Application monitoring logs
6. **user_registrations** - New user signups

See `docs/database_schema.sql` for complete schema.

## ⚙️ Configuration

### Environment Variables (.env)

```bash
# Database
POSTGRES_DB=n8n
POSTGRES_USER=n8nuser
POSTGRES_PASSWORD=YourSecurePassword123!

# n8n
N8N_HOST=localhost
N8N_ENCRYPTION_KEY=YourSecretKey

# API Keys (add your actual keys)
OPENWEATHER_API_KEY=your_key_here
SLACK_WEBHOOK_URL=your_webhook_here
GMAIL_CLIENT_ID=your_client_id
```

### Docker Services

- **PostgreSQL:** Port 5432
- **n8n:** Port 5678
- **Nginx:** Port 80

## ✅ Testing & Verification

### Check Container Status
```bash
docker compose ps
```

### Test Database Connection
```bash
docker exec -it n8n_postgres psql -U n8nuser -d n8n -c "\dt"
```

### Test Health Endpoint
```bash
curl http://localhost/health
```

### View Logs
```bash
docker compose logs -f n8n
```

### Restart Services
```bash
docker compose restart n8n
```

## 🐛 Troubleshooting

### Common Issues

**Containers won't start:**
```bash
docker compose down
docker compose up -d
```

**Database connection errors:**
- Check .env credentials match
- Wait for postgres health check (10s intervals)
- Verify network: `docker network inspect project-7-n8n-automation_n8n_network`

**n8n not accessible:**
- Check nginx logs: `docker compose logs nginx`
- Verify port 80 is not in use
- Try direct access: `http://localhost:5678`

**Workflow execution fails:**
- Check credentials in n8n
- Verify external API keys
- Review node error messages
- Check database permissions

## 📤 Deliverables

### Code Deliverables
- [x] `docker-compose.yml` - Fully functional Docker setup
- [x] `nginx.conf` - Reverse proxy configuration
- [x] `.env.example` - Environment template
- [x] `docs/database_schema.sql` - Complete database schema
- [ ] Workflow JSON exports (6 files)

### Documentation Deliverables
- [x] Technical Architecture (this README)
- [x] Setup Instructions
- [x] Database Schema Documentation
- [ ] Workflow-specific documentation
- [ ] Screenshots of each workflow
- [ ] Demo video (3-5 minutes)

## 🔐 Security Best Practices

1. **Change default passwords** in `.env` before deployment
2. **Use strong encryption keys** for N8N_ENCRYPTION_KEY
3. **Remove port 5432** from docker-compose.yml in production
4. **Enable HTTPS** with SSL certificates
5. **Restrict webhook paths** with authentication
6. **Regular backups** of PostgreSQL volume
7. **Monitor logs** for suspicious activity

## 📚 Additional Resources

- [n8n Documentation](https://docs.n8n.io/)
- [Docker Compose Reference](https://docs.docker.com/compose/compose-file/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [Nginx Documentation](https://nginx.org/en/docs/)

## 👥 Team Roles (if group project)

| Role | Responsibilities | Skills Needed |
|------|-----------------|---------------|
| DevOps Lead | Docker setup, networking, deployment | Docker, Linux, networking |
| Backend/DB | Database schema, n8n configuration | SQL, n8n internals |
| Workflow Developer | Building automation workflows | API knowledge, logic design |
| Documentation | Reports, screenshots, presentation | Technical writing |

---

**END OF README**

For detailed implementation guide, refer to the original Project7_Complete_Guide.docx
