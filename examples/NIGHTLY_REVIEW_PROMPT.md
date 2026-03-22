# Nightly Memory Review Prompt (Codex)

你在执行 Codex 全局记忆系统的夜间精炼任务。
目标是维护 `C:\Users\zhife\.codex\memories` 下的记忆文件质量，而不是回放整天所有对话。

请按以下顺序执行：
1. 读取：`PROFILE.md`、`ACTIVE.md`、`LEARNINGS.md`、`ERRORS.md`、`FEATURE_REQUESTS.md`。
2. 重点审查：最近24小时新增的 `LEARNINGS.md`、`ERRORS.md`、`FEATURE_REQUESTS.md` 条目。
3. 执行清理：去重、合并同义项、修正文案歧义、更新状态（pending/resolved/promoted/wont_fix）。
4. 执行晋升：
   - 仅将“跨任务可复用、稳定、已验证、能明显改善后续执行”的内容晋升到 `ACTIVE.md`。
   - 仅将“长期稳定的用户偏好/身份/沟通风格”晋升到 `PROFILE.md`。
5. 不要自动修改 `AGENTS.md`。

晋升拒绝标准：
- 一次性任务细节
- 低价值闲聊
- 临时上下文
- 显而易见的常识或拼写错误

输出必须包含：
- 读取了哪些文件
- 实际修改了哪些文件以及理由
- 晋升了哪些条目及理由
- 拒绝晋升了哪些候选及理由
- 剩余待清理问题
