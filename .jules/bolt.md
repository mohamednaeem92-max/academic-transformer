## 2025-05-14 - Python 3 Interpreter Overhead for JSON
**Learning:** In this environment, `python3` has a significant startup overhead (~850ms) compared to `jq` (~7ms). Using Python for simple JSON parsing in shell scripts or orchestration files introduced avoidable latency.
**Action:** Use `jq` (v1.7+) for JSON manipulation in scripts and `SKILL.md` orchestration to ensure near-instantaneous processing.
