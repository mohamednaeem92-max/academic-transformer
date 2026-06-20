#!/usr/bin/env bash
set -euo pipefail

ITERATIONS=50
CONFIG_FILE=$(mktemp)
echo '{"bot_token": "abc:123", "chat_id": "999"}' > "$CONFIG_FILE"

echo "Benchmarking credential extraction ($ITERATIONS iterations)..."

echo "--- Python3 ---"
time for i in $(seq 1 $ITERATIONS); do
  BT=$(python3 -c "import json; print(json.load(open('$CONFIG_FILE'))['bot_token'])")
  CI=$(python3 -c "import json; print(json.load(open('$CONFIG_FILE'))['chat_id'])")
done

echo "--- jq ---"
time for i in $(seq 1 $ITERATIONS); do
  BT=$(jq -r '.bot_token' "$CONFIG_FILE")
  CI=$(jq -r '.chat_id' "$CONFIG_FILE")
done

RESP_FILE=$(mktemp)
echo '{"ok":false,"description":"Some error occurred"}' > "$RESP_FILE"

echo ""
echo "Benchmarking error description extraction ($ITERATIONS iterations)..."

echo "--- Python3 ---"
time for i in $(seq 1 $ITERATIONS); do
  ERROR_MSG=$(cat "$RESP_FILE" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('description','unknown error'))" 2>/dev/null || echo "unknown error")
done

echo "--- jq ---"
time for i in $(seq 1 $ITERATIONS); do
  ERROR_MSG=$(jq -r '.description // "unknown error"' "$RESP_FILE" 2>/dev/null || echo "unknown error")
done

rm "$CONFIG_FILE" "$RESP_FILE"
