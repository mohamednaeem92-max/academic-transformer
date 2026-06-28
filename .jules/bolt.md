## 2024-06-28 - JSON Processing Efficiency
**Learning:** In this environment, `python3 -c` has significant interpreter startup overhead (~1s) compared to `jq` (~35ms) for simple JSON extraction tasks.
**Action:** Prefer `jq` over `python3` for lightweight JSON parsing and manipulation in shell scripts and orchestration files to improve responsiveness.
