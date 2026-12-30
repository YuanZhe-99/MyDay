# WebDAV 同步

## 启用 WebDAV v2

1. 先在数据最完整的设备上创建一份本地备份。旧设备暂停编辑和自动同步。使用本地文件系统，桌面端如需自定义存储位置，请在切换前设置。
2. 在**设置 → WebDAV 同步**中保存服务器、账号及原有目录。选择**设置新版同步 → 检查服务器**并确认隐私提醒。应用会在 `/MyDay/v2/` 中用临时文件检查并发创建和条件替换。自定义路径会直接附加 `v2/`，请勿手工再加一层。
3. 尚无新版资料库时，选择**使用本机数据，跳过旧版云端**，或者选择**预览旧版云端数据**。前者不读取旧模块、图片或锁。后者只读导入，旧版正在同步或文件在读取中变化时会中止。核对模块和差异，选择**确认切换至新版同步**。
4. 其他设备使用同一账号和目录重复检查。发现已有资料库时，只能加入。云端版本默认入选，可逐项选择需要带入的本机修改。原本机文件保留。若有另一设备先登记或预览期间云端发生变化，请重新检查。
5. 确认云端版本和待同步数量后，按需点击**立即同步**或开启**自动同步**。切换后自动同步默认关闭。旧版客户端不会收到新版修改。请在所有设备完成切换后再继续编辑。

预览失败时，可在来源页重试或改选本机数据。若预览后本机数据改变，请刷新预览并重新确认。若其他操作仍在运行，留在审阅页等待即可。旧版冲突或上传结果未确认时，回到原账号和目录执行「立即同步」。如果上传或切换本机存储时中断，保留目录并重新检查登记状态，已有资料库须通过加入流程核对。

使用 Nextcloud 时，请从“文件”设置复制 WebDAV 地址，保留原账号和目录。检查会处理临时文件锁，并补建配置路径中缺少的父目录。替换文件前，应用会为 Nextcloud 更新 ETag 留出一秒，空闲检查仍只发一次请求。若持续提示 HTTP 423，请等其他上传结束后重试**检查服务器**。出现 HTTP 401 或 403 时请核对应用密码和目录权限。请保留 `v2/` 目录，反馈时只需提供失败步骤、请求方法和状态码。

## 同步与恢复

`todoWorkspace` 将注册模块保存到 `.replica-v2/active/replica.sqlite`。一次提交同时更新业务记录、修订历史和待发状态。后台与手动同步都检查 `CURRENT.json`，只传输缺少的包和图片。服务器回执丢失时，重启后先核对批次。尚未解决的冲突在**审阅差异**中逐项选择，处理完成前不发布本机变更。记录包在压缩前后各限 64 MiB。请为本地历史与云端对象预留空间。

启用后保留原有目录和账号绑定。支持更新同一账号的密码。断开连接保留本机数据库，重新连接需使用原目标。不能用旧版文件搬移工具移动运行中的数据库。恢复备份后复核数据，在 WebDAV 页面选择**允许恢复后同步**，再按需同步。旧版强制上传和下载在 v2 下停用。校验失败时保留当前数据，不要删除 `ROOT.json`，也不要将活动数据库放入云盘共享目录。

## 旧版文件协议

P3 公共资料实现与适配见 [shared-ui.md](shared-ui.md)，格式和模块顺序保持不变。

WebDAV 同步是逐记录三方合并，不是整文件替换。合并步骤背后的引擎单独文档化于 [三方合并](algorithms/three-way-merge.md)；本页覆盖端到端流程、重试/心跳/唤醒锁行为、逐文件错误处理和自动同步触发。主要来源：`AGENTS.md` 的"WebDAV 同步"一节，对照 `lib/shared/services/webdav_service.dart` 和 `lib/shared/services/sync_merge.dart` 交叉核对。

## 十步同步流程

