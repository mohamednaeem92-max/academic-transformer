# Bolt Journal

## 2026-07-04 - Python vs jq overhead
**Learning:** In this environment, `python3 -c` has a significant startup overhead (~500ms) compared to `jq` (~10ms) for simple JSON parsing tasks.
**Action:** Use `jq` for JSON parsing and creation in shell scripts and orchestration instructions to improve responsiveness.
