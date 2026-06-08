# BOLT'S JOURNAL - CRITICAL LEARNINGS ONLY

## 2025-05-14 - Python vs jq for JSON Processing in Shell
**Learning:** In this environment, `python3 -c` has a significant interpreter startup overhead (~340ms to ~1.7s) compared to `jq` (~6ms to ~40ms). Using `jq` for small JSON tasks in shell scripts or orchestration files provides a massive relative performance gain (up to 50x) and improves script responsiveness.
**Action:** Always prefer `jq` over `python3` for JSON parsing and generation in shell scripts. Use `jq --arg` for safe variable passing.

## 2025-05-14 - Robust JSON Boolean Checks
**Learning:** Using `grep -q '"ok":true'` is brittle and can fail if the JSON format changes slightly (e.g., spacing). `jq -e '.ok'` is the robust way to check boolean fields in shell scripts.
**Action:** Use `if echo "$JSON" | jq -e '.field' > /dev/null 2>&1; then` for boolean checks in scripts.
