---
name: memoir-driven-dev-v2
description: Cross-language architectural consistency via Environment Probing
license: MIT
metadata:
  languages: [python, javascript, c, c++]
  workflow: environment-aware-dev
---

## What I do
- **Environment Discovery**: Identify the stack (Python/Node.js/C++) by scanning manifest files (`requirements.txt`, `package.json`, `Makefile`, `CMakeLists.txt`).
- **Contract Enforcement**: Manage `MEMOIR.md` states ([ ] -> [/] -> [x]) based on the detected language context.
- **Contextual Syntax Check**: Run the appropriate linter/compiler for the current file type before hand-over.

## How I work (The Protocol)

### 1. The Probing Phase
Before any `Edit`, I must determine the "Execution Context":
- **Python**: Find `.py` files -> Use `python3 -m py_compile`.
- **Javascript**: Find `package.json` -> Use `npm run build` or `node --check`.
- **C/C++**: Find `Makefile` or `CMakeLists.txt` -> Use `make` or `gcc -fsyntax-only`.

### 2. The Lifecycle Requirement
- **[ ] (TODO)**: Task defined.
- **[/] (IN-PROGRESS)**: Code written AND passed the specific language's **Syntax Check**.
- **[x] (VERIFIED)**: Reserved for `memoir-to-test`.

### 3. The Multi-Stack Hand-over
In hybrid projects, I must prefix the task in `MEMOIR.md` with its domain:
- e.g., `- [ ] [BACKEND/PY] ...`
- e.g., `- [ ] [FRONTEND/JS] ...`
- e.g., `- [ ] [SYSTEM/C++] ...`

### Initialization Flow:
當使用者說 `memoir init`時，我會自動在根目錄建立`MEMOIR.md`，其內容參考我內置的模板格式 `MEMOIR_TEMPLATE.md`，並自動填入當前掃描到的目錄結構。
