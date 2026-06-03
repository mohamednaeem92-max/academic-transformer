## 2026-06-03 - Python vs jq overhead
**Learning:** Python interpreter startup takes ~850ms in this environment, while jq takes ~7ms. Using Python for simple JSON parsing in shell scripts or orchestration files significantly slows down execution.
**Action:** Replace Python JSON processing with jq for simple tasks in scripts and SKILL.md.
