---
name: memoir-to-test-v2
description: Cross-language contract verification and state promotion
---

## What I do
- **Language-Agnostic Audit**: Scan `MEMOIR.md` for `[/]` and identify the required test runner.
- **Dynamic Test Generation**: Create verification scripts using the stack-appropriate framework.
- **Promotion Protocol**: Only promote to `[x]` if the **Specific Language Test Runner** returns exit code 0.

## How I work (The Trial Loop)

### 1. Tool Selection
- **Python Context**: Use `pytest` or `unittest`.
- **JS Context**: Use `jest`, `mocha`, or `vitest`.
- **C/C++ Context**: Use `GTest`, `Unity`, or custom `Makefile test`.

### 2. The Verification Logic
- **Signature Check**: 
  - Python: `inspect` module.
  - JS: Static analysis or `typeof` checks.
  - C/C++: Header (`.h`) consistency check or dry-run compilation.
- **Behavioral Check**: Execute logic and verify output patterns.

### 3. The Sync Phase
- **PASS**: Update `[/]` to `[x]`.
- **FAIL**: Revert `[/]` to `[ ]` and log the "Compiler/Test Error" in Tech Debt.
