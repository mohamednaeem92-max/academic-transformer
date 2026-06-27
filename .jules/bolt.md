## 2025-05-14 - Python vs jq for JSON parsing in Shell Scripts
**Learning:** Python's interpreter startup overhead is significant (~400ms per call in this environment) compared to `jq` (~6ms). For simple JSON extraction and generation in shell scripts or orchestration files, `jq` is ~60x faster and more efficient.
**Action:** Prefer `jq` over `python3 -c` for JSON tasks in bash scripts and orchestration files to eliminate unnecessary latency.
