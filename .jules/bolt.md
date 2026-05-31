## 2025-05-14 - Python JSON overhead vs jq
**Learning:** In a containerized or resource-constrained environment, `python3 -c` has a significant startup overhead (~250-300ms) compared to `jq` (~5ms) for simple JSON parsing or generation tasks. This overhead compounds when called multiple times in orchestration scripts or loops.
**Action:** Prefer `jq` over `python3 -c` for lightweight JSON manipulation in shell scripts and orchestration files.
