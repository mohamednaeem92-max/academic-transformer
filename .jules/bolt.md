## 2025-05-14 - Python vs jq overhead in short-lived scripts
**Learning:** In this environment, `python3 -c` has a significant startup overhead (~1s) compared to `jq` (~12ms) for simple JSON tasks.
**Action:** Use `jq` for all JSON parsing and generation in shell scripts and orchestration files to minimize execution time and improve responsiveness.
