## 2025-05-14 - Replace Python with jq for JSON Tasks
**Learning:** `python3 -c` interpreter startup overhead for simple JSON tasks ranges from ~260ms to 1.4s per call in this environment, while `jq` handles similar tasks in ~4ms to 45ms. Accumulating these overheads in orchestration scripts significantly degrades performance and responsiveness.
**Action:** For lightweight JSON parsing and manipulation in shell scripts and orchestration files, prioritize `jq` (v1.7+) over `python3`. Use `jq -e` for robust success checks and `jq --arg` for safe variable injection.
