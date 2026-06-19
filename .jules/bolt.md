## 2025-05-14 - [JSON Parsing Optimization]
**Learning:** For small JSON parsing tasks in CLI tools or shell scripts, `python3 -c` has significant interpreter startup overhead (~900ms-1.4s), whereas `jq` is extremely lightweight (~8ms-45ms).
**Action:** Use `jq` instead of `python3` for JSON manipulation in orchestration files and helper scripts to provide a more responsive interactive experience.
