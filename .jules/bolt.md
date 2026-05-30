## 2025-05-15 - [JSON Parsing Performance]
**Learning:** In this environment, `python3` has a significant startup overhead (~250ms) compared to `jq` (~5ms). For simple JSON parsing or manipulation in shell scripts, `jq` is much more efficient.
**Action:** Prefer `jq` over `python3` for lightweight JSON operations in bash scripts and orchestration files.
