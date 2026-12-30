# lib/shared/views/backup_page.dart

`MyAppsBackupTimeline` 按日期列出所有备份。`_createBackup` 提示创建成功、数据未变或备份失败。`MyAppsBackupSettings` 只提供自动备份和保留期限。手动删除和到期清理都会将后继仍需的数据合并到下一保留点，验证替代清单后才移除原文件。

## 声明

| 声明 | 种类 | Tier | 用途 |
|---|---|---|---|
| `BackupPage({super.key})` | 构造函数（`BackupPage`） | B | 创建备份页实例。 |
| `createState` | 方法（`BackupPage`） | B | 为此组件创建可变状态对象。 |
| `initState` | 方法（`_BackupPageState`） | B | 启动初始设置/备份列表加载。 |
| `_load` | 方法（`_BackupPageState`） | B | 把自动备份设置和备份列表加载进状态。 |
| `_createBackup` | 方法（`_BackupPageState`） | B | 创建手动备份并重新加载列表。 |
| `_toggleAutoBackup` | 方法（`_BackupPageState`） | B | 切换并持久化自动备份设置。 |
| `_setRetention` | 方法（`_BackupPageState`） | B | 设置并持久化保留窗口（天）。 |
| `_deleteBackup` | 方法（`_BackupPageState`） | B | 确认并删除一个备份。 |
| [`_restoreBackup`](#restorebackup) | 方法（`_BackupPageState`） | A | 确认、禁用自动同步并恢复备份的所选模块/图像。 |
| `build` | 方法（`_BackupPageState`） | B | 为当前状态构建备份页组件子树。 |
| `_RestoreModuleDialog({required this.availableModules})` | 构造函数（`_RestoreModuleDialog`） | B | 创建恢复模块选择对话框实例。 |
| `createState` | 方法（`_RestoreModuleDialog`） | B | 为此对话框创建可变状态对象。 |
| `initState` | 方法（`_RestoreModuleDialogState`） | B | 预选每个可用模块。 |
| `build` | 方法（`_RestoreModuleDialogState`） | B | 构建模块选择复选框列表。 |
| `_localizedModuleName` | 方法（`_RestoreModuleDialogState`） | B | 把模块 id 映射到其本地化显示名。包含 `profile`（1.6.0）。 |

下表记录 16 个声明。恢复模块列表可滚动。至少选中一项后才能继续，第二步再次显示所选时间和暂停自动同步的提示。

## 文档

### `Future<void> _restoreBackup(BackupInfo info)` <a id="restorebackup"></a>

选择模块并确认还原时间。首次写入前关闭自动同步，仅在失败且未写入时恢复原设置。成功后重新加载页面，提示缺失图片并刷新历史。还原后的资料库需在 WebDAV 页面确认后才能同步。

## 相关页面

[备份与还原](../../../backup-restore.md)和 [WebDAV 同步](../../../sync.md)。
