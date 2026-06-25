## 2025-05-15 - Python vs jq overhead in shell scripts
**Learning:** In this environment, `python3 -c` has significant interpreter startup overhead (~1.3s) compared to `jq` (~7ms) for simple JSON tasks in shell scripts. This delay accumulates and becomes a noticeable bottleneck in orchestration and utility scripts.
**Action:** Use `jq` for all JSON parsing and manipulation in shell scripts and orchestration files to ensure high performance and low latency.
