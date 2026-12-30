# lib/app/data_modules.dart

**本应用与共享 `myapps_data` 包之间的接缝**，也是 MyDay 五个数据文件的唯一真实来源。它取代了本应用以前携带的五个独立硬编码文件清单中的四个（`webdav_service`、`data_file_safety`、`import_export_service`、`backup_service`；第五个是 `TodoStorage` 的存储迁移清单，它在存储中枢里，保留）。

这也是 MyDay 三个特例所在之处，以声明式钩子而不是同步循环中的分支形式。

## 声明

| 声明 | 种类 | Tier | 用途 |
|---|---|---|---|
| [`TodoStorageAdapter`](#todostorageadapter) | 类 | A | 基于 `TodoStorage` 实现包的 `StorageAdapter`。 |
| [`todoDefaultRemotePath`](#constants) | 常量 | A | `'/MyDay'`。 |
| [`todoArchiveNamePrefix`](#constants) | 常量 | A | `'myday_backup_'`。 |
| [`todoDataFileName`](#constants) … `weightDataFileName` | 常量 | A | 五个数据文件名。 |
| [`migrateFinanceForcedBalances(data)`](#financemigration) | 函数 | A | 把旧强制余额转换为真实交易。 |
| [`buildTodoModule()`](#structured) | 函数 | A | 待办 `DataModule`。 |
| [`buildFinanceModule()`](#financemigration) | 函数 | A | 财务 `DataModule`，带迁移钩子。 |
| [`buildExchangeRatesModule()`](#exchangerates) | 函数 | A | 汇率 `DataModule`。 |
| [`buildIntimacyModule()`](#structured) | 函数 | A | 亲密 `DataModule`。 |
| [`buildWeightModule()`](#structured) | 函数 | A | 体重 `DataModule`。 |
| [`profileFileName`](#profile) / `profileModuleId` | 常量 | A | `'profile.json'` 与 `'profile'`（1.6.0）。 |
| [`validateProfileJson`](#profile)、[`profileReferencedImages`](#profile)、[`buildProfileModule()`](#profile) | 函数 | A | 个人资料 `DataModule` 及其校验器与图片引用提取器（1.6.0）。 |
| [`todoModuleRegistry`](#registry) | 字段 | A | 应用的有序 `ModuleRegistry`。 |
| `todoReplicaLayout` | 常量 | A | 声明账目、计时起点、汇率快照等集合的稳定键。 |
| `todoReplicaMigration` | 字段 | A | 校验六个模块，计时起点相同时按原顺序保留完整计时历史。 |
| `todoWorkspace` | 字段 | A | 绑定注册表、存储适配器和新版同步工作区。 |
| `_withBalances` | 函数 | A | 以当前快照的汇率转换旧余额。 |
| `_normalizeFinance` | 函数 | A | 合并及冲突处理后校验财务并保留扩展字段。 |

**对账：** 这是**分组**页面——上面 13 行覆盖文件的 19 个 `/// Purpose:` 声明，因为五个数据文件名常量共享一行，私有辅助（`_preserveUnknownJson`、`_imageNamesFromSections`、`_structuredModule`）在 [结构化模块](#structured) 条目内描述而不是各自成行。[INDEX.md](../INDEX.md) 数行而不是底层声明，因此列出 11。

## 文档

### `class TodoStorageAdapter` <a id="todostorageadapter"></a>
- **用途：** 在包完全不了解 `TodoStorage` 的情况下，给共享引擎提供存储根和 `storage_config.json` 访问。
- **构造函数：** `const TodoStorageAdapter({Future<Directory> Function()? appDir})`。
- **方法：** `getAppDir()`、`readConfig()`、`writeConfig(config)`，全部委托给中枢。
- **备注：** 可选的 `appDir` 解析器存在，使 `BackupService` 能继续尊重它的 `@visibleForTesting appDirProvider`。它每次调用都被查询。

### 常量 <a id="constants"></a>
- **备注：** 文件名和模块 id 是持久化的兼容契约——旧构建和新构建必须能对同一个 WebDAV 服务器和同样的备份捆绑互通。绝不更改。注意 `exchangeRates` 是 `exchange_rates.json` 的模块 id。

### 结构化模块：todo、intimacy、weight <a id="structured"></a>
- **备注：** 三个都经一个私有构建器。它们用**紧凑 `jsonEncode`** 编码，匹配旧的 `_uploadMergedJson` 路径，并设 `indexMergedUploadProgress: false`，因为 MyDay 对结构化文件报告不确定的上传阶段。每个都提供扁平化为一个列表的冲突容器；解决方案以普通记录 ID 为键，与冲突对话框先前所做完全一致。
- **保留：** 每个结构化模块设置一个 `preUploadTransform`，用应用自有的模式从基线/本地/远程快照重新注入未知 JSON 字段。MyDay 的合并输出不是自我保留的，因此跳过这会静默丢弃新版构建的字段。

### 财务：`migrateFinanceForcedBalances(data)` 和 `buildFinanceModule()` <a id="financemigration"></a>
- **用途：** 用当前汇率把旧强制账户余额转换为真实交易。
- **备注：** 从 `WebDAVService._migrateFinanceForcedBalances` 逐字移来。它作为模块的 `postMergeTransform` 接线，因为那正是它先前运行的位置：**在**合并**之后**和**在**冲突解决**之后**，在常规同步和最终化两条路径上。它不是合并前的远程迁移。自 v1.5.2 起，当 `needsForcedBalanceMigration(data.accounts)` 为 false 时，它直接原样返回数据，不读取 `exchange_rates.json`；否则无法读取的汇率文件会以 `ExchangeRateStorageException` 抛出。财务也从其 `accounts` 和 `subscriptions` 小节贡献引用图像。

### 汇率 <a id="exchangerates"></a>
- **备注：** 直接构建而不是经结构化构建器。`mergeExchangeRateJson` 是永远不可能产生记录冲突的整文件并集合并，因此结果总是完整的，没有解决构建器。它是唯一报告索引上传进度的模块。

### 个人资料（1.6.0）<a id="profile"></a>
- **用途：** 向共享引擎描述 `profile.json`（用户的名称和头像）。
- **备注：** `profileFileName = 'profile.json'` 与 `profileModuleId = 'profile'` 是系列所有应用共用的、已冻结的兼容性契约。`validateProfileJson` 只检查载荷是 JSON 对象；`profileReferencedImages` 返回头像的基名，使头像文件经由引擎的图片阶段传输；`buildProfileModule` 用 `mergeProfileJson` 合并，它无冲突（按字段后写者胜），因此不使用 `baseJson` 与 `autoResolve`。1.6.0 之前的版本从不请求该文件。见 [../features/profile/services/profile_merge.md](../features/profile/services/profile_merge.md)。

### `todoModuleRegistry` <a id="registry"></a>
- **备注：** 顺序是待办、财务、汇率、亲密、体重、个人资料（1.6.0，始终排在最后）——与先前的 `_dataFileNames` 列表匹配。顺序对同步顺序、进度报告和备份键顺序在行为上意义重大。

## 契约文档的位置

`packages/myapps_data/doc/en-us/functions/src/modules/data_module.md` 和 `packages/myapps_data/doc/en-us/functions/src/storage/storage_adapter.md`。