1. **在任何数据下载前获取远程 `.lock`**，使用稳定的本地客户端 id、一个上传令牌、UTC 时间戳和 60 秒 TTL。另一客户端的活动锁阻止上传；过期锁被当作失败上传处理，可以被替换。本地 `.sync_base/upload_lock.json` 文件让下一次启动检测到被中断的上传，并在再次上传前重新下载/重新合并。
2. **下载远程 JSON**，使用判别式结果：只有 HTTP 404 算作"远程缺失"；任何其他失败（认证/服务器/网络）记录逐文件错误并跳过那个文件，因此本地数据绝不会被上传覆盖一个不可读的远程文件。（这是"逐文件错误，不中止整个同步"的行为——与 MyDevice 使用的规则相同；MyAnime 这里略有不同。）
3. **加载本地 JSON** 和 `.sync_base/` 基线快照（用于三方差异比较的上次同步版本）。
4. **在可用处使用 `modifiedAt` 逐记录合并**。两侧序列化内容相同的记录合并时不会产生冲突，即使两侧都提升了 `modifiedAt`（如早前失败上传留下过期基线之后）。
5. **只有一侧变化时自动解决**——那种情况不产生冲突。
6. **同一条记录自上次同步以来两侧都变化时检测冲突**。
7. **保留来自基线/本地/远程的未知 JSON 字段**，使新版应用的字段经旧版或无人值守合并往返时存活。
8. **没有记录冲突时：** 保存合并后的本地数据，在 `.lock` 仍有效时强制上传完整合并 JSON，并更新基线快照。数据 JSON 的 PUT 不使用数据文件 `If-Match`/`If-None-Match`——`.lock` 是数据写入唯一的并发守卫。
9. **有记录冲突时：** 把它们返回给用户。用户解决后，`finalizePendingSync` 重新获取 `.lock` 并强制上传每个完整的已解决 JSON。
10. **上传完成后清除匹配的远程/本地上传锁**。

手动同步用 `autoResolve: false` 并显示 `SyncConflictDialog`。自动同步同样保持 `autoResolve` 禁用：它把失败和真正的双向冲突记录为设置/WebDAV 中可见的状态，而不是静默应用最后写入者胜出。用户必须打开 WebDAV 页面手动解决冲突——同步绝不为真正的冲突悄悄选胜者。

## 逐文件错误处理（不中止整个同步）

单个格式错误或不可达的远程数据文件不阻塞其他文件的同步：逐文件错误在整个运行中累积，只有那一个文件的同步在该周期被跳过。这与 MyDevice 的行为一致（MyAnime 中止方式不同）——见 `AGENTS.md` WebDAV 一节的来源说明。

## 跨模块混合解决映射安全规则

`finalizePendingSync` 原样接收混合的跨模块解决映射——它绝不对整个映射做批量类型转换。每个合并结果（`lib/shared/services/sync_merge.dart` 中的 `TodoMergeResult`、`FinanceMergeResult`、`IntimacyMergeResult`、`WeightMergeResult`）实现自己的 `buildResolved(Map<String, dynamic> resolutions)`，后者再对每种记录类型调用私有 `_resolveList<T>`。该辅助按 id 查找每个冲突的解决方案并单独类型检查，如 `WeightMergeResult.buildResolved` 中：

```dart
for (final c in recordConflicts) {
  final resolved = resolutions[c.id];
  // Default to the local record when unresolved or mistyped so
  // conflicting records are never silently dropped.
  result.add(resolved is WeightRecord ? resolved : c.localRecord);
}
```

因为每个模块都对*同一个*共享 `resolutions` 映射做自己的 `is T` 检查，而不是把整个映射转换为 `Map<String, T>`，一次解决（比如说）财务冲突和亲密冲突的冲突解决 UI 可以填充一个映射并把它交给两个模块的 `buildResolved`——每个模块只触碰值匹配自己类型的条目。此规则存在之前，批量转换混合映射会在跨模块冲突时崩溃。未解决或类型错误的条目默认本地记录，因此冲突记录绝不丢失。同一次同步跨越财务和亲密冲突的实例演练见 [同步演练](examples/sync-walkthrough.md)。

## 同步数据参考

从 `AGENTS.md` 复制：

| 文件 | 合并函数 | 合并策略 |
| --- | --- | --- |
| `todo_data.json` | `mergeTodoData()` | 每日/一次性记录按 id + `modifiedAt`；每日日志并集；每日评分按天 LWW；设置 LWW |
| `finance_data.json` | `mergeFinanceData()` | 账户/分类/交易/订阅按 id + `modifiedAt`；设置 LWW |
| `exchange_rates.json` | `mergeExchangeRateJson()` | 快照并集；更新的有效当前快照胜出（解析不到快照的当前 id 被忽略）；更新的 `lastFetchedAt` 胜出 |
| `intimacy_data.json` | `mergeIntimacyData()` | 伴侣/玩具/姿势/记录/周期记录按 id + `modifiedAt`（伴侣 `body` 搭其伴侣记录同行）；计时器历史按开始并集；计时器会话按 `timerSessionModifiedAt` LWW；`userBody` 按 `userBodyModifiedAt` LWW；设置 LWW（排序设置和 `chartSettings`） |
| `weight_data.json` | `mergeWeightData()` | 记录按 id + `modifiedAt`；身高跟随设置 LWW（保存体重数据会 bump `settingsModifiedAt`，因此清空身高会同步）；提醒/设置 LWW |
| `images/*` | `_syncImages()` | 添加式双向，但只针对引用的图像；与扩展名无关，因此 `.svg` 标志和其他图像一样同步 |

