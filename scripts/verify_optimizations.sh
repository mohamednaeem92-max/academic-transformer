#!/usr/bin/env bash
# scripts/verify_optimizations.sh
set -euo pipefail

# Setup
TEST_CONFIG="test_config.json"
echo '{"bot_token": "token123", "chat_id": "chat456"}' > "$TEST_CONFIG"

# 1. Test Reading
echo "--- Testing Reading ---"
PY_TOKEN=$(python3 -c "import json; print(json.load(open('$TEST_CONFIG'))['bot_token'])")
JQ_TOKEN=$(jq -r '.bot_token' "$TEST_CONFIG")

if [ "$PY_TOKEN" == "$JQ_TOKEN" ]; then
    echo "SUCCESS: Reading logic matches ('$PY_TOKEN')"
else
    echo "FAILURE: Reading logic mismatch (PY: '$PY_TOKEN', JQ: '$JQ_TOKEN')"
    exit 1
fi

# 2. Test Writing
echo "--- Testing Writing ---"
BOT_TOKEN="new_token"
CHAT_ID="new_chat"
PY_WRITE_FILE="py_write.json"
JQ_WRITE_FILE="jq_write.json"

python3 -c "
import json
json.dump({'bot_token': '$BOT_TOKEN', 'chat_id': '$CHAT_ID'},
          open('$PY_WRITE_FILE', 'w'))
"

# Use -c to output compact JSON to match python's json.dump default (no indent)
jq -c -n --arg bt "$BOT_TOKEN" --arg ci "$CHAT_ID" \
   '{bot_token: $bt, chat_id: $ci}' > "$JQ_WRITE_FILE"

# Python's json.dump doesn't add a newline at the end, but jq -c does.
# Let's normalize by making sure both have exactly one newline or compare content.
# Actually, let's just check if the parsed JSON is identical.
if diff <(jq -S . "$PY_WRITE_FILE") <(jq -S . "$JQ_WRITE_FILE") > /dev/null; then
    echo "SUCCESS: Writing logic matches (normalized)"
else
    echo "FAILURE: Writing logic mismatch"
    cat "$PY_WRITE_FILE"
    echo ""
    cat "$JQ_WRITE_FILE"
    exit 1
fi

# 3. Test Error Extraction
echo "--- Testing Error Extraction ---"
RESPONSE='{"ok":false,"description":"Bad Request: chat not found"}'
PY_ERR=$(echo "$RESPONSE" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('description','unknown error'))" 2>/dev/null || echo "unknown error")
JQ_ERR=$(echo "$RESPONSE" | jq -e -r '.description' 2>/dev/null || echo "unknown error")

if [ "$PY_ERR" == "$JQ_ERR" ]; then
    echo "SUCCESS: Error extraction matches ('$PY_ERR')"
else
    echo "FAILURE: Error extraction mismatch (PY: '$PY_ERR', JQ: '$JQ_ERR')"
    exit 1
fi

echo "--- Testing Error Extraction with Non-JSON ---"
NON_JSON="Not found"
PY_ERR_NJ=$(echo "$NON_JSON" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('description','unknown error'))" 2>/dev/null || echo "unknown error")
JQ_ERR_NJ=$(echo "$NON_JSON" | jq -e -r '.description' 2>/dev/null || echo "unknown error")

if [ "$PY_ERR_NJ" == "$JQ_ERR_NJ" ]; then
    echo "SUCCESS: Non-JSON error extraction matches ('$PY_ERR_NJ')"
else
    echo "FAILURE: Non-JSON error extraction mismatch (PY: '$PY_ERR_NJ', JQ: '$JQ_ERR_NJ')"
    exit 1
fi

# 4. Test Success Check
echo "--- Testing Success Check ---"
SUCCESS_RESPONSE='{"ok":true,"result":{}}'

if echo "$SUCCESS_RESPONSE" | grep -q '"ok":true'; then
    GREP_RESULT="pass"
else
    GREP_RESULT="fail"
fi

if echo "$SUCCESS_RESPONSE" | jq -e '.ok' > /dev/null 2>&1; then
    JQ_RESULT="pass"
else
    JQ_RESULT="fail"
fi

if [ "$GREP_RESULT" == "$JQ_RESULT" ]; then
    echo "SUCCESS: Success check matches ('$GREP_RESULT')"
else
    echo "FAILURE: Success check mismatch (GREP: '$GREP_RESULT', JQ: '$JQ_RESULT')"
    exit 1
fi

# Cleanup
rm "$TEST_CONFIG" "$PY_WRITE_FILE" "$JQ_WRITE_FILE"
echo "--- All Verifications Passed! ---"
