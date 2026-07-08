## 2026-07-08 - [Optimization: Python to jq for JSON parsing]
**Learning:** In this environment, `python3 -c` interpreter startup overhead for simple JSON tasks ranges from approximately 260ms to 450ms per call, while `jq` handles similar tasks in approximately 4ms to 8ms. This difference is significant for interactive scripts or orchestration files.
**Action:** Use `jq` for lightweight JSON parsing and manipulation in shell scripts and orchestration files to reduce process startup overhead.
