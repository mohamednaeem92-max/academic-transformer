## 2026-06-06 - Python vs jq overhead
**Learning:** Python 3 interpreter startup and json module import overhead is significant (~350ms) compared to jq (~6ms) in this environment. For simple JSON parsing or generation in shell scripts or orchestration files, jq is orders of magnitude faster.
**Action:** Use jq for all lightweight JSON manipulation in shell scripts and SKILL.md files to maintain low latency in the pipeline.
