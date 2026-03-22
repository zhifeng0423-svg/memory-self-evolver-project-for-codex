# LEARNINGS

## [LRN-20260322-001] bootstrapping
**Logged**: 2026-03-22T00:00:00+08:00
**Priority**: high
**Status**: pending

### Summary
在 Codex 中可通过 `AGENTS.md + memories` 实现稳定可控的长期记忆与自我进化闭环。

### Details
将记忆拆分为 PROFILE/ACTIVE/LEARNINGS/ERRORS/FEATURE_REQUESTS，并通过晋升规则维持质量。

### Suggested Action
持续记录高价值条目，夜间批处理去重、合并与晋升。

### Metadata
- Source: conversation
- Tags: self-improving, codex, memory-loop

## [LRN-20260322-002] memory_tooling_enabled
**Logged**: 2026-03-22T20:46:44+08:00
**Priority**: high
**Status**: pending

### Summary
已启用记忆写入与晋升脚本，支持更稳定的长期学习闭环。

### Details
新增 add_memory.ps1 与 promote_to_active.ps1，可在任务中快速沉淀经验并晋升规则。

### Suggested Action
观察一周后评估日志质量与晋升命中率。

### Metadata
- Source: manual
- Tags: tooling,bootstrap

## [LRN-20260322-003] proactive_memory_confirmation_enabled
**Logged**: 2026-03-22T21:12:02+08:00
**Priority**: high
**Status**: pending

### Summary
已启用任务收尾主动记忆确认：由系统主动问用户是否加入长期记忆。

### Details
通过更新 AGENTS.md 与 ACTIVE.md 增加确认提问规则，减少用户忘记声明学习点导致的遗漏。

### Suggested Action
连续一周观察确认提问频率与有效率，再决定是否加入更细粒度过滤。

### Metadata
- Source: manual
- Tags: memory-loop,ux,confirmation

## [LRN-20260322-004] user_confirmed_proactive_memory_loop
**Logged**: 2026-03-22T21:15:05+08:00
**Priority**: high
**Status**: pending

### Summary
用户明确确认：希望系统主动发起“是否加入长期记忆”的确认并执行写入。

### Details
在对话中用户回复“加入”，确认将该机制纳入长期学习闭环。

### Suggested Action
保持每轮关键任务收尾主动确认，持续观察一周效果。

### Metadata
- Source: manual
- Tags: user-confirmation,profile,memory-loop
