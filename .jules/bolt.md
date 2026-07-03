## 2024-05-24 - Python Interpreter Overhead in Orchestration
**Learning:** Using `python3 -c` for lightweight JSON parsing in shell scripts and orchestration files (like `SKILL.md`) introduces significant interpreter startup overhead (~370ms per call in this environment). In contrast, `jq` handles the same tasks in approximately 6ms, providing a ~60x performance improvement for these orchestration steps.
**Action:** Prefer `jq` over `python3` for JSON manipulation in shell scripts and orchestration instructions to keep the developer experience responsive.
