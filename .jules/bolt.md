## 2025-05-14 - Python Startup Overhead vs jq
**Learning:** In this environment, `python3 -c` has a significant startup overhead (~1s), whereas `jq` is extremely fast (~8ms). For simple JSON parsing and manipulation in shell scripts or orchestration files, `jq` is preferred.
**Action:** Replace `python3 -c` with `jq` for lightweight JSON tasks to improve responsiveness of interactive pipelines and scripts.
