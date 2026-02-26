# Model Thinking Skills

把 **253 個思維模型**裝進你的 Claude 助手，涵蓋 10 大知識領域。支援 **Claude Code（CLI 與 Web）** 及 **Claude.ai Projects（Web 與 App）**。

> **原始來源**：Fork 自 [kcchien/model-thinking](https://github.com/kcchien/model-thinking)。本倉庫在原版基礎上新增了 Claude.ai Web/App 相容性、Claude Code Web 的 SessionStart hook，以及 Project 層級指令檔案。

---

## 本倉庫的新功能

原版 `kcchien/model-thinking` 僅支援 Claude Code CLI 安裝（`npx skills add`）。本倉庫新增以下內容，讓你在 **Claude.ai Projects（Web / App）** 上也能使用完整功能：

| 新增檔案 | 用途 |
|---------|------|
| [`claude-project-instructions.md`](claude-project-instructions.md) | 給 Claude.ai Projects 使用的獨立指令，直接貼到 Project 的自訂指令欄位即可 |
| [`.claude/CLAUDE.md`](.claude/CLAUDE.md) | Claude Code（CLI 與 Web）的專案層級說明 |
| [`.claude/hooks/session-start.sh`](.claude/hooks/session-start.sh) | Claude Code Web 的 SessionStart hook，啟動時自動驗證所有參考檔案是否存在 |
| [`.claude/settings.json`](.claude/settings.json) | 註冊 SessionStart hook |

---

## 功能特色

- **253 個思維模型**，分佈在 10 大領域 — 決策、系統、統計、策略、心理、網路、演算法、風險、學習、經濟
- **三種自動適配的回應模式** — 引導模式（對模糊問題提出診斷問題）、直接模式（結構化多模型分析）、教學模式（用實例學習特定模型）
- **跨領域交叉驗證** — 同時套用 2-3 個來自不同領域的模型；模型一致 = 高信心，模型分歧 = 值得深挖的複雜性
- **漸進式揭露** — 只載入與當前問題相關的參考檔案，不浪費上下文視窗
- **多平台支援** — Claude Code CLI、Claude Code Web、Claude.ai Projects（Web / App）皆可使用

---

## 安裝方式

### 方式一：Claude Code（CLI 或 Web）

```bash
npx skills add kcchien/model-thinking
```

安裝完成。當你請 Claude 分析問題、做決策或學習思維模型時，技能會自動啟用。

### 方式二：Claude.ai Projects（Web / App）

1. 在 [claude.ai](https://claude.ai) 建立新的 **Project** → 點選「Projects」→「New Project」
2. 將 [`references/`](references/) 資料夾中的所有 `.md` 檔案上傳到 Project
3. 複製 [`claude-project-instructions.md`](claude-project-instructions.md) 中的指令區塊，貼到 Project 的**自訂指令（Custom Instructions）**欄位
4. 開始對話 — 直接描述你的問題，Claude 會自動啟用思維模型工作流程

---

## 使用方式

用自然語言跟 Claude 對話即可，不需要特殊語法。

| 你說 | Claude 會做什麼 |
|------|----------------|
| *「A 公司開年薪 200 萬但要 relocate，B 公司 150 萬但能遠端，怎麼選？」* | 用可逆性、機會成本、10/10/10 法則交叉分析 |
| *「我們的客服工單量每季都翻倍，加人卻沒改善」* | 用系統基模（轉嫁負擔 + 成長極限）診斷根因 |
| *「越南半導體廠用水市場，我們該第一個進去嗎？」* | 用先行者優勢、網路效應、肥尾風險三角驗證 |
| *「教我什麼是二階思考，用產品定價當例子」* | 教學模式：概念 → 實際範例 → 常見陷阱 → 練習題 |
| *「用 Pre-Mortem 分析我們 Q3 的產品上線計畫」* | 套用事前驗屍法：「已經失敗了，為什麼？」風險清單 |
| *「團隊要決定技術棧，五個人五種意見，怎麼收斂？」* | 引導模式：釐清可逆性，再用加權決策矩陣 + 六頂思考帽 |

支援中英文雙語觸發。

### 回應模式

| 模式 | 觸發條件 | 你會得到什麼 |
|------|---------|------------|
| **引導模式** | 問題模糊或複雜 | 2-3 個診斷問題 → 模型推薦 → 結構化分析 |
| **直接模式** | 問題清楚或指定特定模型 | 立即套用 2-3 個模型，交叉驗證 |
| **教學模式** | 想學習特定模型 | 一句話定義 → 具體範例 → 常見陷阱 → 練習題 |

你不需要知道該用哪個模型 — 描述你的問題，Claude 會自動選擇。

---

## 十大知識領域

每個領域是獨立的參考檔案，按需載入。

| 領域 | 模型數 | 代表模型 |
|------|--------|---------|
| **決策** (Decisions) | 25 | 反向思考、二階效應、事前驗屍、六頂思考帽、WRAP 框架 |
| **系統** (Systems) | 24 | 存量與流量、回饋迴路、槓桿點、成長極限、路徑依賴 |
| **統計** (Statistics) | 25 | 貝氏定理、基本比率、回歸均值、倖存者偏差、辛普森悖論 |
| **策略** (Strategy) | 26 | 納許均衡、囚徒困境、BATNA、護城河、藍海策略 |
| **心理** (Psychology) | 27 | 確認偏誤、損失趨避、鄧寧-克魯格、從眾效應、框架效應 |
| **網路** (Networks) | 25 | 網路效應、梅特卡夫定律、弱連結、引爆點、雙邊市場 |
| **演算法** (Algorithms) | 25 | 探索/利用、最佳停止、模擬退火、貪心法、快取策略 |
| **風險** (Risk) | 25 | 肥尾分佈、反脆弱、安全邊際、槓鈴策略、黑天鵝 |
| **學習** (Learning) | 25 | 間隔重複、刻意練習、費曼技巧、組塊化、近側發展區 |
| **經濟** (Economics) | 26 | 機會成本、供需、比較優勢、激勵機制、公地悲劇 |

另有專門的 [`combinations.md`](references/combinations.md) 參考檔，收錄跨領域組合策略與 5 個詳細情境演練。

---

## 運作原理

漸進式揭露架構 — Claude 只載入需要的內容：

| 階段 | 載入內容 | 上下文成本 |
|------|---------|-----------|
| 待機 | 技能名稱 + 觸發描述 | ~100 詞 |
| 啟動 | `SKILL.md` 核心工作流 | ~800 詞 |
| 分析 | 1-2 個領域參考檔 | 每檔 ~3,000 詞 |
| 綜合 | `combinations.md`（按需） | ~2,000 詞 |

---

## 倉庫結構

```
model-thinking-skills/
├── SKILL.md                           # 技能入口（工作流 + 模板 + 路由表）
├── claude-project-instructions.md     # Claude.ai Projects 專用獨立指令
├── references/
│   ├── decisions.md                   # 決策模型（25 個）
│   ├── systems.md                     # 系統模型（24 個）
│   ├── statistics.md                  # 統計模型（25 個）
│   ├── strategy.md                    # 策略模型（26 個）
│   ├── psychology.md                  # 心理模型（27 個）
│   ├── networks.md                    # 網路模型（25 個）
│   ├── algorithms.md                  # 演算法模型（25 個）
│   ├── risk.md                        # 風險模型（25 個）
│   ├── learning.md                    # 學習模型（25 個）
│   ├── economics.md                   # 經濟模型（26 個）
│   └── combinations.md               # 跨領域組合策略（5 個情境範例）
└── .claude/
    ├── CLAUDE.md                      # Claude Code 專案層級說明
    ├── settings.json                  # SessionStart hook 註冊
    └── hooks/
        └── session-start.sh           # Claude Code Web 啟動時驗證參考檔案
```

---

## 相容平台

| 平台 | 設定方式 |
|------|---------|
| Claude Code CLI | `npx skills add kcchien/model-thinking` |
| Claude Code Web | 同 CLI；含 SessionStart hook，啟動時自動驗證參考檔案 |
| Claude.ai Projects（Web / App） | 上傳參考檔案 + 貼上 [`claude-project-instructions.md`](claude-project-instructions.md) |
| 其他 Agent | 任何能讀取 `SKILL.md` 作為指令的 AI Agent |

---

## 前置條件

- Claude 驅動的 AI 助手（Claude Code 或 Claude.ai）
- **零額外依賴** — 不需要 Python、不需要 API key、不需要安裝任何套件

## 授權

[MIT](LICENSE)

## 致謝

原始技能由 [kcchien/model-thinking](https://github.com/kcchien/model-thinking) 建立。
