#!/bin/bash
# ==========================================
# Git Repository Setup Script
# Cloud Automation Platform Project
# ==========================================

set -e  # Exit on error

echo "🚀 Setting up Git Repository for Cloud Automation Platform"
echo "=========================================================="
echo ""

# Navigate to project directory
cd /home/yns/Desktop/cloude-project/project-7-n8n-automation

# Remove existing git repo if it exists
if [ -d ".git" ]; then
    echo "⚠️  Removing existing .git directory..."
    rm -rf .git
fi

# Initialize new git repository
echo "📁 Initializing new Git repository..."
git init --initial-branch=main

# Configure user information
echo "👤 Configuring Git user information..."
git config user.name "Youness Ibn Abdeslam"
git config user.email "younessibnabdeslam@gmail.com"

# Verify configuration
echo "✅ Git configuration:"
git config --list --local | grep -E "(user.name|user.email)"
echo ""

# ==========================================
# Commit 1: Project structure and directory setup
# ==========================================
echo "📝 Creating Commit 1: Project structure and directory setup..."
git add workflows/ backups/ scripts/
git commit -m "feat: Initialize project structure

- Create workflows directory for n8n workflow JSON files
- Create backups directory for database backups
- Create scripts directory for utility scripts
- Set up basic project folder hierarchy

Author: Youness Ibn Abdeslam <younessibnabdeslam@gmail.com>"
echo "✅ Commit 1 created"
echo ""

# ==========================================
# Commit 2: Docker Compose configuration
# ==========================================
echo "📝 Creating Commit 2: Docker Compose configuration..."
git add docker-compose.yml
git commit -m "feat: Add Docker Compose configuration

- Configure PostgreSQL 15 (Alpine) with health checks
- Configure n8n (latest) with PostgreSQL backend
- Configure Nginx reverse proxy with WebSocket support
- Set up custom bridge network (172.20.0.0/16)
- Configure persistent volumes (pg_data, n8n_data)
- Add port mappings: 80 (nginx), 5678 (n8n), 5432 (postgres)

Author: Youness Ibn Abdeslam <younessibnabdeslam@gmail.com>"
echo "✅ Commit 2 created"
echo ""

# ==========================================
# Commit 3: Nginx configuration
# ==========================================
echo "📝 Creating Commit 3: Nginx configuration..."
git add nginx.conf
git commit -m "feat: Add Nginx reverse proxy configuration

- Configure reverse proxy to n8n:5678
- Enable WebSocket upgrade headers (required for n8n)
- Add health check endpoint at /health
- Set client_max_body_size to 50MB for workflow imports
- Configure proper timeout settings (60s)

Author: Youness Ibn Abdeslam <younessibnabdeslam@gmail.com>"
echo "✅ Commit 3 created"
echo ""

# ==========================================
# Commit 4: Environment files
# ==========================================
echo "📝 Creating Commit 4: Environment files..."
git add .env.example .gitignore
git commit -m "feat: Add environment configuration and gitignore

- Create .env.example template with:
  * Database credentials (POSTGRES_DB, USER, PASSWORD)
  * n8n configuration (N8N_HOST, ENCRYPTION_KEY)
  * Timezone settings
  * API key placeholders
- Create .gitignore for:
  * Environment files (.env)
  * Docker volumes
  * Logs and OS files
  * IDE configurations
  * Backup files

Author: Youness Ibn Abdeslam <younessibnabdeslam@gmail.com>"
echo "✅ Commit 4 created"
echo ""

# ==========================================
# Commit 5: Database schema
# ==========================================
echo "📝 Creating Commit 5: Database schema..."
git add docs/database_schema.sql
git commit -m "feat: Add PostgreSQL database schema

Create 6 workflow tables with indexes:
- weather_events: Weather alert history
- github_issues: GitHub issue tracking
- contact_submissions: Contact form data
- daily_sales: Sales transactions
- health_checks: Application monitoring
- user_registrations: New user signups

