## 2025-05-14 - Replace python3 JSON parsing with jq
**Learning:** python3 interpreter startup overhead is ~300ms in this environment, while jq is ~5ms. For shell scripts and orchestration tasks performing simple JSON operations, jq is significantly faster and more robust.
**Action:** Prefer jq over python3 for JSON parsing and creation in shell-based workflows.
