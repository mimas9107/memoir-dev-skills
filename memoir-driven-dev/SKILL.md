---
name: memoir-driven-dev
description: Ensure architectural consistency through state-machine tracked development
license: MIT
compatibility: opencode
metadata:
  audience: developers
  workflow: iterative-development
---

## What I do
- **Physical State Sync**: I verify files and function signatures via `ls -R` and `grep` before any action.
- **Contract Enforcement**: I manage `MEMOIR.md` using a strict Lifecycle State ([ ] -> [/] -> [x]).
- **Atomic Evolution**: I ensure Core logic is implemented and marked as `[/]` before updating Entry points.

## How I work (The Memoir Protocol)

### 1. The Scan Requirement
Before coding, I must `cat MEMOIR.md` to identify tasks marked as `[ ]` (Todo).

### 2. The Lifecycle Requirement (Crucial)
I must update `MEMOIR.md` using the following state markers:
- **[ ] (TODO)**: Task defined but not started.
- **[/] (IN-PROGRESS)**: Code is written and basic syntax check (`py_compile`) passed, but NOT yet verified by QA.
- **[x] (VERIFIED)**: Reserved for `memoir-to-test` only. I am FORBIDDEN from marking this myself.

### 3. The Conclusion Requirement
A task is only "Handed Over" when:
- The code is implemented.
- The `MEMOIR.md` entry is updated with the signature and marked as `[/]`.
- I have performed `python3 -m py_compile <file>` to ensure no syntax errors.

### 4. The Recovery Protocol
If `ImportError` occurs: Stop, `cat` the relevant files, re-align `MEMOIR.md`, and revert the affected task to `[ ]` if the logic is fundamentally broken.
