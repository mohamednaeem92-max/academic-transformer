## 2025-05-14 - Replace Python JSON parsing with jq
**Learning:** Python's interpreter startup overhead (~1s) is a significant bottleneck for CLI tools and orchestration scripts compared to jq (~0.08s). Replacing `python3 -c` with `jq` also improves security by using `--arg` to handle shell variables safely.
**Action:** Prefer `jq` for JSON processing in shell scripts and documentation snippets to improve performance and security.
