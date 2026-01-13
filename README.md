# Active Keeper

Automatically stay "active" on Slack and Microsoft Teams using GitHub Actions.

## How It Works

- Runs every 5 minutes on weekdays, 09:00-19:00 (GMT+3)
- Sets a random start time (09:00-10:00) and end time (18:00-19:00) each day
- No need to keep your computer running - it works in the cloud

## Quick Start

1. **Fork this repository**
2. **Add your secrets** (Settings > Secrets and variables > Actions)
3. **Done!** The workflow will run automatically

---

## Slack Setup

### Required Secrets
- `SLACK_TOKEN` - Your Slack API token
- `SLACK_COOKIE` - Your Slack cookie value

### How to Get Token and Cookie

1. Open Slack web app (app.slack.com)
2. Open Developer Tools (F12)
3. Go to **Network** tab
4. Perform any action and find the request headers:
   - `Authorization: Bearer xoxc-...` → copy as `SLACK_TOKEN`
   - `Cookie: d=...` → copy value after `d=` as `SLACK_COOKIE`

---

## Teams Setup

### Required Secrets
- `TEAMS_CLIENT_ID` - Azure Application ID
- `TEAMS_REFRESH_TOKEN` - OAuth refresh token

### Step 1: Azure App Registration

1. Go to [Azure Portal](https://portal.azure.com)
2. **Azure Active Directory** > **App registrations** > **New registration**
3. Settings:
   - Name: `Active Keeper`
   - Account types: **Multitenant**
   - Redirect URI: **Public client** → `http://localhost`
4. Click **Register**
5. Copy the **Application (client) ID** → this is your `TEAMS_CLIENT_ID`

### Step 2: API Permissions

1. Go to **API permissions**
2. **Add a permission** > **Microsoft Graph** > **Delegated permissions**
3. Add: `Presence.ReadWrite` and `offline_access`
4. Click **Add permissions**

### Step 3: Get Refresh Token

Run the helper script:
```bash
chmod +x setup.sh
./setup.sh
```

Or manually:

```bash
# Get device code
curl -X POST "https://login.microsoftonline.com/common/oauth2/v2.0/devicecode" \
  -d "client_id=YOUR_CLIENT_ID" \
  -d "scope=Presence.ReadWrite offline_access"

# Go to https://microsoft.com/devicelogin and enter the code
# Then get the token:

curl -X POST "https://login.microsoftonline.com/common/oauth2/v2.0/token" \
  -d "client_id=YOUR_CLIENT_ID" \
  -d "grant_type=device_code" \
  -d "device_code=YOUR_DEVICE_CODE"
```

Copy `refresh_token` from response → this is your `TEAMS_REFRESH_TOKEN`

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| Slack: "invalid_auth" | Get new token and cookie |
| Teams: "Token error" | Refresh token expired, run setup.sh again |
| Teams: "Permission denied" | Company IT policy may block this |

---

## Disclaimer

This is for educational purposes only. Use at your own responsibility.
