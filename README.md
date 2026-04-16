# memoir-dev-skills專案說明書 `README.md`

```markdown
# Memoir-Driven Development (MDD) Framework

這是一個基於 AI Agent 協作協議的開發框架，旨在解決大型語言模型（LLM）在複雜專案中的「狀態遺忘」與「執行偏差」問題。

## 🚀 核心理念：從命令走向協議
本專案不只是程式碼的堆疊，而是一套**「AI 原生開發流程」**。
透過 `MEMOIR.md` 作為單一真理來源（SSOT），結合環境感知與物理驗證，確保 AI 代理人在跨語言（Python/JS/C++）開發中保持高度的架構一致性。

## 🏗️ 框架結構
- **`.opencode/skills/`**: 存放 AI 代理人的「數位憲法」。
  - `memoir-driven-dev-v2`: 開發者技能。負責環境偵測、代碼實作與語法檢查。
  - `memoir-to-test-v2`: 監察員技能。負責合約驗證、自動化測試與狀態晉升。
- **`MEMOIR.md`**: 核心協議文件，記錄所有模組介面、資料結構與任務狀態。
- **`run_all_tests.sh`**: 自動化進度報告與合約驗證入口。

## 🔄 生命週期協議 (State Machine)
本框架強制執行以下狀態轉換，嚴禁「跳級」與「虛報」：
1. `[ ] (TODO)`: 任務已定義，等待開發。
2. `[/] (IN-PROGRESS)`: 開發者已實作並通過**物理語法檢查**，等待驗證。
3. `[x] (VERIFIED)`: 僅能由監察員在**物理測試通過**後標註。

## 🛠️ 快速開始
1. 在專案根目錄執行 `ls -R` 初始化環境感知。
2. 讓 AI 載入 `.opencode/skills` 下的相關技能。
3. 遵循 `MEMOIR.md` 的定義開始迭代。

---
*「為了約束而建立協議，為了信任而建立驗證。」*
```

---

### 2. Git Commit 說明註解 (Commit Message)

針對這次的「框架定基」，我建議使用結構化的 **Conventional Commits** 格式，這能讓你的 Git Log 看起來像專業的大型開源專案。

#### 建議的 Commit Message 內容：

```text
feat: initialize Memoir-Driven Development (MDD) framework

- Implement multi-language AI skills (Python, JS, C++) in `.opencode/skills/`
- Establish the "[ ] -> [/] -> [x]" state transition protocol
- Define `MEMOIR.md` as the Single Source of Truth (SSOT)
- Add language-agnostic environment probing (Makefile, package.json, requirements.txt)
- Integrate automated contract verification loop (Dev vs QA separation)

Ref: Inspired by small model constraints and Spec-Driven Development (SDD) principles.
```

---
