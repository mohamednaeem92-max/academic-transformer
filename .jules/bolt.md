## 2025-07-05 - Optimize JSON processing using jq

**Learning:** Python interpreter startup overhead (~300ms) is significantly higher than jq (~5ms) for simple JSON tasks in shell scripts and orchestration files. This overhead accumulates in interactive pipelines or repeated script calls.

**Action:** Prefer `jq` over `python3 -c` for lightweight JSON parsing and creation in shell-based workflows and documentation-driven orchestration.
