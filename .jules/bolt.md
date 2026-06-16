# Bolt's Journal - Critical Learnings

## 2025-05-14 - Python vs jq overhead
**Learning:** Python3 interpreter startup overhead is significant (~370ms) compared to jq (~6ms) for simple JSON parsing in shell environments.
**Action:** Prefer jq for lightweight JSON manipulation in scripts and orchestration files to maintain responsiveness.
