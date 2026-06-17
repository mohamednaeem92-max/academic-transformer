#!/usr/bin/env bash
set -euo pipefail

echo "Testing jq-based JSON parsing logic..."

# Test successful response parsing
RESPONSE_OK='{"ok": true, "result": {"message_id": 123}}'
if echo "$RESPONSE_OK" | jq -e '.ok' > /dev/null 2>&1; then
  echo "✅ OK: .ok is true detected correctly"
else
  echo "❌ FAIL: .ok is true not detected"
fi

# Test error response parsing
RESPONSE_ERR='{"ok": false, "error_code": 400, "description": "Bad Request: chat not found"}'
if echo "$RESPONSE_ERR" | jq -e '.ok' > /dev/null 2>&1; then
  echo "❌ FAIL: .ok is false detected as true"
else
  echo "✅ OK: .ok is false detected correctly"
  ERR_MSG=$(echo "$RESPONSE_ERR" | jq -r '.description // "unknown error"')
  if [[ "$ERR_MSG" == "Bad Request: chat not found" ]]; then
    echo "✅ OK: error description extracted correctly"
  else
    echo "❌ FAIL: error description extracted incorrectly: $ERR_MSG"
  fi
fi

# Test missing description
RESPONSE_ERR_NO_DESC='{"ok": false, "error_code": 500}'
ERR_MSG=$(echo "$RESPONSE_ERR_NO_DESC" | jq -r '.description // "unknown error"')
if [[ "$ERR_MSG" == "unknown error" ]]; then
  echo "✅ OK: missing description handled correctly"
else
  echo "❌ FAIL: missing description handled incorrectly: $ERR_MSG"
fi

# Test credential saving logic
MOCK_BOT_TOKEN="123:ABC"
MOCK_CHAT_ID="456"
JSON_OUT=$(jq -n --arg bt "$MOCK_BOT_TOKEN" --arg ci "$MOCK_CHAT_ID" '{bot_token: $bt, chat_id: $ci}')
BT_OUT=$(echo "$JSON_OUT" | jq -r '.bot_token')
CI_OUT=$(echo "$JSON_OUT" | jq -r '.chat_id')

if [[ "$BT_OUT" == "$MOCK_BOT_TOKEN" && "$CI_OUT" == "$MOCK_CHAT_ID" ]]; then
  echo "✅ OK: credential JSON generation and parsing verified"
else
  echo "❌ FAIL: credential JSON generation or parsing failed"
fi

echo "All logic checks completed!"
