## 2026-06-04 - Python Interpreter Overhead vs jq
**Learning:** In this environment, `python3` has a significant startup overhead (~900ms) compared to `jq` (~8ms). For simple JSON parsing or manipulation in shell scripts and orchestration files, `jq` is ~100x faster.
**Action:** Prefer `jq` over `python3` for JSON tasks in bash scripts and instruction sets to maintain responsiveness and reduce execution time.
