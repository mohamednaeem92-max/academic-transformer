## 2024-05-15 - Python Startup Overhead vs jq
**Learning:** Calling `python3 -c` for small JSON parsing tasks in shell scripts introduces significant overhead (~280ms-900ms per call in this environment) compared to `jq` (~6ms-10ms). This is particularly noticeable in orchestration scripts or CLI tools where multiple calls might be made.
**Action:** Use `jq` for all JSON parsing and generation in shell scripts and orchestration files when the environment supports it (v1.7+ is available here).
