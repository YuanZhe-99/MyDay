# English → Simplified Chinese Translation Guide

This guide governs how `doc/zh-cn/` is produced and kept in sync with `doc/en-us/` across
MyAnime, MyDay, MyDevice, and MyApps-DATA. Sections 1-4 and 6 are copied byte-identically into
every repo's `doc/en-us/translation-guide.md`; Section 5's glossary is split into a shared core
that is identical everywhere plus a per-repo section for terms only that repo uses (and, once the
Chinese tree exists, `doc/zh-cn/translation-guide.md` holds the Chinese rendering of this same
guide). Read this before writing or updating any Chinese documentation page.

## 1. Scope and workflow

- `doc/en-us/` is authoritative. `doc/zh-cn/` is a translation of it, never an independent source.
- English content is authored first, directly from the actual source code and `AGENTS.md`.
  Chinese content is then produced from the finished English page using this guide and the
  glossary in Section 5.
- Any future change to a function, data format, sync rule, or feature must update the English
  page and the Chinese page in the same commit. Do not let the two trees drift.
- New terminology encountered while translating goes into Section 5. Put it in **Section 5.1** and
  copy it to all four repos only if the term is genuinely cross-cutting (sync, backup, storage,
  documentation, Flutter and Dart vocabulary). If it names something only one app has, put it in
  that repo's **Section 5.2** and leave the other repos alone — a term nobody in MyDevice can
  encounter does not belong in MyDevice's glossary.

## 2. Structural parity rules

`doc/zh-cn/<path>` must mirror `doc/en-us/<path>` exactly:

- The same set of files exists in both trees — no file present in one language and missing in
  the other.
- The same heading hierarchy and count (`#`, `##`, `###`, ...).
- The same number of tables and table rows, in the same order.
- The same number of fenced code blocks, with **identical code inside** (code is data, not prose).
- The same internal links and anchors, pointing at the translated equivalents.

A verification pass compares heading counts, table-row counts, and code-fence counts between the
two trees file-by-file; both must match exactly.

## 3. What is never translated

- Identifiers: class/function/variable/field names, file paths, directory names.
- CLI commands and their flags/output.
- Configuration keys (e.g. `storage_config.json` keys, `webdav_config.json` keys).
- URLs and the masked placeholder `<local_gitea_address>`.
- Product, framework, and protocol names: WebDAV, Riverpod, go_router, Flutter, Dart, Gitea,
  GitHub, MSIX, Inno Setup, AGP, Gradle, Jikan, AniList.
- The Tier A / Tier B labels used in the function index.
- Anything inside a fenced code block, including comments written as part of example code,
  unless the comment is prose explaining the example outside the executable line — in which case
  translate the explanatory comment text but never the code tokens themselves.

## 4. Style rules

- Use a neutral, declarative technical tone. Do not use the formal pronoun 您; use 你 only if a
  second-person address is unavoidable, otherwise prefer impersonal phrasing.
