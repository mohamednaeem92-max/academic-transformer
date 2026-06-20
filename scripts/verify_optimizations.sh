#!/usr/bin/env bash
set -euo pipefail

# Mock responses
SUCCESS_RESP='{"ok":true,"result":{"message_id":123}}'
ERROR_RESP='{"ok":false,"error_code":400,"description":"Bad Request: chat not found"}'
MALFORMED_RESP='not json'

echo "Testing SUCCESS response parsing..."
if echo "$SUCCESS_RESP" | jq -e '.ok' > /dev/null 2>&1; then
  echo "✅ Success flag correctly identified"
else
  echo "❌ Failed to identify success flag"
  exit 1
fi

echo "Testing ERROR response parsing..."
if echo "$ERROR_RESP" | jq -e '.ok' > /dev/null 2>&1; then
  echo "❌ Incorrectly identified error as success"
  exit 1
else
  echo "✅ Error flag correctly identified"
  DESC=$(echo "$ERROR_RESP" | jq -r '.description // "unknown error"' 2>/dev/null || echo "unknown error")
  if [[ "$DESC" == "Bad Request: chat not found" ]]; then
    echo "✅ Error description correctly extracted: $DESC"
  else
    echo "❌ Failed to extract error description: $DESC"
    exit 1
  fi
fi

echo "Testing MALFORMED response parsing..."
if echo "$MALFORMED_RESP" | jq -e '.ok' > /dev/null 2>&1; then
  echo "❌ Incorrectly identified malformed as success"
  exit 1
else
  echo "✅ Malformed response correctly handled"
  DESC=$(echo "$MALFORMED_RESP" | jq -r '.description // "unknown error"' 2>/dev/null || echo "unknown error")
  if [[ "$DESC" == "unknown error" ]]; then
    echo "✅ Fallback description correctly used"
  else
    echo "❌ Failed to use fallback description: $DESC"
    exit 1
  fi
fi

echo "Testing credential loading..."
CONFIG_FILE=$(mktemp)
echo '{"bot_token": "abc:123", "chat_id": "999"}' > "$CONFIG_FILE"
BT=$(jq -r '.bot_token' "$CONFIG_FILE")
CI=$(jq -r '.chat_id' "$CONFIG_FILE")
if [[ "$BT" == "abc:123" && "$CI" == "999" ]]; then
  echo "✅ Credentials correctly loaded from JSON"
else
  echo "❌ Credential loading failed: BT=$BT, CI=$CI"
  exit 1
fi

echo "All tests passed!"
rm "$CONFIG_FILE"
