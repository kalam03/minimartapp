#!/bin/sh
# Overwrite apiBaseUrl in config.json from the API_BASE_URL environment variable.
if [ -n "$API_BASE_URL" ]; then
  sed -i "s|\"apiBaseUrl\": *\"[^\"]*\"|\"apiBaseUrl\": \"$API_BASE_URL\"|" /usr/share/nginx/html/config.json
  echo "config.json apiBaseUrl set to $API_BASE_URL"
fi
