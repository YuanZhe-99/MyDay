# 英译中翻译指南

本指南规定 `doc/zh-cn/` 如何在 MyAnime、MyDay、MyDevice 和 MyApps-DATA 四个仓库中生成并与 `doc/en-us/` 保持同步。第 1–4 节和第 6 节被逐字节复制到每个仓库的 `doc/en-us/translation-guide.md`；第 5 节的术语表被拆分为四处完全相同的共享核心，外加每个仓库只归自己用的术语一节（并且，一旦中文树存在，`doc/zh-cn/translation-guide.md` 就保存这份指南的中文版）。在编写或更新任何中文文档页面之前先读本指南。

## 1. 范围与工作流

- `doc/en-us/` 是权威。`doc/zh-cn/` 是它的翻译，绝不是独立的来源。
- 英文内容优先编写，直接依据实际源代码和 `AGENTS.md`。然后使用本指南和第 5 节的术语表，从完成后的英文页面产出中文内容。
- 任何未来对函数、数据格式、同步规则或功能的变更，必须在同一提交中同时更新英文页面和中文页面。绝不让两棵树漂移。
- 翻译中遇到的新术语写进第 5 节。只有当该术语确实跨领域（同步、备份、存储、文档、Flutter 和 Dart 词汇）时，才放进 **5.1 节**并复制到全部四个仓库。如果它只指某个应用独有的东西，放进该仓库的 **5.2 节**，不要动其他仓库——MyDevice 里没人能遇到的术语不属于 MyDevice 的术语表。

## 2. 结构对等规则

`doc/zh-cn/<path>` 必须与 `doc/en-us/<path>` 完全镜像：

- 两棵树中存在同一组文件——任何文件不得只存在于一种语言而缺失于另一种。
- 相同的标题层级和数量（`#`、`##`、`###`、……）。
- 相同数量的表格和表格行，顺序相同。
- 相同数量的围栏代码块，**代码内部逐字节相同**（代码是数据，不是散文）。
- 相同的内部链接和锚点，指向翻译后的对应物。

验证过程会逐文件比较两棵树的标题数、表格行数和代码围栏数；两者必须完全一致。

## 3. 绝不翻译的内容

- 标识符：类/函数/变量/字段名、文件路径、目录名。
- CLI 命令及其标志/输出。
- 配置键（如 `storage_config.json` 的键、`webdav_config.json` 的键）。
- URL 和被掩码的占位符 `<local_gitea_address>`。
- 产品、框架和协议名称：WebDAV、Riverpod、go_router、Flutter、Dart、Gitea、GitHub、MSIX、Inno Setup、AGP、Gradle、Jikan、AniList。
- 函数索引中使用的 Tier A / Tier B 标签。
- 围栏代码块内的任何内容，包括作为示例代码一部分写下的注释——除非该注释是在可执行行之外解释示例的散文，此时只翻译解释性注释文字，绝不翻译代码记号本身。

## 4. 风格规则