Features:
- Serial primary keys
- Proper data types and constraints
- Indexes on frequently queried columns
- Sample data for testing

Author: Youness Ibn Abdeslam <younessibnabdeslam@gmail.com>"
echo "✅ Commit 5 created"
echo ""

# ==========================================
# Commit 6: Workflow JSON files
# ==========================================
echo "📝 Creating Commit 6: Workflow JSON files..."
git add workflows/*.json
git commit -m "feat: Add 6 n8n automation workflows

Implement production-ready workflows:
1. Weather Alert System - Hourly monitoring with Slack alerts
2. GitHub Issue Tracker - Webhook-based issue tracking
3. Contact Form Pipeline - Validation, emails, DB storage
4. Daily Sales Report - Scheduled reports via email & Slack
5. Server Health Monitor - 5-minute health checks
6. New User Welcome Flow - Automated onboarding

Each workflow includes:
- Proper node configuration
- Database integration
- External API connections
- Error handling logic

Author: Youness Ibn Abdeslam <younessibnabdeslam@gmail.com>"
echo "✅ Commit 6 created"
echo ""

# ==========================================
# Commit 7: Documentation files
# ==========================================
echo "📝 Creating Commit 7: Documentation files..."
git add README.md docs/QUICKSTART.md docs/workflow_documentation.md docs/IMPLEMENTATION_SUMMARY.md docs/DEPLOYMENT_SUCCESS.md
git commit -m "docs: Add comprehensive documentation

Create detailed documentation suite:
- README.md: Complete architecture guide (283 lines)
- QUICKSTART.md: 5-minute getting started guide (222 lines)
- workflow_documentation.md: Individual workflow guides (199 lines)
- IMPLEMENTATION_SUMMARY.md: Project overview (321 lines)
- DEPLOYMENT_SUCCESS.md: Deployment confirmation (374 lines)

Documentation includes:
- Architecture diagrams
- Setup instructions
- Configuration guides
- Testing procedures
- Troubleshooting tips
- Production checklist

Author: Youness Ibn Abdeslam <younessibnabdeslam@gmail.com>"
echo "✅ Commit 7 created"
echo ""

# ==========================================
# Commit 8: Scripts and additional configuration
# ==========================================
echo "📝 Creating Commit 8: Scripts and additional configuration..."
git add scripts/setup.sh
git commit -m "feat: Add automated setup script

Create setup.sh for automated deployment:
- Check Docker installation
- Create .env from template
- Set up directory structure
- Pull Docker images
- Start all services
- Display access information
- Show next steps

Script features:
- Error checking
- Progress indicators
- Helpful output messages
- Idempotent operations

Author: Youness Ibn Abdeslam <younessibnabdeslam@gmail.com>"
echo "✅ Commit 8 created"
echo ""

# ==========================================
# Add remote origin
# ==========================================
echo "🔗 Adding remote origin..."
git remote add origin https://github.com/sssyouna/cloude_project.git
echo "✅ Remote origin added: https://github.com/sssyouna/cloude_project.git"
echo ""

# ==========================================
# Show summary
# ==========================================
echo ""
echo "=========================================================="
echo "🎉 Git Repository Setup Complete!"
echo "=========================================================="
echo ""
echo "📊 Repository Statistics:"
git log --oneline | wc -l | xargs echo "   Total commits:"
echo ""
echo "📝 Commit History:"
git log --oneline
echo ""
echo "🌐 Remote Configuration:"
git remote -v
echo ""
echo "📁 Files Tracked:"
git ls-files | wc -l | xargs echo "   Total files:"
echo ""
echo "=========================================================="
echo ""
echo "🚀 Next Steps:"
echo "   1. Review commits: git log --stat"
echo "   2. Push to remote: git push -u origin main"
echo "   3. Verify on GitHub: https://github.com/sssyouna/cloude_project"
echo ""
echo "=========================================================="
