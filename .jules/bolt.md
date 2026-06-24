## 2025-05-14 - Python Startup Overhead vs jq
**Learning:** In this environment, `python3 -c` has a massive startup overhead (~1s) compared to `jq` (~0.04s) for simple JSON tasks. Repeatedly calling Python for micro-tasks in shell scripts or orchestration files significantly degrades performance.
**Action:** Use `jq` for all lightweight JSON parsing and manipulation in shell scripts and orchestration instructions to ensure lightning-fast execution.
