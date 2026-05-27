## 2025-01-24 - Optimization of JSON processing in shell orchestration

**Learning:** In short-lived shell scripts and orchestration snippets, `python3` introduces significant overhead (~900ms) due to interpreter startup. `jq` is a much faster alternative (~10ms) for JSON parsing and creation in these contexts.

**Action:** Prefer `jq` over `python3` for JSON manipulation in bash scripts and `.md` orchestration files to maintain pipeline responsiveness.