`TodoStorage.setStoragePath()` 移动旧数据文件夹中的一切，包括 `webdav_config.json`、`.sync_base/`、`images/` 和 `backups/`；只有 `storage_config.json` 留在默认应用目录。见 [data-formats.md](data-formats.md#persisted-data-inventory)。

`ai_insights.json`（端侧 AI 洞察缓存，v1.5.0）刻意不是已登记的模块，因此它从不被上传、下载或合并。见 [on-device-ai.md](on-device-ai.md)。

完整字段级合并语义（包括泛型 `mergeRecords` 三方引擎和 `CycleRecord`/`DailyCompletionLog` 的删除-vs-并集规则）在 [三方合并](algorithms/three-way-merge.md) 中。

## 重试、心跳和唤醒锁

- **`_syncing`** 是防止并发同步运行的静态守卫。
- **写入前重新读取本地文件**，检测网络 I/O 期间发生的保存。
- **逐文件错误被累积**，使一个格式错误的数据文件不阻塞所有文件。
- **数据 JSON 上传是 `.lock` 下的完整文件强制 PUT**；只有 `.lock` 写入/删除用 ETag 前置条件，弱 ETag 绝不用作那些锁前置条件。
- **`WebDAVService.consumeLocalDataChanged()`** 告诉 `AutoSyncService` 在同步写入本地文件后通知 UI 页面重载。
- **图像同步是引用门控的**：只同步 `finance_data.json` 或 `intimacy_data.json` 中引用的图像；孤儿图像被忽略。单个图像传输失败是非致命警告，经 `SyncResult.warnings` 浮出。
- 远程图像目录列表在任何失败时返回 `null`；`_syncImages` 随后跳过图像阶段并给出可见警告，而不是把未知的远程状态当作空（这以前曾在瞬态 PROPFIND 失败后导致每个被引用图像都被重新上传）。下载的图像设置本地数据变更标志，使 UI 页面即使数据 JSON 本身没变也会重载。
- **重试：** 瞬态网络失败（socket/超时/客户端错误和 HTTP 5xx）在数据 GET/PUT、字节 GET/PUT 和 PROPFIND 列表上最多重试 2 次额外尝试，带 1s/2s 退避。`.lock` 写入绝不重试，使重试的 create-only PUT 不可能误报锁争用；4xx 响应绝不重试。
- **心跳：** 数据或图像 PUT 在途时，持有的 `.lock` 每 20 秒心跳刷新（`_withLockHeartbeat`），使比 60 秒锁 TTL 更慢的传输不可能让另一客户端把锁当作过期并并发上传。心跳失败被吞掉，绝不中止在途传输。
- **进度：** `WebDAVService.progress` 是发布 connecting/downloading/merging/uploading 阶段（带逐文件和逐图像计数）的 `ValueNotifier<SyncProgress>`（`sync_progress.dart`）。服务只发出原始阶段和文件名；WebDAV 页面把阶段映射为本地化文本并渲染 `LinearProgressIndicator`。
- **强制操作：** `WebDAVService.forceUpload()` 在远程 `.lock` 之下、不做任何合并或冲突检查地覆盖远程数据文件并上传被引用图像，然后保存基线快照。`WebDAVService.forceDownload()` 替换本地数据文件（先 JSON 校验、原子写入）并下载被引用图像，不合并，保存基线快照，并设置本地数据变更标志；它只下载、不取远程锁。两者共享 `_syncing` 守卫，并需要在 WebDAV 页面确认破坏性操作对话框。手动同步或强制操作后，WebDAV 页面调用 `AutoSyncService.notifyLocalDataChangedIfNeeded()`，使打开的页面无需等待下一个后台同步就重载。
- **唤醒锁：** WebDAV 页面上的前台同步操作（手动同步、冲突最终化上传、强制上传、强制下载）通过 `shared/services/sync_wake_lock.dart`（`wakelock_plus`）持有屏幕唤醒锁。锁是引用计数的、只在没有其他功能已持有时启用（因此它绝不停掉亲密计时器页面持有的锁）、只在强制操作确认后获取、在完成/失败/取消/异常时的 `finally` 中释放，并且后台自动同步绝不用它。

## 自动同步触发

`AutoSyncService` 是与 MyAnime 和 MyDevice 对齐触发的单例 `WidgetsBindingObserver`：

- **应用启动：** 立即同步。
- **应用恢复：** 立即同步（也刷新移动提醒日程）。
- **数据保存：** `notifySaved()` 后 30 秒防抖。
- **周期计时器：** 进程存活期间每 15 分钟。
- **保存/启用完全配置的自动同步 WebDAV 设置：** 经 `requestSyncNow()` 立即同步。

调度器从 `.sync_base/sync_state.json` 恢复待同步修改、最近同步状态和重试时间，同时读取待处理冲突。WebDAV 页面仅展示状态摘要，不显示原始错误或凭据。并发触发会合并，同步期间保存的修改会安排后续同步。冲突仍需用户确认。移动系统挂起时，定时操作可能延后至应用恢复。

## 桌面小组件点击

桌面小组件上的复选框或计时器点击先在设备上排队，在应用下次运行时由 `HomeWidgetService.drainActions()` 应用。只有那时它才写入 `todo_data.json` 或 `intimacy_data.json`，然后像其他本地编辑一样同步。队列和小组件快照从不同步。见 [features/home-screen-widgets.md](features/home-screen-widgets.md#interactive-controls)。

## 个人资料文件

自 1.6.0 起，注册表包含第六个模块 `profile.json`——用户的名称和头像（schema 见 [`data-formats.md`](data-formats.md#profilejson)，功能见 [`features/profile.md`](features/profile.md)）。
它在另外五个模块之后走同一套引擎步骤，处在同一个 `.lock` 之下，并有自己的 `.sync_base/profile.json`。

- **合并从不产生冲突，也不需要基线。**每个字段按各自的时间戳独立地后写者胜：名称看 `displayNameUpdatedAt`，头像看 `avatarUpdatedAt`。远程时间戳严格更晚才胜出，相同时保留本地，从未设置该字段的一侧总是输给设置过的一侧。因此一台设备改了名称、另一台设备改了头像，两者都会保留。未知键取并集，本地优先，并保留较高的 `version`。
- **移除是显式的。**清除头像会写入带新时间戳的 `"avatar": null`（清除名称则写入 `"displayName": null`），因此移除与其他编辑一样赢得合并，而不会被误认为从未设置的字段。
- **头像文件名唯一。**头像是 `images/` 中的普通文件，经由添加式图像阶段传输（该模块的 `referencedImages` 返回它的基名）。图像同步从不覆盖另一侧已存在的文件，也从不删除，因此每个新头像都使用全新的 `images/avatar_<uuid>.jpg` 名称；复用同一个名称会让其他设备一直显示旧图。被替换的头像只在做出更改的那台设备上删除：**旧头像会留在 WebDAV 服务器和其他设备上**（已知限制）。
- **旧版本忽略它。**引擎只请求它已注册的文件名，也从不列出远程根目录，因此 1.6.0 之前的构建从不获取 `profile.json`；头像文件无害地躺在 `images/` 中。
- **开销。**每次同步多一次 `GET profile.json`（从未设置个人资料的数据会得到 404）；`test/golden/goldens/myday/` 下已录制的 WebDAV 记录已重新录制，只多了这一个请求（其后的请求顺延编号）。
- 每次保存个人资料都会调用 `AutoSyncService.notifySaved`，因此防抖同步会在编辑后不久运行；同步或恢复重写本地数据后，个人资料 provider 会重新加载。


## 相关页面

- [三方合并](algorithms/three-way-merge.md) — 泛型合并引擎和逐文件策略的完整细节。
- [同步演练](examples/sync-walkthrough.md) — 混合解决映射规则跨两个冲突模块的实例演练。
- [备份与恢复](backup-restore.md) — 恢复备份如何与自动同步交互（首次文件写入前禁用、之后提议强制上传）。

## AI 来源与 WebDAV 隐私

MyApps-AI v0.6.2 显式拆分运行时、平台、模型、本地 UI、来源和 llama.cpp 包。设置使用统一分区骨架。全局来源选择保存在设备本地（`aiSourceSelection`），默认系统 AI，不会自动回退到在线来源（MyDay 没有在线来源）。共享的 `AiSourceRouter` 还会保存设备本地键 `aiComputePreference`、`aiGpuFailures`、`aiCustomModels` 与 `aiModelAliases`，它们从不同步，也不进入备份。Qwen3.5 0.8B/2B Q4_K_M 与 Gemma 4 E2B Q4_0 在 CPU 上运行，仅在已验证且用户开启时使用 GPU；警告后可从 Hugging Face 仓库添加自定义 GGUF 模型。下载仅由明确操作触发，使用固定地址与 SHA-256，保存在 `ai_models/`，不进入数据模块、同步、备份或 ZIP。模型租约避免使用中移除文件。切换来源取消旧任务并释放模型资源。技术详情是来自路由的完整、可复制的报告。MyNihongo 的系统校对保持独立。

WebDAV 第 1 版提醒必须在每个设备上确认后，才能测试连接、手动/强制同步或后台同步。记录保存在设备本地 storage_config.json。已有配置保持不变，同步暂停时 WebDAV 页面显示查看提醒横幅。拒绝不保存配置、不发出请求。JSON/图片没有应用层加密；HTTPS 加密传输，HTTP 不加密。线格式、锁和冲突策略保持不变。
