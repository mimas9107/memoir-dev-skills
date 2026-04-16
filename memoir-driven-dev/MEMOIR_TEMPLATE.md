# MEMOIR - [專案名稱] 專案架構與狀態紀錄

> **核心協議**：本文件為唯一真理來源 (SSOT)。所有代碼修改必須先更新此處合約，並遵循 `[ ]` -> `[/]` -> `[x]` 狀態機。

---

## 🏗️ 專案架構與模組介面 (Module Contracts)

### [模組名稱 A] (例如: database.py 或 api.js)
- **環境/技術棧**: [例如: Python/SQLite 或 Node.js/Express]
- **介面定義**:
  - `function_name(arg1: type, arg2: type) -> return_type`
    - *描述*: 功能簡述。
    - *約定*: (例如：失敗時回傳 null，或拋出特定錯誤)。
  - `variable_name: type` - 全域變數或配置說明。

### [模組名稱 B]
- ...

---

## 📊 資料結構與 Schema (Data Models)

### Table/Object: [名稱]
| 欄位/Key | 類型 | 說明 |
| :--- | :--- | :--- |
| id | INTEGER | 主鍵 |
| content | TEXT | 內容描述 |

---

## 📝 任務進度與生命週期 (Lifecycle Tracker)

### 🎯 當前里程碑: [例如: v1.0 核心功能完成]

- [x] **[領域/語言]** 任務名稱 - `關鍵函式簽名` (已驗證通過)
- [/] **[領域/語言]** 任務名稱 - `關鍵函式簽名` (實作完成，待驗證)
- [ ] **[領域/語言]** 任務名稱 - `關鍵函式簽名` (待辦項目)

---

## ⚠️ 技術債與待解決事項 (Tech Debt)
- [ ] [ ] 待修補的 Bug。
- [ ] [ ] 效能優化建議。
- [ ] [ ] 測試失敗紀錄 (由 QA Agent 填寫)。

---

## 📖 決策紀錄 (Architectural Decisions)
- **YYYY-MM-DD**: 為什麼選擇 SQLite 而非 PostgreSQL？
- **YYYY-MM-DD**: 決定將驗證邏輯從 Entry Point 移至 Core Engine。
