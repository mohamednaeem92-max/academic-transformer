## 2025-05-14 - Python vs jq overhead in shell scripts
**Learning:** In this environment, `python3 -c` has a massive startup overhead (~1260ms) compared to `jq` (~8ms) for simple JSON tasks. Repeatedly calling Python in shell scripts or orchestration files significantly degrades performance and user experience.
**Action:** Always prefer `jq` for JSON processing in shell scripts and orchestration snippets. Use `jq -e` for boolean flag checks and `jq --arg` for safe variable injection.
