## 2025-05-15 - Python Startup Overhead vs jq
**Learning:** In environments where quick CLI tools are orchestrated (like shell scripts or skill definitions), the overhead of starting the Python interpreter for simple JSON tasks is significant (~1s vs ~0.01s for `jq`).
**Action:** Use `jq` for JSON parsing and manipulation in shell scripts and orchestration files to eliminate interpreter startup lag and improve overall pipeline responsiveness.
