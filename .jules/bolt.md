## 2024-05-15 - Python interpreter overhead in shell scripts
**Learning:** Python 3 startup overhead in this environment is significant (~340ms to ~1.7s) compared to jq (~6ms to ~40ms). Using Python for simple JSON parsing in shell scripts or orchestration files introduced a noticeable delay.
**Action:** Use jq (v1.7+) for JSON manipulation in shell scripts and SKILL.md files to maintain responsiveness, especially for interactive components like the Telegram export.
