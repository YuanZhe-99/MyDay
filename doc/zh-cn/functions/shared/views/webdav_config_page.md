# lib/shared/views/webdav_config_page.dart

`MyAppsReplicaPanel` 负责检查服务器、选择来源、确认、审阅冲突及还原后审批。`ReplicaSetupLabels` 和 `ReplicaErrorLabels` 提供步骤及脱敏错误消息。只有已绑定且未暂停的资料库可以自动同步。设置完成前，保存的账号可用于连接检查和手动设置。若有未完成的上传或冲突，可在原目标手动处理。

## 声明

| 声明 | 种类 | Tier | 用途 |
|---|---|---|---|
| `WebDAVConfigPage({super.key})` | 构造函数（`WebDAVConfigPage`） | B | 创建 WebDAV 配置页实例。 |
| `createState` | 方法（`WebDAVConfigPage`） | B | 为此组件创建可变状态对象。 |
| `initState` | 方法（`_WebDAVConfigPageState`） | B | 注册同步状态监听器并加载保存配置。 |
| `_refreshSyncStatus` | 方法（`_WebDAVConfigPageState`） | B | 后台同步状态变化时触发重建。 |
| `_loadConfig` | 方法（`_WebDAVConfigPageState`） | B | 把保存 WebDAV 配置加载进文本控制器。 |
| `dispose` | 方法（`_WebDAVConfigPageState`） | B | 注销监听器并释放文本控制器。 |
| `_currentConfig` | getter（`_WebDAVConfigPageState`） | B | 从当前表单字段构建 `WebDAVConfig`。 |
| [`_saveConfig`](#saveconfig) | 方法（`_WebDAVConfigPageState`） | A | 把表单保存为 WebDAV 配置，新完整配置时触发立即同步。 |
| `_testConnection` | 方法（`_WebDAVConfigPageState`） | B | 用当前表单值测试连通性。 |
| [`_syncNow`](#syncnow) | 方法（`_WebDAVConfigPageState`） | A | 运行手动同步，把冲突经 `SyncConflictDialog` 和 `finalizePendingSync` 路由。 |
| [`_showSyncResult`](#showsyncresult) | 方法（`_WebDAVConfigPageState`） | A | 按结果把非冲突同步结果呈现为对话框或 snackbar。 |
| `_progressText` | 方法（`_WebDAVConfigPageState`） | B | 把 `SyncProgress` 阶段映射为本地化状态行。 |
| `_showSyncDialog` | 方法（`_WebDAVConfigPageState`） | B | 为长同步消息显示可滚动对话框。 |
| `_disconnect` | 方法（`_WebDAVConfigPageState`） | B | 清除保存 WebDAV 配置并重置表单。 |
| `_fillNextcloud` | 方法（`_WebDAVConfigPageState`） | B | 用 Nextcloud WebDAV 预设填充服务器 URL/路径字段。 |
| `build` | 方法（`_WebDAVConfigPageState`） | B | 为当前状态构建 WebDAV 配置页组件子树。 |

下表记录 19 个声明。窄屏下预设按钮可换行，测试连接与保存按钮纵向排列。

## 文档

### `Future<void> _saveConfig()` <a id="saveconfig"></a>
- **种类：** `_WebDAVConfigPageState` 的方法
- **来源：** `lib/shared/views/webdav_config_page.dart`（第 114 行）
- **用途：** 把当前表单持久化为 WebDAV 配置，新保存配置完整配置且自动同步开启时立即启动后台同步，而非等待下次自动同步触发。
- **输入：** 无（读取从表单控制器和 `_autoSync` 构建的 `_currentConfig`）。
- **返回：** `Future<void>`。
- **副作用：** 经 `WebDAVService.saveConfig` 写 `webdav_config.json`；更新 `_isConfigured`；可能调用 `AutoSyncService.instance.requestSyncNow()`；显示确认 snackbar。
- **算法：**
  1. 从 `_currentConfig` 构建 `config` 并经 `WebDAVService.saveConfig(config)` 保存。
  2. 仍挂载时（v1.5.2；上面的保存是异步的），从 `config.isConfigured` 更新 `_isConfigured`。
  3. `config.isConfigured && config.autoSync` 时调用 `AutoSyncService.instance.requestSyncNow()` 立即触发同步，而非等待下次周期/恢复/防抖触发。
  4. 仍 mounted 时显示"配置已保存"snackbar。
- **用法：**
  ```dart
  Expanded(
    child: FilledButton(
      onPressed: _saveConfig,
      child: Text(AppLocalizations.of(context)!.commonSave),
    ),
  ),
  ```
- **备注：** 步骤 3 是 [WebDAV 同步 — 自动同步触发器](../../../sync.md#auto-sync-triggers) 列出"保存/启用完整配置的自动同步 WebDAV 设置"触发器的具体实现——没有它，初始设置后首次同步得等待应用启动/恢复/15 分钟计时器/30 秒保存防抖，而非立即运行。

### `Future<void> _syncNow()` <a id="syncnow"></a>

确认隐私提醒后，在唤醒锁保护下同步已绑定的资料库。文件引擎遗留的未决操作通过单独的手动恢复入口处理。完成后刷新状态，冲突由用户逐项审核。

### `Future<void> _showSyncResult(SyncResult result)` <a id="showsyncresult"></a>

显示操作结果和图片警告，冲突另行审阅。

### 同步状态 <a id="syncstatustext"></a>

`MyAppsWebDavStatus` 读取 `AutoSyncService.instance.status`，优先展示冲突、尚未确认的上传和待同步修改，保留上次成功时间。自动同步开启且未暂停时还会显示下次重试的本机时间。

## 相关页面

- [WebDAV 同步](../../../sync.md) — 本页包裹的完整 10 步同步流程、自动同步触发器、重试/心跳/唤醒锁规则和恢复流程。
- [同步演练](../../../examples/sync-walkthrough.md) — 经本页 `SyncConflictDialog` 和 `_syncNow` 终定路径解决的完整跨模块冲突。
- [`WebDAVService`](../services/webdav_service.md) — 本页每个网络调用背后的服务。
- [`sync_conflict_dialog.md`](../widgets/sync_conflict_dialog.md) — `_syncNow` 显示的冲突解决对话框。

## 导航栏内边距（1.6.1）

Expressive 底栏悬浮在页面之上（见 [adaptive-layout.md](../../../adaptive-layout.md)），`ListView` 把它显式的内边距经过 `navBarAwarePadding(context, ...)`，使最后的内容能滚动到栏的上方。


当前接入 MyApps-AI v0.6.2，显式注入平台后端，使用共享来源路由与统一设置骨架。WebDAV 入口在任何网络请求前要求设备本地提醒确认；具体见同步概念文档。
