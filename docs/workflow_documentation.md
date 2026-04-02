# Workflow Documentation

This document provides detailed information about each of the 6 automation workflows.

## Workflow 1: Weather Alert System

**Purpose:** Monitor weather conditions and send alerts when temperatures are extreme (below 0°C or above 30°C).

### Configuration
- **Trigger:** Schedule (every hour)
- **API Required:** OpenWeatherMap API
- **Database Table:** weather_events
- **Notifications:** Slack

### Setup Instructions
1. Get API key from https://openweathermap.org/api
2. Add to `.env`: `OPENWEATHER_API_KEY=your_key_here`
3. Set your city in `.env`: `WEATHER_CITY=London`
4. Configure Slack webhook URL in `.env`

### Testing
```bash
# Manually trigger via curl
curl -X POST http://localhost/webhook/weather-test
```

---

## Workflow 2: GitHub Issue Tracker

**Purpose:** Automatically track new GitHub issues and notify the team via Slack.

### Configuration
- **Trigger:** Webhook (POST to `/github-issues`)
- **Database Table:** github_issues
- **Notifications:** Slack

### Setup Instructions
1. Create a GitHub webhook in your repository settings
2. Payload URL: `http://your-domain/webhook/github-issues`
3. Content type: application/json
4. Events: Issues

### Sample Webhook Payload
```json
{
  "issue": {
    "id": 12345,
    "title": "Bug found",
    "html_url": "https://github.com/user/repo/issues/1",
    "state": "open",
    "user": {"login": "john_dev"},
    "labels": [{"name": "bug"}],
    "created_at": "2026-03-28T10:00:00Z"
  },
  "repository": {
    "full_name": "user/repo"
  }
}
```

---

## Workflow 3: Contact Form Pipeline

**Purpose:** Handle website contact form submissions with validation, confirmation emails, and admin notifications.

### Configuration
- **Trigger:** Webhook (POST to `/contact-form`)
- **Database Table:** contact_submissions
- **Email Service:** Gmail (OAuth2)
- **Validation:** Email format and message required

### Setup Instructions
1. Configure Gmail OAuth2 credentials in n8n
2. Update admin email in workflow: `admin@yourcompany.com`
3. Test with sample form data

### Sample Form Submission
```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "subject": "Support Request",
  "message": "I need help with..."
}
```

---

## Workflow 4: Daily Sales Report

**Purpose:** Generate and send daily sales summaries every evening at 6 PM.

### Configuration
- **Trigger:** Schedule (daily at 18:00)
- **Database Table:** daily_sales
- **Notifications:** Slack + Gmail (HTML report)

### Features
- Calculates total orders, revenue, average order value
- Identifies highest and lowest transactions
- Sends Slack summary to #sales channel
- Emails formatted HTML report to manager

### Customization
- Change delivery time in Schedule Trigger node
- Update recipient email addresses
- Modify report formatting in Set node

---

## Workflow 5: Server Health Monitor

**Purpose:** Monitor application health every 5 minutes and alert on failures.

### Configuration
- **Trigger:** Schedule (cron: `*/5 * * * *`)
- **Database Table:** health_checks
- **Notifications:** Slack (on failure only)

### Monitoring Logic
- Checks HTTP endpoint status code
- Measures response time
- Alerts if:
  - Status code ≠ 200
  - Response time > 2000ms

### Setup Instructions
1. Update health check URL: `http://your-app.com/health`
2. Configure Slack webhook for #ops channel
3. Adjust timeout threshold as needed

---

## Workflow 6: New User Welcome Flow

**Purpose:** Welcome new users and notify the team when someone registers.

### Configuration
- **Trigger:** Webhook (POST to `/new-user`)
- **Database Table:** user_registrations
- **Email Service:** Gmail
- **Notifications:** Slack

### Setup Instructions
1. Configure Gmail OAuth2 in n8n
2. Customize welcome email template
3. Set up Slack notifications to #new-users

### Sample Registration Payload
```json
{
  "user_id": "usr_123",
  "name": "John Doe",
  "email": "john@example.com",
  "plan": "premium"
}
```

---

## Common Issues & Solutions

### Issue: Workflows not triggering
**Solution:** Check that n8n can reach external services. Verify network configuration in docker-compose.yml.

### Issue: Database connection errors
**Solution:** Ensure PostgreSQL is healthy before importing workflows. Run: `docker compose logs postgres`

### Issue: Email sending fails
**Solution:** Verify Gmail OAuth2 credentials are properly configured in n8n credentials.

### Issue: Slack notifications not received
**Solution:** Check webhook URL in `.env` file and verify Slack app permissions.

---

## Importing Workflows

1. Open n8n dashboard (http://localhost)
2. Go to Workflows → Add workflow
3. Click three dots menu → Import from File
4. Select JSON file from `workflows/` directory
5. Configure credentials for each node
6. Activate workflow

## Exporting Workflows

1. Open workflow in n8n editor
2. Click three dots menu → Download
3. Save to `workflows/` directory
4. Update this documentation if changes made

---

**Last Updated:** March 28, 2026
**Version:** 1.0
