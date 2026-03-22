# Self-Improving Runbook

## 1) 日间学习（在线）
- 正常完成用户任务。
- 在关键任务收尾时，主动询问用户：是否有 1-2 条内容需要加入长期记忆。
- 出现高价值信号时记录：失败、用户纠正、异常行为、可复用 workaround。
- 使用脚本快速写入：
  - `powershell -File C:\Users\zhife\.codex\memories\scripts\add_memory.ps1 -Type learning -Title "..." -Summary "..."`
  - `powershell -File C:\Users\zhife\.codex\memories\scripts\add_memory.ps1 -Type error -Title "..." -Summary "..."`
  - `powershell -File C:\Users\zhife\.codex\memories\scripts\add_memory.ps1 -Type feature -Title "..." -Summary "..."`

## 2) 晋升规则（在线或夜间）
- 只有稳定、跨任务、可验证的内容才能进 `ACTIVE.md`。
- 用户长期偏好、角色、沟通风格才能进 `PROFILE.md`。
- 快速晋升到 ACTIVE：
  - `powershell -File C:\Users\zhife\.codex\memories\scripts\promote_to_active.ps1 -Rule "..." -Source "..."`

## 3) 夜间精炼（离线批处理）
- 使用 `NIGHTLY_REVIEW_PROMPT.md` 作为自动化任务提示词。
- 核心动作：去重、合并、更新状态、谨慎晋升。
- 禁止自动修改 `AGENTS.md`。

## 4) 周度进化
- 审阅 `FEATURE_REQUESTS.md` 新增条目。
- 选择 1-2 个高价值需求，落地为脚本或 skill。