- Use full-width Chinese punctuation in prose (，。：；「」) but keep all Markdown syntax
  characters (`#`, `` ` ``, `|`, `-`, `*`, `[]()`) in their normal ASCII form so Markdown still
  parses.
- Insert a single space between CJK characters and adjacent Latin letters or digits
  (e.g. "支持 WebDAV 同步", "保留 60 秒").
- Keep sentences short; prefer splitting a long English sentence into two Chinese sentences over
  producing one dense run-on sentence.
- Numbers, version numbers, file names, and code identifiers stay exactly as written in English.

## 5. Terminology glossary

Section 5.1 is the shared core and must stay identical in all four repos. Section 5.2 lists terms
specific to this repo's own domain and deliberately differs per repo. Before adding a term, decide
which one it belongs in — see the rule in Section 1.

### 5.1 Shared core (identical in all four repos)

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

### 5.2 MyDay-specific terms

Not copied to the other repos — no other app has these.

| English | 中文 | Notes |
|---|---|---|
| tray (system tray) | 系统托盘 | |
| local API server | 本地 API 服务器 | |
| trend chart | 趋势图 | |
| metric | 指标 | a selectable series on a trend chart |
| EWMA (smoothed curve) | EWMA（平滑曲线） | 指数加权移动平均，趋势图的虚线 |
| thrust count | 抽插次数 | Intimacy record field; stored as a count times a x1/x100 unit |
| thrust rate | 抽插速率 | thrusts per minute, derived per entry; 不用「频率」，那是 frequency（记录次数/周） |
| subscription overview | 订阅概览 | the finance home's two-pane block of subscription statistics and active subscriptions (v1.4.3) |
| bundled bank logo | 内置银行标志 | a reviewed logo under `assets/bank_logos/`, shipped in Full builds only (v1.4.5) |
| Full build / Store build | 完整版构建 / 商店版构建 | the two distributions; Android product flavors `full`/`store` reuse 构建风味 from Section 5.1 |
| strip step | 剥离步骤 | the CI step (`tool/strip_bank_logos.dart`) that removes bundled bank logos before the Store build |
| logo manifest | 标志清单 | the generated `bank_logo_manifest.g.dart` map from preset key to logo asset |
| emoji suggestion | 表情建议 | Todo: emoji proposed from a task's title (`emoji_suggester.dart`) |
| auto-fill | 自动填充 | Todo: setting the task icon from the title-driven suggestion until the user picks one manually |
| keyword table | 关键词表 | Todo: the keyword → emoji data behind emoji suggestions (`emoji_keywords.dart`) |
| suggestion chip | 建议标签 | Todo: one tappable emoji in the row under the title field |
| token (word token) | 词元 | Todo: a Latin letter/digit run the suggester matches whole |
| inflection | 词形变化 | Todo: the closed English suffix set (`-s`, `-ing`…) a token may add to a keyword |
| filler phrase | 填充语 | Todo: words like "don't forget" / 别忘了 deliberately kept out of the keyword table |
| on-device AI | 端侧 AI | a model running on this device (v1.5.0); same as MyAnime and MyNihongo. Not 「本地 AI」 or 「设备端 AI」 |
| insight card | 洞察卡片 | the per-module on-device AI card (v1.5.0) |
| time bucket | 时段 | Todo card mode: morning / afternoon / evening |
| fingerprint | 指纹 | SHA-256 over everything a cached insight depends on |
| slot | 槽位 | one numbered answer a card asks the model for |
| quoted term | 引用词 | user-typed words ignored by the reply script check |
| fallback facts | 回退事实 | the plainer facts a card sends once when the model declines the titled ones |
| regenerate | 重新生成 | the card's refresh button |
| anonymous label | 匿名标签 | Intimacy card: `partner A`, `toy 1`, `position 1`, ranked by use; sent instead of names until 1.8.0, since 1.8.1 only after a guardrail refusal of the named facts |
| label legend | 代号对照 | Intimacy card footnote `Partner A = …` explaining a label still shown (1.8.1) |
| position (Intimacy) | 姿势 | a recorded sex position; the Chinese docs use 姿势, not 体位 |
| weak linking | 弱链接 | FoundationModels is linked with `LC_LOAD_WEAK_DYLIB` |
| merge-by-id (sub-page save) | 按 id 合并（子页面保存） | Finance/Intimacy: a sub-page's list edits replayed onto a fresh read of the file (`IdListDelta`, v1.5.2) |
| sub-page | 子页面 | a page pushed from a module home page (accounts, partner management, ...) |
| Origin guard | Origin 守卫 | local API middleware rejecting non-local browser `Origin`s with 403 (v1.5.2) |
| calendar day (step) | 日历日 | a date step that keeps the wall-clock time across a DST change (`addCalendarDays`) |
| single-key patch | 单键补丁 | `TodoStorage.writeConfig` given only the keys being changed (a `null` value removes the key), v1.5.2 |
| config queue | 配置队列 | the serial queue every `storage_config.json` read-merge-write runs through, so concurrent settings saves cannot drop each other (v1.5.2) |
| thrust timeline | 抽插时间线 | Intimacy: the timer's thrust-counter presses with their stopwatch times (`thrustTimeline`, v1.5.5) |
| undo (thrust counter) | 撤销 | the timer's `-100` button since v1.5.5: removes the latest presses, splitting one if needed |
| record detail page | 记录详情页 | Intimacy: the read-only page a tapped record opens (v1.5.5) |
| step line | 阶梯线 | the raw cumulative series of the thrust timeline chart |
| moving average | 移动平均 | the smoothing of the thrust timeline chart's fit line; not the trend chart's EWMA |
| smoothed (fit) line | 平滑线 | the dashed fit line drawn over the step line |
| home-screen widget | 桌面小组件 | an Android/iOS widget on the home screen (1.8.3); distinct from a Flutter widget (组件). zh-TW 用「桌面小工具」，ja 用「ホーム画面ウィジェット」, as in MyAnime |
| widget kind | 小组件类型 | one envelope kind such as `myday.todo` |
| pending-action queue | 待处理动作队列 | MyApps-Widget queue of taps on widget controls, applied on the app's next run |
| Hide values / Icon only | 隐藏数值 / 只显示图标 | the widget privacy choices; "Show" is 显示 |
| Private (widget) | 私密 | the neutral title of the Intimacy widget; the settings section is 私密记录 |

## 6. Review checklist (run before committing a Chinese page)

- [ ] File exists at the same relative path under `doc/zh-cn/` as its English counterpart.
- [ ] Heading count matches (`grep -c '^#'`).
- [ ] Code-fence count matches (`grep -c '^```'`), and code contents are byte-identical to English.
- [ ] Table row counts match.
- [ ] Every glossary term used matches Section 5 exactly; any new cross-cutting term was added to
      Section 5.1 in all four repos, and any app-specific term was added only to this repo's
      Section 5.2.
- [ ] No real Gitea host appears; `<local_gitea_address>` is used wherever the host would be.
- [ ] Internal links resolve to the Chinese-tree equivalents, not back to `doc/en-us/`.
