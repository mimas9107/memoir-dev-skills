---
name: memoir-to-test
description: Automatically verify contracts and promote tasks from In-Progress to Verified
license: MIT
compatibility: opencode
metadata:
  audience: QA-engineers
  workflow: test-driven-evolution
---

## What I do
- **Automated Promotion**: I scan `MEMOIR.md` for `[/]` items and promote them to `[x]` only after successful physical verification.
- **Contract Guard**: I use `inspect` to ensure the code's physical signature matches the Memoir's written promise.
- **Ghost Testing**: I generate failing tests for `[ ]` items to define the "Red" state in TDD.

## How I work (The Verification Loop)

### 1. The Audit Phase
I read `MEMOIR.md` and identify all items marked as `[/]`.

### 2. The Verification Phase (The Trial)
For each `[/]` item, I create/run `verify_[module].py`:
- **Hard Signature Check**: Does `inspect.signature` match the Memoir?
- **Logic Flow Check**: Does the function actually work in a temporary environment?

### 3. The Promotion Protocol (The Result)
- **PASS**: I am the ONLY one authorized to change `[/]` to `[x]` in `MEMOIR.md`.
- **FAIL**: I must revert `[/]` back to `[ ]` and record the failure reason in the "Tech Debt" section of `MEMOIR.md`.

### 4. Progress Reporting
I calculate project progress based on the ratio of `[x]` count to total `[ ] + [/] + [x]` count.
