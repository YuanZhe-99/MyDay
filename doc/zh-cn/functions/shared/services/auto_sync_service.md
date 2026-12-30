# lib/shared/services/auto_sync_service.dart

只有已绑定且未暂停的资料库可以自动同步。设置完成前，保存的账号可用于连接检查和手动设置。若有未完成的上传或冲突，可在原目标手动处理。

**共享调度器的门面。** 生命周期观察者、30 秒保存防抖、15 分钟周期计时器、在途守卫和状态记账移到 `myapps_data` 包（`lib/src/sync/auto_sync_scheduler.dart`）。MyDay 的差异留在这里作为钩子。

## 本应用提供的钩子

| 钩子 | 值 |
|---|---|
| `storage` | `TodoStorageAdapter` 在首次尝试前恢复待同步代次和未解决冲突。 |
| `isAutoSyncActive` | 已确认隐私提醒，资料库已绑定，`autoSync` 已开启，且未处于还原暂停状态。 |
| `runSync` | `WebDAVService.sync(config)`——绝不带 `autoResolve`。 |
| `consumeLocalDataChanged` | `WebDAVService.consumeLocalDataChanged`。 |
| `onPeriodicTick` | **`null`——刻意。** |
| `onResume` | `ReminderService.instance.refreshMobileSchedules()`。 |

**null 周期钩子承载负载。** MyDay 的每日备份由 `ReminderService` 的 30 秒循环驱动，不由此调度器——不同于在周期滴答上运行 `BackupService.runAutoBackupIfNeeded` 的 MyAnime 和 MyDevice。不要"统一"它：在这里接备份会双重驱动它。

## 声明

| 声明 | 种类 | Tier | 用途 |
|---|---|---|---|
| `instance` | 静态字段 | A | 单例。 |
| `lastSuccessAt` / `lastFailureAt` / `lastError` / `hasPendingConflicts` | getter | A | 设置 UI 的内存同步状态。 |
| `status` | getter | A | 返回不含凭据或诊断文本的同步状态快照。 |
| `addOnLocalDataChanged` / `removeOnLocalDataChanged` | 方法 | A | 注册和移除 UI 重载回调。 |
| `addOnStatusChanged` / `removeOnStatusChanged` | 方法 | A | 注册和移除状态变更回调。 |
| `recordSyncResult(result)` | 方法 | A | 把手动触发同步记录进相同状态路径。 |
| `recordFinalizeResult(ok)` | 方法 | A | 记录冲突终定。 |
| `notifyLocalDataChangedIfNeeded()` | 方法 | A | **若**引擎标志已设则触发重载回调。 |
| `notifyLocalDataChangedNow()` | 方法 | A | 无条件触发重载回调（恢复、ZIP 导入）。 |
| `start()` / `stop()` | 方法 | A | 开始和结束观察生命周期并运行计时器。 |
| `notifySaved()` | 方法 | A | `localChanges` 按已提交的修订调度同步。`notifySaved()` 仅保留兼容签名，不触发调度。 |
| `requestSyncNow()` | 方法 | A | 取消任何挂起防抖并立即同步。 |

上表按用途分为 12 行，对应文件中的 19 个 `/// Purpose:` 块。`status` 将待同步、未确认、冲突、警告和时间合并为一次只读快照。

## 备注

- 调度器从 `.sync_base/sync_state.json` 恢复待同步修改、最近同步状态和重试时间，同时读取待处理冲突。WebDAV 页面仅展示状态摘要，不显示原始错误或凭据。
- 自动同步保持 `autoResolve` 禁用：真实双向冲突被记录为可见挂起状态而非静默应用最后写入者胜出。
- 重叠触发被在途守卫静默跳过。
- `localChanges` 按已提交的修订调度同步。`notifySaved()` 仅保留兼容签名，不触发调度。
- 恢复时刷新移动提醒调度，使逐日通知正文在挂起后从当前数据重新计算。

## 调度器文档在哪里

`packages/myapps_data/doc/en-us/functions/src/sync/auto_sync_scheduler.md`。


当前接入 MyApps-AI v0.6.2，显式注入平台后端，使用共享来源路由与统一设置骨架。WebDAV 入口在任何网络请求前要求设备本地提醒确认；具体见同步概念文档。
