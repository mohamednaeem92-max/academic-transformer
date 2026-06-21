# Bolt's Journal - Critical Learnings

## 2025-05-14 - Python vs jq for JSON parsing in shell
**Learning:** Python's interpreter startup overhead (~300ms) is significant for simple JSON tasks in shell scripts compared to jq (~5ms). In this environment, 10 iterations of Python JSON parsing took ~3.2s, while jq took ~0.05s.
**Action:** Prefer jq for lightweight JSON manipulation in orchestration files and shell scripts to eliminate interpreter overhead.