- 使用中性、陈述性的技术语气。不要使用敬称"您"；只有在无法避免第二人称时才用"你"，否则优先使用无人称表达。
- 散文中使用全角中文标点（，。：；「」），但所有 Markdown 语法字符（`#`、`` ` ``、`|`、`-`、`*`、`[]()`）保持正常 ASCII 形式，使 Markdown 仍能解析。
- 在 CJK 字符与相邻的拉丁字母或数字之间插入一个空格（如"支持 WebDAV 同步"、"保留 60 秒"）。
- 保持句子简短；宁可把一句长英文拆成两句中文，也不要写出一句冗长缠绕的长句。
- 数字、版本号、文件名和代码标识符与英文中完全一致。

## 5. 术语表

5.1 节是共享核心，四个仓库必须保持一致。5.2 节列出本仓库自身领域特有的术语，每个仓库刻意不同。添加术语前，先判断它属于哪一节——见第 1 节的规则。

### 5.1 共享核心（四个仓库完全相同）

| English | 中文 | Notes |
|---|---|---|
| sync / synchronization | 同步 | |
| three-way merge | 三方合并 | base/local/remote 三方 |
| base snapshot | 基线快照 | the `.sync_base` copy used for merge comparison |
| conflict / conflict resolution | 冲突 / 冲突解决 | |
| auto-resolve | 自动解决 | |
| backup / restore | 备份 / 恢复 | |
| replica | 副本 | |
| incremental backup | 增量备份 | |
| recovery point | 恢复点 | |
| checkpoint | 检查点 | |
| snapshot | 快照 | |
| blob | blob | 不译；指内容寻址的二进制附件对象 |
| retention (policy) | 保留策略 | |
| WebDAV | WebDAV | 不译 |
| lock / lock file | 锁 / 锁文件 | |
| heartbeat | 心跳 | periodic lock-refresh signal |
| stale lock | 过期锁 | |
| interrupted upload | 中断的上传 | |
| provider | provider | Riverpod 术语，不译 |
| route / router | 路由 / 路由器 | |
| deep link | 深层链接 | |
| flavor (build flavor) | 构建风味 | Flutter build flavor 概念，不译作"口味"以外的怪异译法时保留英文首次标注 |
| barrel file | 桶文件（barrel file） | 首次出现附英文原词 |
| unknown-key preservation | 未知键保留 | 向前兼容的数据保留机制 |
| duplicate detection | 重复检测 | |
| declaration | 声明 | function/method/constructor/getter/setter 统称 |
| getter / setter | getter / setter | 不译 |
| widget | 组件（widget） | 首次出现附英文原词 |
| side effects | 副作用 | |
| remote (git) | 远程仓库 | |
| submodule | 子模块 | git submodule |
| facade | 门面（facade） | 设计模式术语，首次出现附英文原词 |
| atomic write | 原子写入 | tmp-then-rename pattern |
| storage hub | 存储中枢 | per-app central storage class |
| function index | 函数索引 | |
| algorithm documentation | 算法文档 | |
| usage / example documentation | 用法 / 示例文档 | |
| Tier A / Tier B | Tier A / Tier B | 文档覆盖分级标签，不译 |
| build method | build 方法 | Flutter widget 的 build() |
| l10n / localization | 本地化（l10n） | |
| ARB file | ARB 文件 | Application Resource Bundle |
| ZIP export / import | ZIP 导出 / 导入 | |
| path traversal | 路径穿越 | 安全术语，指目录遍历攻击 |
| allowlist | 允许列表 | |
| garbage collection (GC) | 垃圾回收（GC） | 指备份 blob 的引用计数回收 |
| debounce | 防抖 | |
| wake lock | 唤醒锁 | screen wake lock, `wakelock_plus` |
| adaptive layout | 自适应布局 | |
| window size class | 窗口尺寸类别 | Material 的 compact/medium/expanded 分级 |
| breakpoint | 断点 | 布局阈值 |
| viewport | 视口 | |
| logical pixel (dp) | 逻辑像素（dp） | 与密度无关的布局单位 |
| aspect ratio | 宽高比 | width / height |
| foldable | 折叠屏设备 | |
| cover screen | 外屏 | 折叠状态下的外部屏幕 |
| split layout | 分栏布局 | |
| pane | 窗格（pane） | 首次出现附英文原词 |
| two-pane | 双栏 | 左右两个窗格的布局 |
| navigation rail | 导航栏（NavigationRail） | Material 侧边导航；不译作「轨道」 |
| bottom navigation bar | 底部导航栏 | |
| content width | 内容宽度 | 扣除导航栏后页面内容实际获得的宽度 |
| column capacity | 列容量 | 给定最小列宽时一行能容纳的列数 |
| interface style | 界面风格 | 设置 › 通用里的选项，取值 Material 3 与 Expressive（默认）；Expressive 含悬浮导航栏。zh-TW 用「介面風格」，ja 用「インターフェーススタイル」 |
| Expressive | Expressive | 界面风格之一（默认）：在主题层面近似 Material 3 Expressive（更圆的形状、更粗的标题、悬浮导航栏）；所有语言都不翻译，与「Material 3」并列 |
| floating navigation bar | 悬浮导航栏 | 窄窗口底栏的悬浮样式：紧凑的胶囊、宽度随内容，选中项显示图标和文字、其余项只显示图标，页面内容可显示在其后方；属于 Expressive 界面风格，Material 3 使用经典通栏。zh-TW 用「懸浮導覽列」，ja 用「フローティングナビゲーションバー」 |
| profile | 个人资料 | 名称加头像，保存在 `profile.json` 并同步；设置页顶部条目与编辑对话框都叫「个人资料」。zh-TW 用「個人資料」，ja 用「プロフィール」 |
| avatar | 头像 | 个人资料里的图片，裁剪为 512 px 的正方形 JPEG，显示在圆形内。zh-TW 用「頭像」，ja 用「アバター」 |
| display name | 名称 | 个人资料里的名字，界面标签写作「名称」，勿写成「昵称」或「用户名」。zh-TW 用「名稱」，ja 用「名前」 |
| dynamic color | 动态取色 | 仅 Android 12 及以上：界面颜色取自壁纸（Material You）；其他平台使用种子色 |
| seed color | 种子色 | `AppTheme.seedColor`，生成整套 Material 3 配色的品牌色；每个 App 各不相同 |

| privacy notice | 隐私提醒 | Notice before enabling data transfer / 启用数据传输前的提醒 |
| acknowledgement | 确认记录 | Device-local consent / 设备本地确认 |
| secure endpoint | 安全端点 | HTTPS or permitted private destination / HTTPS 或允许的私有目标 |
| trusted host | 受信任主机 | Explicit user override / 用户明确放行 |
| sync paused | 同步已暂停 | Waiting for acknowledgement / 等待确认 |
| tombstone | 墓碑 | Explicit deletion record / 明确删除记录 |
| secret namespace | 密钥命名空间 | Owned id prefix / 所属 ID 前缀 |

### 5.2 MyDay 特有术语

不复制到其他仓库——没有其他应用拥有这些。

| English | 中文 | Notes |
|---|---|---|
| tray (system tray) | 系统托盘 | |
| local API server | 本地 API 服务器 | |
| trend chart | 趋势图 | |
| metric | 指标 | a selectable series on a trend chart |
| EWMA (smoothed curve) | EWMA（平滑曲线） | 指数加权移动平均，趋势图的虚线 |
| thrust count | 抽插次数 | Intimacy record field; stored as a count times a x1/x100 unit |
| thrust rate | 抽插速率 | thrusts per minute, derived per entry; 不用「频率」，那是 frequency（记录次数/周） |
| subscription overview | 订阅概览 | 财务主页双栏时的订阅统计与进行中订阅区块（v1.4.3） |
| bundled bank logo | 内置银行标志 | `assets/bank_logos/` 下经过审核的标志，只随完整版构建发布（v1.4.5） |
| Full build / Store build | 完整版构建 / 商店版构建 | 两种发行版；Android 构建风味 `full`/`store` 沿用 5.1 节的「构建风味」 |
| strip step | 剥离步骤 | 商店版构建前移除内置银行标志的 CI 步骤（`tool/strip_bank_logos.dart`） |
| logo manifest | 标志清单 | 生成的 `bank_logo_manifest.g.dart`，从预设键映射到标志资源 |
| emoji suggestion | 表情建议 | Todo：根据任务标题提议的表情（`emoji_suggester.dart`） |
| auto-fill | 自动填充 | Todo：在用户手动选择之前，用标题驱动的建议设置任务图标 |
| keyword table | 关键词表 | Todo：表情建议背后的关键词 → 表情数据（`emoji_keywords.dart`） |
| suggestion chip | 建议标签 | Todo：标题栏下方那一行中可点按的单个表情 |
| token (word token) | 词元 | Todo：建议器整体匹配的一段拉丁字母/数字 |
| inflection | 词形变化 | Todo：词元可在关键词后附加的封闭英文后缀集合（`-s`、`-ing`…） |
| filler phrase | 填充语 | Todo：像 "don't forget" / 别忘了 这样刻意不收入关键词表的词语 |
| on-device AI | 端侧 AI | 在本设备上运行的模型（v1.5.0）；与 MyAnime 和 MyNihongo 相同。不用「本地 AI」或「设备端 AI」 |
| insight card | 洞察卡片 | 各模块的端侧 AI 卡片（v1.5.0） |
| time bucket | 时段 | Todo 卡片的模式：上午 / 下午 / 晚上 |
| fingerprint | 指纹 | 对缓存洞察所依赖的全部内容计算的 SHA-256 |
| slot | 槽位 | 卡片向模型索取的一个带编号的回答 |
| quoted term | 引用词 | 回复文字系统检查时忽略的用户输入词语 |
| fallback facts | 回退事实 | 模型拒绝带标题的事实时卡片再试一次所发送的更简朴事实 |
| regenerate | 重新生成 | 卡片的刷新按钮 |
| anonymous label | 匿名标签 | 亲密卡片：`partner A`、`toy 1`、`position 1`，按使用次数排序；1.8.0 及之前代替名称发送，自 1.8.1 起仅在带名称的事实被安全护栏拒绝后发送 |
| label legend | 代号对照 | 亲密卡片脚注中解释仍显示的代号的 `Partner A = …`（1.8.1） |
| position (Intimacy) | 姿势 | 记录的性爱姿势；中文文档用「姿势」，不用「体位」 |
| weak linking | 弱链接 | FoundationModels 以 `LC_LOAD_WEAK_DYLIB` 链接 |
| merge-by-id (sub-page save) | 按 id 合并（子页面保存） | 财务/亲密：把子页面的列表编辑重放到重新读取的文件上（`IdListDelta`，v1.5.2） |
| sub-page | 子页面 | 从模块主页推入的页面（账户、伴侣管理……） |
| Origin guard | Origin 守卫 | 以 403 拒绝非本地浏览器 `Origin` 的本地 API 中间件（v1.5.2） |
| calendar day (step) | 日历日 | 跨夏令时切换仍保留钟面时间的日期步进（`addCalendarDays`） |
| single-key patch | 单键补丁 | `TodoStorage.writeConfig` 只传要更改的键（`null` 值移除该键），v1.5.2 |
| config queue | 配置队列 | 每次 `storage_config.json` 读-合并-写都经过的串行队列，使并发的设置保存不会互相丢失（v1.5.2） |
| thrust timeline | 抽插时间线 | 亲密：计时器抽插计数按钮的每次按下及其秒表时间（`thrustTimeline`，v1.5.5） |
| undo (thrust counter) | 撤销 | v1.5.5 起计时器的 `-100` 按钮：撤销最近的按下，必要时拆分其中一次 |
| record detail page | 记录详情页 | 亲密：点击记录打开的只读页面（v1.5.5） |
| step line | 阶梯线 | 抽插时间线图表的原始累计序列 |
| moving average | 移动平均 | 抽插时间线图表平滑线所用的平滑方法；不是趋势图的 EWMA |
| smoothed (fit) line | 平滑线 | 叠加在阶梯线上的虚线拟合线 |
| home-screen widget | 桌面小组件 | 主屏幕上的 Android/iOS 小组件（1.8.3）；有别于 Flutter widget（组件）。zh-TW 用「桌面小工具」，ja 用「ホーム画面ウィジェット」，与 MyAnime 一致 |
| widget kind | 小组件类型 | 一种信封类型，例如 `myday.todo` |
| pending-action queue | 待处理动作队列 | MyApps-Widget 中小组件控件点击的队列，在应用下次运行时应用 |
| Hide values / Icon only | 隐藏数值 / 只显示图标 | 小组件的隐私选项；「Show」为「显示」 |
| Private (widget) | 私密 | 亲密小组件的中性标题；设置分区为「私密记录」 |

## 6. 复查清单（提交中文页面之前运行）

- [ ] 文件存在于 `doc/zh-cn/` 下与其英文对应物相同的相对路径。
- [ ] 标题数量一致（`grep -c '^#'`）。
- [ ] 代码围栏数量一致（`grep -c '^```'`），且代码内容与英文逐字节相同。
- [ ] 表格行数一致。
- [ ] 用到的每个术语表条目都与第 5 节完全一致；任何新增的跨领域术语已添加到全部四个仓库的 5.1 节，任何应用特有术语只添加到本仓库的 5.2 节。
- [ ] 不出现真实 Gitea 主机；凡是需要主机的地方都用 `<local_gitea_address>`。
- [ ] 内部链接指向中文树的对应物，而不是指回 `doc/en-us/`。
