#!/bin/bash

echo "Active Keeper - Teams Token Setup"
echo "=================================="
echo ""

read -p "Enter your Azure Client ID: " CLIENT_ID

echo ""
echo "Getting device code..."
echo ""

RESPONSE=$(curl -s -X POST "https://login.microsoftonline.com/common/oauth2/v2.0/devicecode" \
  -d "client_id=$CLIENT_ID" \
  -d "scope=Presence.ReadWrite offline_access")

USER_CODE=$(echo $RESPONSE | python3 -c "import sys, json; print(json.load(sys.stdin)['user_code'])")
DEVICE_CODE=$(echo $RESPONSE | python3 -c "import sys, json; print(json.load(sys.stdin)['device_code'])")

echo "1. Open this URL in your browser: https://microsoft.com/devicelogin"
echo "2. Enter this code: $USER_CODE"
echo ""
read -p "Press Enter after you've signed in..."

echo ""
echo "Getting token..."

TOKEN_RESPONSE=$(curl -s -X POST "https://login.microsoftonline.com/common/oauth2/v2.0/token" \
  -d "client_id=$CLIENT_ID" \
  -d "grant_type=device_code" \
  -d "device_code=$DEVICE_CODE")

REFRESH_TOKEN=$(echo $TOKEN_RESPONSE | python3 -c "import sys, json; print(json.load(sys.stdin).get('refresh_token', 'ERROR'))")

if [ "$REFRESH_TOKEN" = "ERROR" ]; then
  echo "Error occurred:"
  echo $TOKEN_RESPONSE
else
  echo ""
  echo "=================================="
  echo "SUCCESS! Add these to GitHub Secrets:"
  echo "=================================="
  echo ""
  echo "TEAMS_CLIENT_ID: $CLIENT_ID"
  echo ""
  echo "TEAMS_REFRESH_TOKEN:"
  echo "$REFRESH_TOKEN"
fi
