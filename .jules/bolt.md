# Bolt's Journal - Critical Learnings Only

## 2026-06-11 - Optimize JSON parsing with jq
**Learning:** In this environment, `python3 -c` has a significant startup overhead (~1.3s) compared to `jq` (~40ms). For simple JSON extraction in shell scripts or orchestration files, `jq` is much more efficient.
**Action:** Use `jq` instead of `python3 -c` for JSON manipulation in performance-sensitive paths.
