## 2026-06-07 - Optimization of JSON parsing in shell scripts and SKILL.md
**Learning:** Python interpreter startup overhead (~900ms) is significant compared to jq (~8ms) for simple JSON tasks in shell environments.
**Action:** Use jq instead of python3 -c for lightweight JSON parsing and manipulation in shell scripts and orchestration files.
