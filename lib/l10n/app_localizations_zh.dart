// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get aiLocalPrivacyPolicy =>
      '本地 AI 模型：您可以主动从 Hugging Face 下载 Qwen3.5 0.8B/2B 或 Gemma 4 E2B（4bit），也可以在确认警告后从 Hugging Face 仓库选择一个 GGUF 模型。列出仓库、读取文件开头和下载时，Hugging Face 会获知您的 IP 地址，但不会收到应用记录。文件按固定到仓库提交的 SHA-256 校验，仅保留在本设备，不进入同步、备份或 ZIP 导出。推理在本设备的处理器上运行，只有您开启时才使用 GPU，不会把提示发送到服务器。删除文件不影响已生成的内容。模型从不自动下载。';

  @override
  String get webdavPrivacyTitle => 'WebDAV 隐私提醒';

  @override
  String get webdavPrivacyIntro => '启用同步前，请了解将发送的数据。';

  @override
  String get webdavPrivacyData => '同步的数据';

  @override
  String get webdavPrivacyOptional => '引用的图片';

  @override
  String get webdavPrivacyDestination => '您配置的服务器';

  @override
  String get webdavPrivacyEncryption => '服务器上的存储';

  @override
  String get webdavPrivacyTransport => '连接安全';

  @override
  String get webdavPrivacyHttps => 'HTTPS 加密传输中的数据，但服务器管理员仍可读取存储的数据。';

  @override
  String get webdavPrivacyHttp => 'HTTP 不加密连接，数据和凭据可能泄露；仅使用私有网络不代表已加密。';

  @override
  String get webdavPrivacyNoThirdParties => '同步仅向您配置的 WebDAV 服务器发送数据。';

  @override
  String get webdavPrivacyConfirm => '我已了解，继续';

  @override
  String get webdavPrivacyInventory => '任务、财务、亲密记录、体重记录、汇率和个人资料';

  @override
  String get webdavPrivacyImages => '引用的照片与个人头像';

  @override
  String get webdavPrivacyPlaintext => 'JSON 记录和图片没有应用层加密。服务器访问权限决定谁能读取它们。';

  @override
  String get webdavPrivacyPaused => '同步已暂停，请在本设备上查看并确认隐私提醒。';

  @override
  String get webdavPrivacyReview => '查看提醒';

  @override
  String get aiSourceTitle => 'AI 来源与模型';

  @override
  String get aiSourceAuto => '自动（系统 AI）';

  @override
  String get aiSourceSystem => '系统 AI';

  @override
  String get aiSourceNeedsPreparation => '使用前请准备模型';

  @override
  String get aiLocalModels => '本地模型';

  @override
  String get aiModelInstalled => '已安装';

  @override
  String get aiModelDownloading => '正在下载';

  @override
  String get aiModelVerifying => '正在校验';

  @override
  String get aiModelFailed => '模型操作失败。请检查存储空间和连接后重试。';

  @override
  String get aiModelNotInstalled => '未安装';

  @override
  String get aiModelVerify => '校验';

  @override
  String get aiModelRemove => '移除模型文件';

  @override
  String get aiModelRemoveBody => '仅移除已下载的模型文件，模型记录和生成历史会保留。';

  @override
  String get aiSourceClearBody => 'AI 来源已更改。是否清除之前来源生成的内容？选择保留会保留现有内容。';

  @override
  String get aiSourceKeep => '保留现有内容';

  @override
  String get aiActionCancel => '取消';

  @override
  String get appTitle => 'MyDay!!!!!';

  @override
  String get navTodo => '待办';

  @override
  String get navFinance => '财务';

  @override
  String get navWeight => '体重';

  @override
  String get navIntimacy => '亲密';

  @override
  String get navSettings => '设置';

  @override
  String get todoSectionDaily => '每日';

  @override
  String get todoSectionRoutine => '日常';

  @override
  String get todoSectionWork => '工作';

  @override
  String get todoAddTask => '添加任务';

  @override
  String get todoEditTask => '编辑任务';

  @override
  String get todoTitle => '标题';

  @override
  String get todoNote => '备注';

  @override
  String get todoNoteHint => '添加可选备注';

  @override
  String get todoSubtasks => '子任务';

  @override
  String get todoAddSubtask => '添加子任务';

  @override
  String get todoReminderTime => '提醒时间';

  @override
  String get todoNoTasks => '暂无任务';

  @override
  String get todoType => '类型';

  @override
  String get todoEmoji => '图标';

  @override
  String get todoDailyTask => '每日';

  @override
  String get todoRoutineTask => '日常一次';

  @override
  String get todoWorkTask => '工作一次';

  @override
  String todoCreatedDate(String date) {
    return '建立日期：$date';
  }

  @override
  String todoStartDate(String date) {
    return '开始日期：$date';
  }

  @override
  String todoDeletedDate(String date) {
    return '删除日期：$date';
  }

  @override
  String get todoPermanentDelete => '彻底删除';

  @override
  String get todoPermanentDeleteConfirm => '这将永久删除此任务及其所有历史记录。是否继续？';

  @override
  String get todoMorningReminder => '晨间计划提醒';

  @override
  String get todoCompletionReminder => '完成检查提醒';

  @override
  String get todoSetReminder => '设置提醒';

  @override
  String get todoClearReminder => '清除';

  @override
  String todoReminderSet(String time) {
    return '提醒已设置：$time';
  }

  @override
  String get todoCompleted => '已完成';

  @override
  String get todoDueDate => '截止日期';

  @override
  String get todoSetDueDate => '设置截止日期（可选）';

  @override
  String get todoCustomEmoji => '自定义图标';

  @override
  String get todoCustomEmojiHint => '输入一个 emoji';

  @override
  String get todoSuggestedIcons => '推荐图标';

  @override
  String get todoEditSubtask => '编辑子任务';

  @override
  String todoSubtasksProgress(int done, int total) {
    return '子任务：$done/$total';
  }

  @override
  String todoTaskDue(String date) {
    return '截止：$date';
  }

  @override
  String todoTaskNote(String note) {
    return '备注：$note';
  }

  @override
  String get todoThisTask => '此任务';

  @override
  String get financeTitle => '财务';

  @override
  String get financeMonthlyExpense => '月度支出';

  @override
  String get financeTotalAssets => '总资产';

  @override
  String financeMissingRateWarning(String pairs) {
    return '缺少汇率:$pairs(按 1:1 换算)';
  }

  @override
  String get financeAccounts => '账户';

  @override
  String get financeCategories => '分类';

  @override
  String get financeTrends => '趋势';

  @override
  String get financeAnalysis => '分析';

  @override
  String get financeExchangeRates => '汇率';

  @override
  String get financeRefreshRates => '刷新汇率';

  @override
  String get financeAddTransaction => '添加交易';

  @override
  String get financeEditTransaction => '编辑交易';

  @override
  String get financeExpense => '支出';

  @override
  String get financeIncome => '收入';

  @override
  String get financeTransfer => '转账';

  @override
  String get financeAmount => '金额';

  @override
  String get financeNote => '备注';

  @override
  String get financeCategory => '分类';

  @override
  String get financeAccount => '账户';

  @override
  String get financeAccountPickerSettings => '流水账户列表';

  @override
  String get financeAccountPickerGroupByType => '按账户类型分组';

  @override
  String get financeAccountPickerCustomOrder => '自定义账户顺序';

  @override
  String get financeAccountPickerMoreAccounts => '放入更多的账户';

  @override
  String get financeAccountPickerMoreDescription =>
      '勾选的账户会在新增流水的账户选择中先隐藏，点击更多后显示。';

  @override
  String get financeAccountPickerMore => '更多';

  @override
  String financeAccountPickerShowMore(int count) {
    return '更多（$count）';
  }

  @override
  String get financeCurrency => '币种';

  @override
  String get financeDate => '日期';

  @override
  String get financeNoTransactions => '暂无交易';

  @override
  String get financeAddAccount => '添加账户';

  @override
  String get financeAddCategory => '添加分类';

  @override
  String get financeEditCategory => '编辑分类';

  @override
  String get financeName => '名称';

  @override
  String get financeExpiry => '有效期';

  @override
  String get financeSecurityCode => '安全码';

  @override
  String get financeEmoji => '表情';

  @override
  String get financeCategoryHintExpense => '如 餐饮、交通';

  @override
  String get financeCategoryHintIncome => '如 薪资、投资';

  @override
  String get financeThisTransaction => '此流水';

  @override
  String get financeNoAccounts => '暂无账户';

  @override
  String get financeNoCategories => '暂无分类';

  @override
  String get financeByYear => '按年';

  @override
  String get financeByMonth => '按月';

  @override
  String get financeByDay => '按日';

  @override
  String get financeCustomRange => '自定义范围';

  @override
  String get financeExpenseTrend => '支出趋势';

  @override
  String get financeIncomeTrend => '收入趋势';

  @override
  String get financeAssetsTrend => '资产趋势';

  @override
  String get financeThisCategory => '此分类';

  @override
  String financeNoCategoriesOfType(String type) {
    return '暂无$type分类';
  }

  @override
  String get financeImportDefaults => '导入默认分类';

  @override
  String get financeCatFood => '餐饮';

  @override
  String get financeCatTransport => '交通';

  @override
  String get financeCatShopping => '购物';

  @override
  String get financeCatRent => '房租';

  @override
  String get financeCatDigital => '数码';

  @override
  String get financeCatEntertainment => '娱乐';

  @override
  String get financeCatHealthcare => '医疗';

  @override
  String get financeCatEducation => '教育';

  @override
  String get financeCatSalary => '工资';

  @override
  String get financeCatBonus => '奖金';

  @override
  String get financeCatInvestment => '投资';

  @override
  String get financeCatFreelance => '兼职';

  @override
  String get intimacyTitle => '亲密记录';

  @override
  String get intimacyNewRecord => '新记录';

  @override
  String get intimacyEditRecord => '编辑记录';

  @override
  String get intimacySolo => '独自';

  @override
  String get intimacyPartner => '伴侣';

  @override
  String get intimacyPartners => '伴侣';

  @override
  String get intimacyAddPartner => '添加伴侣';

  @override
  String get intimacyEditPartner => '编辑伴侣';

  @override
  String get intimacyToys => '玩具';

  @override
  String get intimacyAddToy => '添加玩具';

  @override
  String get intimacyEditToy => '编辑玩具';

  @override
  String get intimacyPleasure => '愉悦度';

  @override
  String get intimacyDuration => '持续时间';

  @override
  String get intimacyThrustCount => '抽插次数';

  @override
  String get intimacyThrustCountShort => '抽插';

  @override
  String get intimacyThrustCountHint => '可选。估算选 x100，精确记录选 x1。';

  @override
  String get intimacyAvgPleasure => '平均愉悦度';

  @override
  String get intimacyAvgDuration => '平均时长';

  @override
  String get intimacyThrustRate => '抽插速率';

  @override
  String get intimacyAvgThrustRate => '平均抽插速率';

  @override
  String get intimacyLocation => '地点（可选）';

  @override
  String get intimacyNotes => '备注（可选）';

  @override
  String get intimacyOrgasm => '是否高潮？';

  @override
  String get intimacyWatchedPorn => '是否观看色情片？';

  @override
  String get intimacyUsedCondom => '是否戴避孕套？';

  @override
  String get intimacyUsedCondomStatus => '已戴避孕套';

  @override
  String get intimacyTimer => '计时器';

  @override
  String get intimacyNoRecords => '暂无记录';

  @override
  String get intimacyNoPartners => '暂无伴侣';

  @override
  String get intimacyNoToys => '暂无玩具';

  @override
  String get intimacyNoPartnersHint => '暂无伴侣——请在设置中添加';

  @override
  String get intimacyShowAll => '显示全部';

  @override
  String get intimacyShowAllRecords => '查看全部记录';

  @override
  String get intimacyAllRecords => '所有记录';

  @override
  String get intimacyStart => '开始';

  @override
  String get intimacyPause => '暂停';

  @override
  String get intimacyResume => '继续';

  @override
  String get intimacyStopSave => '停止并保存';

  @override
  String get intimacyReset => '重置';

  @override
  String get intimacyTimerStartedAt => '开始于';

  @override
  String get intimacyTimerHistory => '历史记录';

  @override
  String get intimacyTimerRestore => '恢复';

  @override
  String get intimacyTimerRestoreConfirmTitle => '恢复这条计时？';

  @override
  String get intimacyTimerRestoreConfirmMessage =>
      '这会用这条历史记录替换当前秒表，并将它从历史记录中移除。';

  @override
  String get intimacyTimerClearHistory => '清除';

  @override
  String get intimacyTimerRetention3d => '3 天';

  @override
  String get intimacyTimerRetention7d => '7 天';

  @override
  String get intimacyTimerRetention14d => '14 天';

  @override
  String get intimacyTimerRetentionForever => '永久';

  @override
  String get intimacyTimerKeepScreenAwake => '防止设备熄屏';

  @override
  String get intimacyTimerKeepScreenAwakeDesc => '记住此本机计时器偏好。';

  @override
  String get intimacyThrustUndoHint => '撤销最近 100 次';

  @override
  String get intimacyRecordDetail => '记录详情';

  @override
  String get intimacyThrustTimeline => '抽插次数曲线';

  @override
  String get intimacyThrustTimelineSmoothed => '平滑';

  @override
  String get intimacyThrustTimelineMinutes => '分钟';

  @override
  String get intimacyNotRecorded => '未记录';

  @override
  String get intimacyDetailLocation => '地点';

  @override
  String get intimacyDetailNotes => '备注';

  @override
  String get intimacyOrgasmStatus => '高潮';

  @override
  String get intimacyWatchedPornStatus => '观看色情片';

  @override
  String get intimacyManage => '管理';

  @override
  String get intimacyModuleVisible => '已显示';

  @override
  String get intimacyModuleHidden => '已隐藏';

  @override
  String get intimacySortNewest => '最新优先';

  @override
  String get intimacySortOldest => '最早优先';

  @override
  String get intimacySortPleasure => '愉悦度最高';

  @override
  String get intimacySortDuration => '时长最长';

  @override
  String get intimacyFilterAll => '全部';

  @override
  String get intimacyFilterSolo => '独自';

  @override
  String get intimacyFilterPartnered => '与伴侣';

  @override
  String get intimacyFilterOrgasm => '有高潮';

  @override
  String get intimacyFilterNoOrgasm => '无高潮';

  @override
  String get intimacyExportCsv => '导出CSV';

  @override
  String get intimacyExportCsvSuccess => 'CSV导出成功';

  @override
  String get intimacyExportCsvEmpty => '没有记录可导出';

  @override
  String get intimacyStartDate => '交往开始';

  @override
  String get intimacyEndDate => '交往结束';

  @override
  String get intimacyPurchaseDate => '购买日期';

  @override
  String get intimacyRetiredDate => '退役日期';

  @override
  String get intimacyBreakUp => '分手';

  @override
  String get intimacyRetire => '退役';

  @override
  String get intimacyBody => '身体';

  @override
  String get intimacyTabRecords => '记录';

  @override
  String get intimacyBodyMeasurements => '身体围度';

  @override
  String get intimacyBodyMeasurementsFromWeight => '显示体重模块中各项围度的最新可用数值';

  @override
  String get intimacyBodyWeightSyncWarningTitle => '与体重模块同步';

  @override
  String get intimacyBodyWeightSyncWarning => '在此处所做的修改将同步到体重模块，并创建一条新的体重记录。';

  @override
  String get intimacyBodyDontRemindAgain => '不再提醒';

  @override
  String get intimacyBodyDontRemindAgainDesc => '围度修改创建新体重记录时不再显示提醒';

  @override
  String get intimacyBodyUnderbust => '下胸围';

  @override
  String get intimacyBraSize => '文胸尺码';

  @override
  String get intimacyBraStandard => '尺码标准';

  @override
  String get intimacyBraStandardEu => '欧洲 / EN 13402';

  @override
  String get intimacyBraStandardFrEs => '法国 / 西班牙';

  @override
  String get intimacyBraStandardJp => '日本 / JIS';

  @override
  String get intimacyBraStandardUk => '英国';

  @override
  String get intimacyBraStandardUs => '美国';

  @override
  String get intimacyBraStandardAuNz => '澳大利亚 / 新西兰';

  @override
  String get intimacyBraEstimatedSize => '估算尺码';

  @override
  String get intimacyBraOutOfRange => '超出支持的尺码范围';

  @override
  String get intimacyBraEstimateDisclaimer =>
      '计算结果仅为估算尺码，实际合身程度可能因品牌、款式设计和测量方式而异。';

  @override
  String get intimacyBraUsVariance => '美国罩杯命名在不同品牌间差异较大，结果仅供参考。';

  @override
  String get intimacyBraHelpTitle => '文胸尺码计算方法';

  @override
  String get intimacyBraHelpEu =>
      'EN 13402 将下胸围就近取整到 5 厘米一档的底围（58–62 → 60，63–67 → 65，依此类推）。罩杯由上胸围与下胸围的差值决定：10–12 厘米 → AA，此后每 2 厘米升一级，26–28 厘米 → H。';

  @override
  String get intimacyBraHelpFrEs =>
      '法国 / 西班牙使用欧洲罩杯，底围数字为欧洲底围加 15（EU 70 → 85，EU 75 → 90，EU 80 → 95）。';

  @override
  String get intimacyBraHelpJp =>
      '日本 / JIS 将下胸围就近取整到 5 厘米一档，罩杯约每 2.5 厘米升一级（10.0 厘米 → A，12.5 厘米 → B，15.0 厘米 → C 等，每级约 ±1.25 厘米）。日本尺码通常将罩杯写在前面，如 C75。';

  @override
  String get intimacyBraHelpUk =>
      '英国底围由欧洲底围换算（EU 60 → 28，65 → 30，70 → 32，75 → 34，80 → 36）。差值约每增加 1 英寸罩杯升一级：1 英寸 → A，2 → B，3 → C，4 → D，5 → DD，6 → E，7 → F，8 → FF，9 → G，10 → GG，11 → H。';

  @override
  String get intimacyBraHelpUs =>
      '美国使用与英国相同的底围数字，罩杯顺序为 A、B、C、D、DD/E、DDD/F、G、H、I、J、K，差值每增加约 1 英寸升一级。不同品牌的命名差异较大。';

  @override
  String get intimacyBraHelpAuNz =>
      '澳大利亚 / 新西兰使用英国罩杯，底围为服装尺码（UK 30 → 8，32 → 10，34 → 12，36 → 14）。';

  @override
  String get intimacyCycleTitle => '月经周期';

  @override
  String get intimacyCycleEnable => '启用月经周期记录';

  @override
  String get intimacyCycleAddStart => '添加经期开始日期';

  @override
  String get intimacyCycleStartHint => '经期开始日期指持续性经血出血的第一天。请勿将偶发点滴出血记录为开始日期。';

  @override
  String get intimacyCycleStartDates => '经期开始日期';

  @override
  String get intimacyCycleActualStart => '实际开始日期';

  @override
  String get intimacyCyclePredictedStart => '预测开始日期';

  @override
  String get intimacyCyclePhaseMenstrual => '月经期';

  @override
  String get intimacyCyclePhaseFollicular => '卵泡期';

  @override
  String get intimacyCyclePhaseLuteal => '黄体期';

  @override
  String get intimacyCycleFertileWindow => '易孕期';

  @override
  String get intimacyCycleOvulation => '排卵日';

  @override
  String get intimacyCycleEstimatedSuffix => '（估算）';

  @override
  String intimacyCycleLength(int days) {
    return '估算周期长度：$days 天';
  }

  @override
  String get intimacyCycleDisclaimer => '周期与排卵日期为根据记录数据生成的估算结果，不得用作避孕方法或医疗指导。';

  @override
  String get intimacyCycleShowOnCalendarUser => '在主页日历上显示我的周期';

  @override
  String get intimacyCycleShowOnCalendarPartner => '在主页日历上显示该伴侣的周期';

  @override
  String get intimacyCycleMe => '我';

  @override
  String get intimacyPsiSection => '阴茎测量';

  @override
  String get intimacyPsiErectLength => '勃起长度';

  @override
  String get intimacyPsiBaseCircumference => '根部周长';

  @override
  String get intimacyPsiFrontCircumference => '前端周长';

  @override
  String get intimacyPsiValue => 'PSI';

  @override
  String get intimacyPsiExplanation =>
      'PSI 是将形状近似为圆台计算得到的尺寸参考指数，仅用于个人记录和比较，不代表健康、功能、吸引力或性能力。';

  @override
  String get intimacyPsiReference =>
      '成人阴茎长度与周长的统计参考文献：王存同等《中国与其他国家成人阴茎长度和周长的系统分析与比较研究》，《中国性科学》2020 年第 29 卷第 9 期，第 143–148 页。PSI 计算公式并非出自该文献。';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsGeneral => '通用';

  @override
  String get settingsLanguage => '语言';

  @override
  String get settingsTheme => '主题';

  @override
  String get settingsWeekStartDay => '每周开始于';

  @override
  String get settingsThemeSystem => '跟随系统';

  @override
  String get settingsThemeLight => '浅色';

  @override
  String get settingsThemeDark => '深色';

  @override
  String get settingsPrivacy => '隐私';

  @override
  String get settingsIntimacyModule => '亲密模块';

  @override
  String get settingsData => '数据';

  @override
  String get settingsStorageLocation => '存储位置';

  @override
  String get settingsStoragePathHint => '输入数据存储目录路径。留空使用默认路径。';

  @override
  String get settingsDirectoryPath => '目录路径';

  @override
  String get settingsResetDefault => '恢复默认';

  @override
  String get settingsResetDefaultLocation => '已恢复默认存储位置';

  @override
  String get settingsStoragePathUpdated => '存储位置已更新';

  @override
  String get settingsOpenDataFolder => '打开数据目录';

  @override
  String get settingsOpenDataFolderDesc => '打开应用数据文件夹';

  @override
  String get settingsWebDAVSync => 'WebDAV 同步';

  @override
  String get settingsWebDAVNotConfigured => '未配置';

  @override
  String get settingsWebDAVConfigured => '已配置';

  @override
  String get settingsWebDAVServerURL => '服务器地址';

  @override
  String get settingsWebDAVUsername => '用户名';

  @override
  String get settingsWebDAVPassword => '密码';

  @override
  String get settingsWebDAVRemotePath => '远程路径';

  @override
  String get settingsWebDAVTestConnection => '测试连接';

  @override
  String get settingsWebDAVConnectionSuccess => '连接成功';

  @override
  String get settingsWebDAVConnectionFailed => '连接失败';

  @override
  String get settingsWebDAVSyncNow => '立即同步';

  @override
  String get settingsWebDAVAutoSync => '自动同步';

  @override
  String get settingsWebDAVAutoSyncDesc => '编辑后和应用恢复时自动同步';

  @override
  String get settingsWebDAVSyncing => '同步中…';

  @override
  String get settingsWebDAVSyncSuccess => '同步完成';

  @override
  String get settingsWebDAVSyncFailed => '同步失败';

  @override
  String get settingsWebDAVAutoSyncFailed => '自动同步失败';

  @override
  String get settingsWebDAVAutoSyncConflict => '自动同步发现冲突';

  @override
  String get settingsWebDAVLastSuccess => '上次成功同步';

  @override
  String get settingsWebDAVConflictTitle => '同步冲突';

  @override
  String get settingsWebDAVConflictDesc => '以下记录在本地和远端都有修改，请为每条记录选择要保留的版本：';

  @override
  String get settingsWebDAVKeepLocal => '保留本地';

  @override
  String get settingsWebDAVKeepRemote => '保留远端';

  @override
  String get settingsWebDAVConflictApply => '应用';

  @override
  String get settingsWebDAVNextcloud => 'Nextcloud 预设';

  @override
  String settingsWebDAVSyncImageWarnings(int count) {
    return '同步完成，但$count张图片传输失败';
  }

  @override
  String get settingsWebDAVForceUpload => '强制上传';

  @override
  String get settingsWebDAVForceDownload => '强制下载';

  @override
  String get settingsWebDAVForceUploadConfirmTitle => '确认强制上传？';

  @override
  String get settingsWebDAVForceUploadConfirmBody =>
      '将用本地数据和图片覆盖远程内容。上次同步后远程的更改将丢失。';

  @override
  String get settingsWebDAVForceDownloadConfirmTitle => '确认强制下载？';

  @override
  String get settingsWebDAVForceDownloadConfirmBody =>
      '将用远程数据和图片替换本地内容。上次同步后本地的更改将丢失。';

  @override
  String get syncPhaseConnecting => '正在连接…';

  @override
  String syncPhaseDownloadingData(String file, int current, int total) {
    return '正在下载 $file（$current/$total）';
  }

  @override
  String syncPhaseMerging(String file) {
    return '正在合并 $file…';
  }

  @override
  String syncPhaseUploadingData(String file) {
    return '正在上传 $file…';
  }

  @override
  String syncPhaseUploadingImages(int current, int total) {
    return '正在上传图片（$current/$total）';
  }

  @override
  String syncPhaseDownloadingImages(int current, int total) {
    return '正在下载图片（$current/$total）';
  }

  @override
  String get settingsWebDAVCustom => '自定义服务器';

  @override
  String get settingsImportExport => '导入/导出';

  @override
  String get settingsExportJSON => '导出数据';

  @override
  String get settingsExportCSV => '导出 CSV';

  @override
  String get csvExportFinance => '导出财务 CSV';

  @override
  String get csvExportFinanceDesc => '财务交易为纯文本';

  @override
  String get csvExportIntimacy => '导出亲密 CSV';

  @override
  String get csvExportIntimacyDesc => '亲密记录为纯文本';

  @override
  String get csvExportWeight => '导出体重 CSV';

  @override
  String get csvExportWeightDesc => '体重记录为纯文本';

  @override
  String get settingsExportSuccess => '导出成功';

  @override
  String get settingsExportFailed => '导出失败';

  @override
  String get settingsImportSuccess => '导入成功';

  @override
  String get settingsImportFailed => '导入失败';

  @override
  String get settingsImportUnsupportedType =>
      '不支持的文件类型，请选择 .zip、.json 或 .csv 文件。';

  @override
  String get settingsImportConfirm => '此操作将替换所有当前数据。是否继续？';

  @override
  String get settingsExportCSVWarning => 'CSV 数据将以明文导出。是否继续？';

  @override
  String get settingsAbout => '关于';

  @override
  String get settingsAboutTitle => '关于 MyDay!!!!!';

  @override
  String get commonSave => '保存';

  @override
  String get commonDiscard => '舍弃';

  @override
  String get commonDiscardChangesTitle => '舍弃修改？';

  @override
  String get commonDiscardChangesMessage => '当前更改尚未保存，确定要舍弃并关闭吗？';

  @override
  String get commonCancel => '取消';

  @override
  String get commonDelete => '删除';

  @override
  String get commonEdit => '编辑';

  @override
  String get commonAdd => '添加';

  @override
  String get commonDate => '日期';

  @override
  String get commonConfirm => '确认';

  @override
  String get commonYes => '是';

  @override
  String get commonNo => '否';

  @override
  String get commonOk => '好';

  @override
  String get commonClose => '关闭';

  @override
  String get commonName => '名称';

  @override
  String get commonEmojiOptional => '图标（可选）';

  @override
  String get commonOptional => '可选';

  @override
  String commonDeleteConfirm(String item) {
    return '删除$item？';
  }

  @override
  String commonMinutes(int count) {
    return '$count分钟';
  }

  @override
  String get settingsExportSection => '导出';

  @override
  String get settingsImportSection => '导入';

  @override
  String get settingsExportFullBackup => '所有数据的完整备份';

  @override
  String get settingsExportJSONPlaintext => '所有数据将以 ZIP 压缩包导出';

  @override
  String get settingsExportCSVPlaintext => '财务交易为纯文本';

  @override
  String get settingsImportRestore => '从 ZIP 或 JSON 备份恢复';

  @override
  String get settingsImportData => '导入数据';

  @override
  String get csvImportFinance => '导入财务 CSV';

  @override
  String get csvImportFinanceDesc => '从 CSV 合并交易记录（不会覆盖现有数据）';

  @override
  String get csvImportIntimacy => '导入亲密 CSV';

  @override
  String get csvImportIntimacyDesc => '从 CSV 合并记录（不会覆盖现有数据）';

  @override
  String get csvImportConfirm => 'CSV 数据将合并到现有记录中，是否继续？';

  @override
  String csvImportSuccess(int count) {
    return '成功导入 $count 条记录';
  }

  @override
  String get csvImportFailed => 'CSV 导入失败';

  @override
  String get csvImportEmpty => 'CSV 中未找到有效记录';

  @override
  String get csvTemplate => 'CSV 模板';

  @override
  String get csvTemplateFinance => '下载财务模板';

  @override
  String get csvTemplateIntimacy => '下载亲密模板';

  @override
  String get csvTemplateSaved => '模板已保存';

  @override
  String get settingsWebDAVDisconnect => '断开连接';

  @override
  String get settingsWebDAVConfigSaved => '配置已保存';

  @override
  String get settingsWebDAVConfigRemoved => '配置已移除';

  @override
  String get commonDontAskMinutes => '5分钟内不再询问';

  @override
  String get intimacyHideConfirm => '关闭亲密模块不会删除数据，随时可以重新开启。';

  @override
  String get settingsLicense => '许可证 (GPLv3)';

  @override
  String get settingsLicenses => '开源许可证';

  @override
  String get settingsPrivacyPolicy => '隐私政策';

  @override
  String get settingsDesktop => '桌面';

  @override
  String get settingsMinimizeToTray => '最小化到托盘';

  @override
  String get settingsCloseToTray => '关闭到托盘';

  @override
  String get financeBankPresets => '银行预设';

  @override
  String get financeBankSearch => '搜索银行或应用…';

  @override
  String get financeBankNoResults => '未找到匹配的银行';

  @override
  String get financeDataUnreadableTitle => '财务数据无法读取';

  @override
  String get financeDataUnreadableMessage =>
      '财务文件存在，但不是有效数据。已禁用编辑，避免覆盖原文件。请还原备份或替换损坏文件后重试。';

  @override
  String get financeDataRetry => '重试';

  @override
  String get financeDataWriteBlocked => '财务数据无法读取，已阻止保存以保护现有文件。';

  @override
  String get intimacyDataUnreadableTitle => '亲密数据无法读取';

  @override
  String get intimacyDataUnreadableMessage =>
      '亲密文件存在，但不是有效数据。已禁用编辑，避免覆盖原文件。请还原备份或替换损坏文件后重试。';

  @override
  String get intimacyDataRetry => '重试';

  @override
  String get intimacyDataWriteBlocked => '亲密数据无法读取，已阻止保存以保护现有文件。';

  @override
  String get weightDataUnreadableTitle => '体重数据无法读取';

  @override
  String get weightDataUnreadableMessage =>
      '体重文件存在，但不是有效数据。已禁用编辑，避免覆盖原文件。请还原备份或替换损坏文件后重试。';

  @override
  String get weightDataRetry => '重试';

  @override
  String get weightDataWriteBlocked => '体重数据无法读取，已阻止保存以保护现有文件。';

  @override
  String get todoDataUnreadableTitle => '待办数据无法读取';

  @override
  String get todoDataUnreadableMessage =>
      '待办文件存在，但不是有效数据。已禁用编辑，避免覆盖原文件。请还原备份或替换损坏文件后重试。';

  @override
  String get todoDataRetry => '重试';

  @override
  String get todoDataWriteBlocked => '待办数据无法读取，已阻止保存以保护现有文件。';

  @override
  String get financeSubscriptions => '订阅';

  @override
  String get financeSubscription => '订阅';

  @override
  String get financeAddSubscription => '添加订阅';

  @override
  String get financeEditSubscription => '编辑订阅';

  @override
  String get financeStartDate => '开始日期';

  @override
  String get financeTrialDays => '试用天数';

  @override
  String get financeBillingCycle => '付费周期';

  @override
  String get financeBillingCycleMonthly => '按月';

  @override
  String get financeBillingCycleYearly => '按年';

  @override
  String financeEveryXMonths(int count) {
    return '每 $count 个月';
  }

  @override
  String financeEveryXYears(int count) {
    return '每 $count 年';
  }

  @override
  String get financeBillingDay => '扣费日';

  @override
  String get financeBillingMonth => '扣费月份';

  @override
  String get financeMonthlyDue => '月应付';

  @override
  String get financeMonthlyAvg => '月均花费';

  @override
  String get financeYearlyAvg => '年均花费';

  @override
  String get financeNoSubscriptions => '暂无订阅';

  @override
  String get financeActiveSubscriptions => '进行中';

  @override
  String get financeHistoricalSubscriptions => '历史';

  @override
  String get financeCancelSubscription => '取消订阅';

  @override
  String get financeCancelImmediate => '立即取消';

  @override
  String get financeCancelAtExpiry => '到期取消';

  @override
  String get financeNextBilling => '下次扣费';

  @override
  String get financeExpiryDate => '到期日期';

  @override
  String get financeTotalSpent => '累计花费';

  @override
  String get financeImportHistory => '导入历史交易';

  @override
  String get financeImportHistoryDesc => '开始日期在今天之前，是否导入历史交易？';

  @override
  String get financeThisSubscription => '此订阅';

  @override
  String financeCancelledOn(String date) {
    return '已于 $date 取消';
  }

  @override
  String get financeInterval => '间隔';

  @override
  String get financeImage => '图片';

  @override
  String get financePickImage => '选择图片';

  @override
  String get financeChangeImage => '更换';

  @override
  String get financeUpcomingRenewals => '即将续费';

  @override
  String get financeSubscriptionReminder => '订阅提醒';

  @override
  String get financeReminderTime => '通知时间';

  @override
  String get financeReminderEnabled => '提醒即将续费的服务';

  @override
  String financeSubscriptionDueSoon(String name, int days) {
    return '$name 将在 $days 天后续费';
  }

  @override
  String financeSubscriptionDueToday(String name) {
    return '$name 今天续费';
  }

  @override
  String get financeSortBy => '排序';

  @override
  String get financeSortByRenewal => '按续费日期';

  @override
  String get financeSortByName => '按名称';

  @override
  String get financeSortByBank => '按银行 / 应用';

  @override
  String get financeSortCustom => '自定义';

  @override
  String get financeSortReorder => '调整顺序';

  @override
  String get financeSortDone => '完成';

  @override
  String get financeRestoreSubscription => '恢复订阅';

  @override
  String get backupTitle => '备份';

  @override
  String get backupLocalOnlyNote => '恢复点仅保存在本机。WebDAV 只同步当前数据。';

  @override
  String get backupLatest => '最近备份';

  @override
  String get backupFull => '全量备份';

  @override
  String get backupProtection => '恢复前保护点';

  @override
  String backupChangeCount(int count) {
    return '$count 项变更';
  }

  @override
  String get backupUnchanged => '与上次备份相比没有变化';

  @override
  String get backupRestoreWarning => '恢复会暂停自动同步，请核对数据后再开启。';

  @override
  String get replicaTitle => 'WebDAV v2 · 增量同步';

  @override
  String get replicaIntro => '仅同步变更的记录和图片。切换前先检查服务器。';

  @override
  String get replicaConfigure => '请先保存 WebDAV 连接，保留原来的目录路径。';

  @override
  String get replicaStart => '设置新版同步';

  @override
  String get replicaCheck => '检查服务器';

  @override
  String get replicaDisclosure =>
      '将用临时测试文件检查下方目录。确认切换后，本机使用 SQLite，原文件保留。旧版应用看不到新版的修改。服务器能读取同步内容，请使用 HTTPS。';

  @override
  String get replicaLocalSource => '使用本机数据，跳过旧版云端';

  @override
  String get replicaLegacySource => '预览旧版云端数据';

  @override
  String get replicaChoose => '此目录还没有新版资料库。请选择初始数据。若导入旧版云端数据，请先暂停其他旧设备上的编辑。';

  @override
  String get replicaJoin => '加入已有的新版资料库';

  @override
  String get replicaInitialize => '在此创建新版资料库';

  @override
  String get replicaReview => '审阅差异';

  @override
  String get replicaReviewHint =>
      '展开条目可比较内容。加入或导入时默认使用云端版本，请勾选要保留的本机修改。原始文件仍在本机。切换后自动同步默认关闭。';

  @override
  String get replicaActivate => '确认切换至新版同步';

  @override
  String get replicaReady => '本机已使用新版同步。请保持当前服务器、账号和目录。';

  @override
  String get replicaPending => '待同步变更';

  @override
  String get replicaRevision => '云端版本';

  @override
  String get replicaConflicts => '待处理冲突';

  @override
  String get replicaLocal => '本机';

  @override
  String get replicaCloud => '云端';

  @override
  String get replicaAbsent => '无此条目';

  @override
  String get replicaApply => '应用选择';

  @override
  String get replicaPaused =>
      '恢复后已暂停发布。请检查恢复的数据。确认后，下次同步可将修改和删除上传至云端。自动同步将保持关闭。';

  @override
  String get replicaApprove => '允许恢复后同步';

  @override
  String get replicaFailure => '操作未完成。请检查网络和可用空间后重试。';

  @override
  String get replicaAddress =>
      '请检查 WebDAV 地址和目录。使用 Nextcloud 时，请从“文件”设置复制 WebDAV 地址。';

  @override
  String get replicaLocked => '服务器暂时锁定了文件。请等其他上传结束后，在原目录重试。';

  @override
  String get replicaLimited => '服务器正在限制请求频率，请稍等几分钟再试。';

  @override
  String get replicaQuota => '云端空间不足，请检查账号的存储配额后重试。';

  @override
  String get replicaServer => 'WebDAV 请求失败，请检查服务器和代理设置后重试。';

  @override
  String get replicaNetwork => '无法连接服务器，请检查网络、WebDAV 地址和 HTTPS 证书。';

  @override
  String get replicaUnsupported =>
      '服务器未通过并发写入测试。请使用支持排他创建和强 ETag 的 WebDAV 服务器。';

  @override
  String get replicaChanged => '数据已变化或有操作尚未完成。请先完成原有同步或处理冲突，再重新打开设置。';

  @override
  String get replicaDenied => '请检查账号、密码和目录权限。';

  @override
  String get replicaInvalid => '请核对应用目录、数据格式及引用图片。数据校验失败，无法启用。';

  @override
  String get replicaReconnect => '请重新连接原服务器、账号和目录。本机新版数据仍保留。';

  @override
  String get replicaWorking => '正在处理数据…';

  @override
  String get replicaVerify => '正在核对本机数据';

  @override
  String get replicaPublish => '正在上传并核验资料库';

  @override
  String get replicaInstall => '正在切换本机存储';

  @override
  String get replicaRefresh => '刷新预览';

  @override
  String get replicaRecheck => '查看已登记的资料库';

  @override
  String get replicaBusy => '有其他操作正在进行。此页已保留预览和选择，等操作完成后再确认。';

  @override
  String get replicaLegacyConflict => '旧版同步还有未处理的冲突。请关闭向导，点「立即同步」，逐项检查冲突。';

  @override
  String get replicaLegacyUncertain =>
      '旧版有一次上传结果尚未确认。请关闭向导，用原账号和目录执行「立即同步」来核对。';

  @override
  String get replicaLocalChanged => '预览后本机数据有变化。请刷新预览，重新核对后再确认。';

  @override
  String get replicaRemoteChanged => '云端资料库已变化。请重新检查原目录，核对最新版本。';

  @override
  String get replicaLegacyBusy => '旧版云端目录仍有同步锁。请等旧设备同步完成后重新预览。';

  @override
  String get replicaLegacyEmpty => '这里没有旧版云端数据。请核对目录，或在确认本机数据完整后选择使用本机数据。';

  @override
  String get replicaReconcile => '服务器可能已登记资料库。请保留原目录，重新检查后加入已有资料库。';

  @override
  String get replicaLocalReview =>
      '确认后会将这些记录和图片上传到上方目录，本机切换到 SQLite。原文件会保留，自动同步默认关闭。';

  @override
  String get replicaSource => '选择初始数据';

  @override
  String get backupIncrementalFailed => '增量备份失败。可先关闭「增量备份」并创建全量备份，再核对记录和引用图片。';

  @override
  String get replicaImages => '图片';

  @override
  String get syncPending => '本机修改待同步';

  @override
  String get syncUncertain => '上传结果尚未确认，下次同步会先核对云端。';

  @override
  String get syncRetry => '下次重试';

  @override
  String get backupActionFailed => '操作未完成，请检查存储空间后重试。';

  @override
  String get backupSettings => '设置';

  @override
  String get backupAutoDaily => '自动备份';

  @override
  String get backupAutoDailyDesc => '每天自动创建一次备份';

  @override
  String get backupRetention => '保留期限';

  @override
  String get backupRetentionForever => '永久保留';

  @override
  String backupRetentionDays(int count) {
    return '$count 天';
  }

  @override
  String get backupManual => '手动备份';

  @override
  String get backupCreateNow => '创建备份';

  @override
  String backupHistory(int count) {
    return '历史记录 ($count)';
  }

  @override
  String get backupEmpty => '暂无备份';

  @override
  String get backupCreated => '备份已创建';

  @override
  String get backupFailed => '备份失败';

  @override
  String get backupRestore => '还原';

  @override
  String get backupRestoreConfirmTitle => '确认还原';

  @override
  String get backupRestoreConfirmDesc => '这将使用备份覆盖所选数据，是否继续？';

  @override
  String get backupRestoreSelectModules => '选择要还原的模块';

  @override
  String get backupRestoreAll => '全选';

  @override
  String get backupRestoreSuccess => '备份已还原';

  @override
  String get backupRestoreFailed => '还原失败';

  @override
  String backupRestoreMissingImages(int count) {
    return '已还原，但备份图片存储中缺少 $count 张图片';
  }

  @override
  String get backupDeleteConfirmTitle => '删除备份';

  @override
  String get backupDeleteConfirmDesc => '该备份将被永久删除，此操作无法撤销。';

  @override
  String get backupModuleTodo => '待办事项';

  @override
  String get backupModuleFinance => '财务';

  @override
  String get backupModuleRates => '汇率';

  @override
  String get backupModuleIntimacy => '亲密';

  @override
  String get backupModuleWeight => '体重';

  @override
  String get backupSubtitle => '本机备份与恢复点';

  @override
  String get backupIncremental => '增量备份';

  @override
  String get backupIncrementalHelp =>
      '保存变更和引用的图片。请完整保留 timeline-v3 文件夹，旧版应用无法读取这些恢复点。';

  @override
  String get backupCorrupt => '已损坏';

  @override
  String get backupRestoredSyncDisabled => '备份已还原。为保护还原的数据，已停用自动同步。';

  @override
  String get backupForceUploadPrompt =>
      '现在将还原的数据上传到 WebDAV 吗？远程数据将被还原后的本地数据覆盖。';

  @override
  String get backupForceUploadSkip => '暂不';

  @override
  String get backupForceUploadDone => '强制上传完成';

  @override
  String get backupForceUploadFailed => '强制上传失败';

  @override
  String intimacyRecordCount(int count) {
    return '$count 条记录';
  }

  @override
  String get weightTitle => '体重';

  @override
  String get weightSetHeight => '设置身高';

  @override
  String get weightNoRecords => '暂无体重记录';

  @override
  String get weightAddRecord => '添加记录';

  @override
  String get weightEditRecord => '编辑记录';

  @override
  String get weightKg => '体重（kg）';

  @override
  String get weightHeightCm => '身高（cm）';

  @override
  String get weightMeasurements => '三围';

  @override
  String get weightBust => '胸围';

  @override
  String get weightWaist => '腰围';

  @override
  String get weightHip => '臀围';

  @override
  String get weightMeasurementTrend => '三围趋势';

  @override
  String get weightWaistHipRatio => '腰臀比';

  @override
  String get weightNote => '备注';

  @override
  String get weightNoteHint => '可选备注';

  @override
  String get weightChart => '趋势';

  @override
  String get weightAll => '全部';

  @override
  String get weightHistory => '历史';

  @override
  String get weightShowAll => '查看全部记录';

  @override
  String get weightDays => '天';

  @override
  String get weightDaysAgo => '天前';

  @override
  String get weightWeeksAgo => '周前';

  @override
  String get weightToday => '今天';

  @override
  String get weightYesterday => '昨天';

  @override
  String get weightRecent => '近期';

  @override
  String get weightExportCsv => '导出CSV';

  @override
  String get weightExportCsvSuccess => '体重数据导出成功';

  @override
  String get weightExportCsvEmpty => '没有体重记录可导出';

  @override
  String get csvImportWeight => '导入体重 CSV';

  @override
  String get csvImportWeightDesc => '从 CSV 合并体重记录（日期、时间、体重，可选三围）';

  @override
  String get csvTemplateWeight => '下载体重模板';

  @override
  String get financeSubscriptionPresets => '快速填入';

  @override
  String get intimacyPurchaseLink => '购买链接';

  @override
  String get intimacyPrice => '价格';

  @override
  String get intimacyTotalCost => '总成本';

  @override
  String get intimacyDailyCost => '日均成本';

  @override
  String get intimacyCostTrend => '成本趋势';

  @override
  String get intimacyCostHistory => '历史';

  @override
  String get intimacyCostProjection => '预测';

  @override
  String get intimacyToyCosts => '玩具成本';

  @override
  String get intimacyActiveCost => '在役成本';

  @override
  String get intimacyRetiredCostFinalized => '退役玩具的成本已经确定，因此不显示未来趋势。';

  @override
  String get intimacyPositions => '体位';

  @override
  String get intimacyAddPosition => '添加体位';

  @override
  String get intimacyEditPosition => '编辑体位';

  @override
  String get intimacyNoPositions => '暂无体位';

  @override
  String get intimacyImportDefaults => '导入默认';

  @override
  String get intimacyTrend => '趋势';

  @override
  String get intimacyFrequency => '频率';

  @override
  String get intimacyChartNoData => '数据不足';

  @override
  String get weightTrend => '趋势';

  @override
  String get weightRaw => '实际';

  @override
  String get weightReminder => '体重提醒';

  @override
  String get weightReminderNone => '不提醒';

  @override
  String get weightReminderOnce => '每天一次';

  @override
  String get weightReminderTwice => '每天两次（早晚）';

  @override
  String get weightReminderMorning => '早晨';

  @override
  String get weightReminderEvening => '晚间';

  @override
  String get weightReminderSkipWindow => '已有记录则跳过';

  @override
  String weightReminderSkipWindowValue(String hours) {
    return '提醒前 $hours 小时内';
  }

  @override
  String get weightReminderSkipWindowHours => '提醒前小时数';

  @override
  String get commonChange => '更换';

  @override
  String get commonPickImage => '选择图片';

  @override
  String get commonRemoveIcon => '移除图标';

  @override
  String get commonPickIcon => '选择图标';

  @override
  String get commonNoData => '暂无数据';

  @override
  String commonWeekGroup(int year, int week, String range) {
    return '$year 第$week周（$range）';
  }

  @override
  String get todoDailyReminders => '每日提醒';

  @override
  String get todoRemindReviewHint => '提醒查看今天的待办事项';

  @override
  String get todoRemindUndoneHint => '提醒未完成的任务';

  @override
  String get todoTapReturnToday => '点击返回今天';

  @override
  String get todoCalendar => '日历';

  @override
  String get todoWeekMon => '周一';

  @override
  String get todoWeekTue => '周二';

  @override
  String get todoWeekWed => '周三';

  @override
  String get todoWeekThu => '周四';

  @override
  String get todoWeekFri => '周五';

  @override
  String get todoWeekSat => '周六';

  @override
  String get todoWeekSun => '周日';

  @override
  String get todoCalendarSomeDaily => '部分完成';

  @override
  String get todoCalendarAllDaily => '日常全完成';

  @override
  String get todoCalendarAllDone => '全部完成';

  @override
  String get todoCalendarScheduledTodo => '计划待办';

  @override
  String get todoDailyScore => '本日评分';

  @override
  String get todoDailyScoreHint => '为这一天整体打分，范围 -5 到 5，默认 0。';

  @override
  String get todoScoreTrend => '每日评分趋势';

  @override
  String get todoJoyfulDays => '欢喜日列表';

  @override
  String get todoSufferingDays => '受难日列表';

  @override
  String get todoNoJoyfulDays => '本月暂无欢喜日。';

  @override
  String get todoNoSufferingDays => '本月暂无受难日。';

  @override
  String get todoWhatNeedsDone => '需要做什么？';

  @override
  String todoReminderAt(String time) {
    return '提醒：$time';
  }

  @override
  String get todoAddReminder => '添加提醒（可选）';

  @override
  String todoScheduledAt(String date) {
    return '计划：$date';
  }

  @override
  String get todoSetScheduledDate => '设定计划日期';

  @override
  String get todoSetStartDate => '设定开始日期';

  @override
  String todoCompletedAt(String date) {
    return '完成：$date';
  }

  @override
  String get todoSetCompletedDate => '设定完成日期';

  @override
  String get todoSortBy => '排序';

  @override
  String get todoSortByAdded => '按添加时间';

  @override
  String get todoSortByDueDate => '按截止日期';

  @override
  String get todoSortByName => '按名称';

  @override
  String get todoSortCustom => '自定义';

  @override
  String get weightUnitKg => 'kg';

  @override
  String weightValueKg(String value) {
    return '$value kg';
  }

  @override
  String get positionMissionary => '传教士式';

  @override
  String get positionCowgirl => '骑乘式';

  @override
  String get positionDoggyStyle => '后入式';

  @override
  String get positionReverseCowgirl => '反骑乘式';

  @override
  String get positionSpooning => '侧入式';

  @override
  String get positionStanding => '站立式';

  @override
  String get position69 => '69式';

  @override
  String get positionLotus => '莲花式';

  @override
  String get positionProneBone => '趴伏式';

  @override
  String get notifTodoMorning => '早上好！是时候查看和更新您的待办事项了 📝';

  @override
  String get notifTodoCompletion => '别忘了完成今天剩余的任务！';

  @override
  String notifTodoUncompleted(int count) {
    return '今天还有 $count 项任务未完成！';
  }

  @override
  String get notifWeightReminder => '该记录体重了！⚖️';

  @override
  String notifUpcomingRenewals(String list) {
    return '即将续费：$list';
  }

  @override
  String notifSubscriptionToday(String name) {
    return '$name（今天）';
  }

  @override
  String notifSubscriptionDays(String name, int days) {
    return '$name（$days天后）';
  }

  @override
  String get trayShow => '显示';

  @override
  String get trayQuit => '退出';

  @override
  String get filePickerExportLocation => '选择导出位置';

  @override
  String get filePickerBackupFile => '选择备份文件';

  @override
  String get filePickerCsvFile => '选择 CSV 文件';

  @override
  String get filePickerSaveTemplate => '保存模板到';

  @override
  String get financeBalance => '余额';

  @override
  String get financeEditAccount => '编辑账户';

  @override
  String get financeNewAccount => '新建账户';

  @override
  String get financeAccountTypeFund => '储蓄';

  @override
  String get financeAccountTypeCredit => '信用';

  @override
  String get financeAccountTypeRecharge => '充值';

  @override
  String get financeAccountTypeFinancial => '理财';

  @override
  String get financeAccountName => '账户名称';

  @override
  String get financeBankApp => '银行 / 应用';

  @override
  String get financeBankAppHint => '例如工行、支付宝';

  @override
  String get financeCardNumber => '卡号（可选）';

  @override
  String get financeCardNumberHint => '后四位';

  @override
  String get financeFeeWaiverConditions => '免月管理费条件';

  @override
  String get financeFeeWaiverConditionsHint => '可选记录银行免收月管理费的条件。';

  @override
  String get financeFeeWaiverMinimumBalance => '最低余额';

  @override
  String get financeFeeWaiverMinimumBalanceHint => '例如 1500';

  @override
  String get financeFeeWaiverMonthlyDeposit => '每月转入额';

  @override
  String get financeFeeWaiverMonthlyDepositHint => '例如 500';

  @override
  String get financeFeeWaiverSeparator => ' 或 ';

  @override
  String get financeIcon => '图标';

  @override
  String get financeForceBalance => '强制余额';

  @override
  String get financeCurrentBalance => '当前余额';

  @override
  String get financeCurrentBalanceHint => '留空则根据交易计算';

  @override
  String get financeAsOfToday => '截止今天';

  @override
  String get financeBalanceEffectiveDate => '余额生效日期';

  @override
  String get financeFetchIcon => '获取图标';

  @override
  String get financeAccountsCategories => '账户与分类';

  @override
  String get financeEditRate => '编辑汇率';

  @override
  String get financeNewRate => '新建汇率';

  @override
  String get financeFrom => '从';

  @override
  String get financeTo => '到';

  @override
  String get financeRate => '汇率';

  @override
  String financeRateHint(String from, String to) {
    return '1 $from = ? $to';
  }

  @override
  String get financeNoRates => '未配置汇率';

  @override
  String get financeNoExpenseData => '该时段无支出数据';

  @override
  String get financeUncategorized => '未分类';

  @override
  String get financeTotal => '合计';

  @override
  String get financeSelectDateRange => '选择日期范围';

  @override
  String get financeNoTransactionData => '该时段无交易数据';

  @override
  String financeReceivedAmount(String currency) {
    return '到账金额 ($currency)';
  }

  @override
  String get financeReceivedAmountHelper => '目标账户币种的到账金额';

  @override
  String get financeNoteHint => '这笔钱用于？';

  @override
  String get financeFromAccount => '转出账户';

  @override
  String get financeToAccount => '转入账户';

  @override
  String get financeThisAccount => '此账户';

  @override
  String get commonThisRecord => '此记录';

  @override
  String get financeBalanceAdjustment => '余额调整';

  @override
  String get financeCatCreditCardPayment => '还信用卡';

  @override
  String get financeCatFixedDeposit => '定存到期';

  @override
  String get financeCatInternalTransfer => '内部转账';

  @override
  String get financeCatLoanRepayment => '还贷';

  @override
  String get financeCatInvestmentTransfer => '投资转入';

  @override
  String get financeCatReimburse => '报销';

  @override
  String get settingsAutoStart => '开机自启动';

  @override
  String get settingsApiEnabled => '本地 API 服务器';

  @override
  String get settingsApiServer => 'API 服务器设置';

  @override
  String settingsApiRunning(int port) {
    return '运行中，端口 $port';
  }

  @override
  String get settingsApiStopped => '已停止';

  @override
  String get settingsApiNeedCredentials => '监听非 localhost 时需设置用户名和密码';

  @override
  String settingsApiRestarted(int port) {
    return 'API 服务器已重启，端口 $port';
  }

  @override
  String get settingsApiListenAddress => '监听地址';

  @override
  String get settingsApiPort => '端口';

  @override
  String get settingsApiUsername => '用户名';

  @override
  String get settingsApiPassword => '密码';

  @override
  String get todoRecurrence => '重复';

  @override
  String get todoRecurrenceNone => '无';

  @override
  String todoRecurrenceEveryNDays(int n) {
    return '每隔 $n 天';
  }

  @override
  String todoRecurrenceMonthlyOnDay(int n) {
    return '每月 $n 日';
  }

  @override
  String todoRecurrenceYearlyOnDate(int month, int day) {
    return '每年 $month/$day';
  }

  @override
  String get todoNextOccurrence => '安排下次任务';

  @override
  String get intimacyActivePartners => '现役伴侣';

  @override
  String get intimacyPastPartners => '已分手伴侣';

  @override
  String get intimacyActiveToys => '现役玩具';

  @override
  String get intimacyRetiredToys => '退役玩具';

  @override
  String get intimacySortByRelationshipDate => '按交往时间';

  @override
  String get intimacySortByPurchaseDate => '按购买时间';

  @override
  String get intimacySortByUseCount => '按使用次数';

  @override
  String get listColumns => '列数';

  @override
  String get listColumnsAuto => '自动';

  @override
  String listColumnsCount(int count) {
    return '$count 列';
  }

  @override
  String get settingsSelectItem => '从左侧列表中选择一项';

  @override
  String get aiSectionTitle => '端侧 AI';

  @override
  String get aiUseOnDevice => '使用端侧 AI';

  @override
  String get aiUseOnDeviceDesc =>
      '默认关闭。借助本设备内置的模型，在待办、财务、体重和性生活页面写出简短的总结与建议。任何内容都不会离开本设备，结果也只保存在本设备上。';

  @override
  String get aiNotSupportedHere => '此平台不支持端侧 AI。';

  @override
  String get aiStatusAvailable => '可以使用';

  @override
  String get aiStatusUnavailable => '本设备不支持';

  @override
  String get aiStatusUnreachable => '无法访问端侧模型';

  @override
  String get aiStatusUnknown => '设备返回了本版本无法识别的状态';

  @override
  String get aiStatusDownloadable => '需要下载一次';

  @override
  String get aiStatusDownloading => '正在准备模型…';

  @override
  String get aiStatusNotEnabled => 'Apple Intelligence 已关闭';

  @override
  String get aiStatusUnsupportedApple =>
      '需要支持 Apple Intelligence 的 iOS 26 或 macOS 26';

  @override
  String get aiTurnOnAppleIntelligence =>
      '请在系统设置中开启 Apple Intelligence，然后重新检查。';

  @override
  String get aiCheckAgain => '重新检查';

  @override
  String get aiDownload => '下载';

  @override
  String aiDownloadedBytes(String megabytes) {
    return '已下载 $megabytes MB';
  }

  @override
  String get aiDownloadNote => '模型由 Android 下载，不是本应用，并且只在你点「下载」时才开始。';

  @override
  String get aiPreferFast => '使用更快的模型';

  @override
  String get aiPreferFastBody => '回答来得更快，通常也更简短。';

  @override
  String get aiModelStorageNote => '模型属于 Android，与使用它的其他应用共用，因此无法在这里删除。';

  @override
  String get aiModelAppleNote => '模型属于 Apple Intelligence，由系统管理。';

  @override
  String get aiTechnicalDetails => '技术详情';

  @override
  String aiCoreVersion(String version) {
    return 'AICore $version';
  }

  @override
  String get aiCoreMissing => '本设备未安装 AICore。';

  @override
  String get aiGeneratedLabel => '在本设备上生成——可能有误';

  @override
  String get aiClearInsights => '清除已生成的洞察';

  @override
  String get aiClearInsightsBody => '它们只保存在本设备上，下次打开页面时会重新生成。';

  @override
  String get aiClearInsightsDone => '已清除生成的洞察';

  @override
  String get aiInsightTitle => 'AI 洞察';

  @override
  String get aiRegenerate => '重新生成';

  @override
  String get aiGenerating => '正在思考…';

  @override
  String aiGeneratedAt(String time) {
    return '生成于 $time';
  }

  @override
  String get aiInsightFailed => '模型这次没能给出回答。';

  @override
  String get aiInsightSkipped => '模型拒绝对这些数据发表意见。';

  @override
  String get aiQuotaHint => '本设备今天的模型使用次数已达上限，请明天再试。';

  @override
  String get aiForegroundHint => '模型工作时请保持应用在前台。';

  @override
  String get aiLanguageUnsupported => '端侧模型无法使用这种语言写作。';

  @override
  String get aiOpenSettings => '设置';

  @override
  String get aiFinanceFlow => '收入与支出';

  @override
  String get aiFinanceSubscriptions => '订阅';

  @override
  String get aiTodoMorning => '今日计划';

  @override
  String get aiTodoAfternoon => '今日进展';

  @override
  String get aiTodoEvening => '今日回顾与明日建议';

  @override
  String get aiIntimacyTrend => '趋势';

  @override
  String get aiIntimacyBody => '身体状况';

  @override
  String get aiIntimacyPartners => '伴侣与玩具';

  @override
  String get aiWeightTrend => '趋势';

  @override
  String get aiWeightBody => '身体状况';

  @override
  String get aiEstimateDisclaimer => '周期信息是统计估算，不是医疗建议。';

  @override
  String get settingsUiStyle => '界面风格';

  @override
  String get settingsUiStyleDesc =>
      'Expressive 使用更圆润的形状、更粗的标题和悬浮导航栏。Material 3 为标准外观，使用通栏导航栏。';

  @override
  String get settingsUiStyleMaterial3 => 'Material 3';

  @override
  String get settingsUiStyleExpressive => 'Expressive';

  @override
  String get settingsNavPlacement => '导航栏位置';

  @override
  String get settingsNavPlacementDesc =>
      '全部放在底部；宽屏（折叠屏展开、平板、桌面）时放在侧边；或全部放在侧边（手机上不推荐）。';

  @override
  String get settingsNavPlacementBottom => '全部底部';

  @override
  String get settingsNavPlacementSideOnWide => '宽屏侧边';

  @override
  String get settingsNavPlacementSide => '全部侧边';

  @override
  String get settingsRailSide => '侧边导航栏位置';

  @override
  String get settingsRailSideDesc => '侧边导航栏显示在窗口的哪一侧。';

  @override
  String get settingsRailSideLeft => '左侧';

  @override
  String get settingsRailSideRight => '右侧';

  @override
  String get backupModuleProfile => '个人资料';

  @override
  String get profileTitle => '个人资料';

  @override
  String get profileName => '名称';

  @override
  String get profileNamePlaceholder => '设置你的名称';

  @override
  String get profileEditHint => '名称和头像会在你的设备间同步';

  @override
  String get profileChangeAvatar => '选择头像';

  @override
  String get profileRemoveAvatar => '移除';

  @override
  String get profileAvatarError => '无法使用此图片';

  @override
  String get profileOpenSettings => '个人资料与设置';

  @override
  String get profileAdjustAvatar => '调整头像';

  @override
  String get profileAvatarRotate => '旋转';

  @override
  String get profileAvatarReset => '重置';

  @override
  String get profileAvatarEditorHint => '拖动以移动，双指缩放或滚动鼠标滚轮以缩放。';

  @override
  String get aiGpuTitle => '本地模型使用 GPU';

  @override
  String get aiGpuDescription => '在支持的设备上更快。如果 GPU 无法加载或运行模型，会自动改用 CPU，并记住这一点。';

  @override
  String get aiGpuUnavailable => '此设备没有经过验证的 GPU 支持，本地模型在 CPU 上运行。';

  @override
  String get aiDiagnosticsCopy => '复制';

  @override
  String get aiDiagnosticsCopied => '已复制技术详情';

  @override
  String get aiDiagnosticsNotIncluded => '此版本未包含';

  @override
  String get aiCustomModelAdd => '添加自定义模型';

  @override
  String get aiCustomModelRepository => 'Hugging Face 仓库';

  @override
  String get aiCustomModelRepositoryHint => 'owner/name 或 huggingface.co 链接';

  @override
  String get aiCustomModelList => '列出文件';

  @override
  String get aiCustomModelNoFiles => '这个仓库没有 GGUF 文件。';

  @override
  String get aiCustomModelSplit => '分成多个文件——不支持';

  @override
  String aiCustomModelListFailed(String reason) {
    return '无法列出这个仓库（$reason）';
  }

  @override
  String get aiCustomModelWarningTitle => '未经验证的模型';

  @override
  String get aiCustomModelWarningBody =>
      '这个模型没有在本应用中测试过。它可能无法加载、运行缓慢或内存不足，回答也可能质量差或出错。';

  @override
  String aiCustomModelArchSupported(String architecture) {
    return '架构：$architecture——内置 llama.cpp 支持';
  }

  @override
  String aiCustomModelArchUnsupported(String architecture) {
    return '架构：$architecture——内置 llama.cpp 不支持，很可能无法加载';
  }

  @override
  String get aiCustomModelArchUnknown => '架构：未知——无法读取文件头';

  @override
  String aiCustomModelStorage(String size) {
    return '需要约 $size 存储空间，运行时也需要差不多同样多的可用内存';
  }

  @override
  String aiCustomModelLicense(String license) {
    return '许可证：$license。遵守许可证由你自行负责。';
  }

  @override
  String get aiCustomModelLicenseUnknown => '许可证：未注明。请自行确认。';

  @override
  String get aiCustomModelAccept => '我了解这个模型不受支持';

  @override
  String get aiCustomModelBadge => '未验证';

  @override
  String get aiCustomModelRemove => '从列表中移除';

  @override
  String get aiModelRename => '重命名';

  @override
  String get aiModelAliasHint => '留空则使用自动生成的名称';

  @override
  String get aiModelSave => '保存';

  @override
  String get hwOpenToUpdate => '打开 MyDay 以更新';

  @override
  String get hwNoRecords => '还没有记录';

  @override
  String hwTodayAt(String time) {
    return '今天 $time';
  }

  @override
  String hwDaysAgo(String count) {
    return '$count 天前';
  }

  @override
  String get hwTodoNew => '新建';

  @override
  String hwTodoLeft(String count) {
    return '还剩 $count 项';
  }

  @override
  String hwTodoProgress(String done, String total) {
    return '已完成 $done/$total';
  }

  @override
  String get hwTodoTomorrow => '明天';

  @override
  String get hwTodoOverdue => '逾期';

  @override
  String get hwTodoAllDone => '全部完成';

  @override
  String get hwTodoNothing => '今天没有安排';

  @override
  String get hwTodoScore => '今日评分';

  @override
  String get hwWeightTitle => '体重';

  @override
  String get hwWeightLog => '记录';

  @override
  String get hwWeight30Days => '30 天';

  @override
  String get hwWeightNotLogged => '今天还没记录';

  @override
  String get hwFinanceAdd => '记一笔';

  @override
  String get hwFinanceExpense => '本月支出';

  @override
  String get hwFinanceIncome => '收入';

  @override
  String get hwFinanceNet => '结余';

  @override
  String get hwFinanceTop => '最大支出';

  @override
  String hwFinanceBillsSoon(String count) {
    return '$count 笔订阅即将扣费';
  }

  @override
  String get hwFinanceNoBills => '本周没有扣费';

  @override
  String get hwFinanceUncategorized => '未分类';

  @override
  String get hwPrivateTitle => '私密';

  @override
  String get hwPrivateAdd => '记录';

  @override
  String get hwPrivateDaysAgo => '天前';

  @override
  String get hwPrivateToday => '今天';

  @override
  String hwPrivateMonth(String count) {
    return '本月 $count 次';
  }

  @override
  String hwPrivateAvg(String minutes) {
    return '平均 $minutes 分钟';
  }

  @override
  String hwPrivateCycleIn(String count) {
    return '周期预计 $count 天后';
  }

  @override
  String get hwPrivateCycleToday => '周期预计今天开始';

  @override
  String get hwTimerTitle => '计时器';

  @override
  String get hwTimerRunning => '进行中';

  @override
  String get hwTimerPaused => '已暂停';

  @override
  String hwTimerCount(String count) {
    return '次数 $count';
  }

  @override
  String get hwTimerStart => '开始';

  @override
  String get hwTimerResume => '继续';

  @override
  String get hwTimerPause => '暂停';

  @override
  String get hwTimerFinish => '结束';

  @override
  String hwTimerLast(String ago, String minutes) {
    return '上次 $ago · $minutes 分钟';
  }

  @override
  String hwTimerLastToday(String minutes) {
    return '上次 今天 · $minutes 分钟';
  }

  @override
  String get hwTimerIdle => '未在计时';

  @override
  String get homeWidgetsTitle => '桌面小组件';

  @override
  String get homeWidgetsSubtitle => '每个小组件的字号和隐私';

  @override
  String get homeWidgetsHint =>
      '在桌面的小组件选择器中添加小组件。复选框和计时器按钮在 Android 及 iOS 17 以上可用；点按会在 MyDay 下次运行时保存。';

  @override
  String get homeWidgetKindTodo => '待办';

  @override
  String get homeWidgetKindWeight => '体重';

  @override
  String get homeWidgetKindFinance => '财务';

  @override
  String get homeWidgetKindPrivate => '私密记录';

  @override
  String get homeWidgetKindTimer => '计时器';

  @override
  String get homeWidgetTextSize => '字号';

  @override
  String get homeWidgetPrivacy => '隐私';

  @override
  String get homeWidgetPrivacyShow => '显示';

  @override
  String get homeWidgetPrivacyMask => '隐藏数值';

  @override
  String get homeWidgetPrivacyIcon => '只显示图标';

  @override
  String get homeWidgetPrivacyNote => '在 iOS 上，设备锁定时数值也会被隐藏。';
}

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');

  @override
  String get aiLocalPrivacyPolicy =>
      '本機 AI 模型：您可以主動從 Hugging Face 下載 Qwen3.5 0.8B/2B 或 Gemma 4 E2B（4 位元），也可以在確認警告後從 Hugging Face 儲存庫選擇一個 GGUF 模型。列出儲存庫、讀取檔案開頭和下載時，Hugging Face 會得知您的 IP 位址，但不會收到應用程式記錄。檔案依固定到儲存庫提交的 SHA-256 驗證，僅保留在本裝置，不進入同步、備份或 ZIP 匯出。推論在本裝置的處理器上執行，只有您開啟時才使用 GPU，不會把提示傳送到伺服器。刪除檔案不影響已產生的內容。模型從不自動下載。';

  @override
  String get webdavPrivacyTitle => 'WebDAV 隱私提醒';

  @override
  String get webdavPrivacyIntro => '啟用同步前，請了解將傳送的資料。';

  @override
  String get webdavPrivacyData => '同步的資料';

  @override
  String get webdavPrivacyOptional => '引用的圖片';

  @override
  String get webdavPrivacyDestination => '您設定的伺服器';

  @override
  String get webdavPrivacyEncryption => '伺服器上的儲存';

  @override
  String get webdavPrivacyTransport => '連線安全';

  @override
  String get webdavPrivacyHttps => 'HTTPS 加密傳輸中的資料，但伺服器管理員仍可讀取儲存的資料。';

  @override
  String get webdavPrivacyHttp => 'HTTP 不加密連線，資料和憑證可能洩漏；僅使用私人網路不代表已加密。';

  @override
  String get webdavPrivacyNoThirdParties => '同步僅向您設定的 WebDAV 伺服器傳送資料。';

  @override
  String get webdavPrivacyConfirm => '我已了解，繼續';

  @override
  String get webdavPrivacyInventory => '任務、財務、親密記錄、體重記錄、匯率和個人資料';

  @override
  String get webdavPrivacyImages => '引用的照片與個人頭像';

  @override
  String get webdavPrivacyPlaintext => 'JSON 記錄和圖片沒有應用層加密。伺服器存取權限決定誰能讀取它們。';

  @override
  String get webdavPrivacyPaused => '同步已暫停，請在本裝置上檢視並確認隱私提醒。';

  @override
  String get webdavPrivacyReview => '檢視提醒';

  @override
  String get aiSourceTitle => 'AI 來源與模型';

  @override
  String get aiSourceAuto => '自動（系統 AI）';

  @override
  String get aiSourceSystem => '系統 AI';

  @override
  String get aiSourceNeedsPreparation => '使用前請準備模型';

  @override
  String get aiLocalModels => '本機模型';

  @override
  String get aiModelInstalled => '已安裝';

  @override
  String get aiModelDownloading => '正在下載';

  @override
  String get aiModelVerifying => '正在驗證';

  @override
  String get aiModelFailed => '模型操作失敗。請檢查儲存空間和連線後重試。';

  @override
  String get aiModelNotInstalled => '未安裝';

  @override
  String get aiModelVerify => '驗證';

  @override
  String get aiModelRemove => '移除模型檔案';

  @override
  String get aiModelRemoveBody => '僅移除已下載的模型檔案，模型記錄和生成歷史會保留。';

  @override
  String get aiSourceClearBody => 'AI 來源已變更。是否清除之前來源生成的內容？選擇保留會保留現有內容。';

  @override
  String get aiSourceKeep => '保留現有內容';

  @override
  String get aiActionCancel => '取消';

  @override
  String get appTitle => 'MyDay!!!!!';

  @override
  String get navTodo => '待辦';

  @override
  String get navFinance => '財務';

  @override
  String get navWeight => '體重';

  @override
  String get navIntimacy => '親密';

  @override
  String get navSettings => '設定';

  @override
  String get todoSectionDaily => '每日';

  @override
  String get todoSectionRoutine => '日常';

  @override
  String get todoSectionWork => '工作';

  @override
  String get todoAddTask => '新增任務';

  @override
  String get todoEditTask => '編輯任務';

  @override
  String get todoTitle => '標題';

  @override
  String get todoNote => '備註';

  @override
  String get todoNoteHint => '新增選填備註';

  @override
  String get todoSubtasks => '子任務';

  @override
  String get todoAddSubtask => '新增子任務';

  @override
  String get todoReminderTime => '提醒時間';

  @override
  String get todoNoTasks => '暫無任務';

  @override
  String get todoType => '類型';

  @override
  String get todoEmoji => '圖示';

  @override
  String get todoDailyTask => '每日';

  @override
  String get todoRoutineTask => '日常一次';

  @override
  String get todoWorkTask => '工作一次';

  @override
  String todoCreatedDate(String date) {
    return '建立日期：$date';
  }

  @override
  String todoStartDate(String date) {
    return '開始日期：$date';
  }

  @override
  String todoDeletedDate(String date) {
    return '刪除日期：$date';
  }

  @override
  String get todoPermanentDelete => '徹底刪除';

  @override
  String get todoPermanentDeleteConfirm => '這將永久刪除此任務及其所有歷史記錄。是否繼續？';

  @override
  String get todoMorningReminder => '晨間計畫提醒';

  @override
  String get todoCompletionReminder => '完成檢查提醒';

  @override
  String get todoSetReminder => '設定提醒';

  @override
  String get todoClearReminder => '清除';

  @override
  String todoReminderSet(String time) {
    return '提醒已設定：$time';
  }

  @override
  String get todoCompleted => '已完成';

  @override
  String get todoDueDate => '截止日期';

  @override
  String get todoSetDueDate => '設定截止日期（可選）';

  @override
  String get todoCustomEmoji => '自訂圖示';

  @override
  String get todoCustomEmojiHint => '輸入一個 emoji';

  @override
  String get todoSuggestedIcons => '建議圖示';

  @override
  String get todoEditSubtask => '編輯子任務';

  @override
  String todoSubtasksProgress(int done, int total) {
    return '子任務：$done/$total';
  }

  @override
  String todoTaskDue(String date) {
    return '截止：$date';
  }

  @override
  String todoTaskNote(String note) {
    return '備註：$note';
  }

  @override
  String get todoThisTask => '此任務';

  @override
  String get financeTitle => '財務';

  @override
  String get financeMonthlyExpense => '月度支出';

  @override
  String get financeTotalAssets => '總資產';

  @override
  String financeMissingRateWarning(String pairs) {
    return '缺少匯率:$pairs(按 1:1 換算)';
  }

  @override
  String get financeAccounts => '帳戶';

  @override
  String get financeCategories => '分類';

  @override
  String get financeTrends => '趨勢';

  @override
  String get financeAnalysis => '分析';

  @override
  String get financeExchangeRates => '匯率';

  @override
  String get financeRefreshRates => '刷新匯率';

  @override
  String get financeAddTransaction => '新增交易';

  @override
  String get financeEditTransaction => '編輯交易';

  @override
  String get financeExpense => '支出';

  @override
  String get financeIncome => '收入';

  @override
  String get financeTransfer => '轉帳';

  @override
  String get financeAmount => '金額';

  @override
  String get financeNote => '備註';

  @override
  String get financeCategory => '分類';

  @override
  String get financeAccount => '帳戶';

  @override
  String get financeAccountPickerSettings => '流水帳戶列表';

  @override
  String get financeAccountPickerGroupByType => '依帳戶類型分組';

  @override
  String get financeAccountPickerCustomOrder => '自訂帳戶順序';

  @override
  String get financeAccountPickerMoreAccounts => '放入更多的帳戶';

  @override
  String get financeAccountPickerMoreDescription =>
      '勾選的帳戶會在新增流水的帳戶選擇中先隱藏，點選更多後顯示。';

  @override
  String get financeAccountPickerMore => '更多';

  @override
  String financeAccountPickerShowMore(int count) {
    return '更多（$count）';
  }

  @override
  String get financeCurrency => '幣種';

  @override
  String get financeDate => '日期';

  @override
  String get financeNoTransactions => '暫無交易';

  @override
  String get financeAddAccount => '新增帳戶';

  @override
  String get financeAddCategory => '新增分類';

  @override
  String get financeEditCategory => '編輯分類';

  @override
  String get financeName => '名稱';

  @override
  String get financeExpiry => '有效期';

  @override
  String get financeSecurityCode => '安全碼';

  @override
  String get financeEmoji => '表情';

  @override
  String get financeCategoryHintExpense => '例如 餐飲、交通';

  @override
  String get financeCategoryHintIncome => '例如 薪資、投資';

  @override
  String get financeThisTransaction => '此流水';

  @override
  String get financeNoAccounts => '暫無帳戶';

  @override
  String get financeNoCategories => '暫無分類';

  @override
  String get financeByYear => '按年';

  @override
  String get financeByMonth => '按月';

  @override
  String get financeByDay => '按日';

  @override
  String get financeCustomRange => '自訂範圍';

  @override
  String get financeExpenseTrend => '支出趨勢';

  @override
  String get financeIncomeTrend => '收入趨勢';

  @override
  String get financeAssetsTrend => '資產趨勢';

  @override
  String get financeThisCategory => '此分類';

  @override
  String financeNoCategoriesOfType(String type) {
    return '暫無$type分類';
  }

  @override
  String get financeImportDefaults => '匯入預設分類';

  @override
  String get financeCatFood => '餐飲';

  @override
  String get financeCatTransport => '交通';

  @override
  String get financeCatShopping => '購物';

  @override
  String get financeCatRent => '房租';

  @override
  String get financeCatDigital => '數位';

  @override
  String get financeCatEntertainment => '娛樂';

  @override
  String get financeCatHealthcare => '醫療';

  @override
  String get financeCatEducation => '教育';

  @override
  String get financeCatSalary => '薪資';

  @override
  String get financeCatBonus => '獎金';

  @override
  String get financeCatInvestment => '投資';

  @override
  String get financeCatFreelance => '兼職';

  @override
  String get intimacyTitle => '親密記錄';

  @override
  String get intimacyNewRecord => '新記錄';

  @override
  String get intimacyEditRecord => '編輯記錄';

  @override
  String get intimacySolo => '獨自';

  @override
  String get intimacyPartner => '伴侶';

  @override
  String get intimacyPartners => '伴侶';

  @override
  String get intimacyAddPartner => '新增伴侶';

  @override
  String get intimacyEditPartner => '編輯伴侶';

  @override
  String get intimacyToys => '玩具';

  @override
  String get intimacyAddToy => '新增玩具';

  @override
  String get intimacyEditToy => '編輯玩具';

  @override
  String get intimacyPleasure => '愉悅度';

  @override
  String get intimacyDuration => '持續時間';

  @override
  String get intimacyThrustCount => '抽插次數';

  @override
  String get intimacyThrustCountShort => '抽插';

  @override
  String get intimacyThrustCountHint => '可選。估算選 x100，精確記錄選 x1。';

  @override
  String get intimacyAvgPleasure => '平均愉悅度';

  @override
  String get intimacyAvgDuration => '平均時長';

  @override
  String get intimacyThrustRate => '抽插速率';

  @override
  String get intimacyAvgThrustRate => '平均抽插速率';

  @override
  String get intimacyLocation => '地點（可選）';

  @override
  String get intimacyNotes => '備註（可選）';

  @override
  String get intimacyOrgasm => '是否高潮？';

  @override
  String get intimacyWatchedPorn => '是否觀看色情片？';

  @override
  String get intimacyUsedCondom => '是否戴保險套？';

  @override
  String get intimacyUsedCondomStatus => '已戴保險套';

  @override
  String get intimacyTimer => '計時器';

  @override
  String get intimacyNoRecords => '暫無記錄';

  @override
  String get intimacyNoPartners => '暫無伴侶';

  @override
  String get intimacyNoToys => '暫無玩具';

  @override
  String get intimacyNoPartnersHint => '暫無伴侶——請在設定中新增';

  @override
  String get intimacyShowAll => '顯示全部';

  @override
  String get intimacyShowAllRecords => '查看全部記錄';

  @override
  String get intimacyAllRecords => '所有記錄';

  @override
  String get intimacyStart => '開始';

  @override
  String get intimacyPause => '暫停';

  @override
  String get intimacyResume => '繼續';

  @override
  String get intimacyStopSave => '停止並儲存';

  @override
  String get intimacyReset => '重置';

  @override
  String get intimacyTimerStartedAt => '開始於';

  @override
  String get intimacyTimerHistory => '歷史記錄';

  @override
  String get intimacyTimerRestore => '恢復';

  @override
  String get intimacyTimerRestoreConfirmTitle => '恢復這條計時？';

  @override
  String get intimacyTimerRestoreConfirmMessage =>
      '這會用這條歷史記錄取代目前秒表，並將它從歷史記錄中移除。';

  @override
  String get intimacyTimerClearHistory => '清除';

  @override
  String get intimacyTimerRetention3d => '3 天';

  @override
  String get intimacyTimerRetention7d => '7 天';

  @override
  String get intimacyTimerRetention14d => '14 天';

  @override
  String get intimacyTimerRetentionForever => '永久';

  @override
  String get intimacyTimerKeepScreenAwake => '防止裝置熄屏';

  @override
  String get intimacyTimerKeepScreenAwakeDesc => '記住此本機計時器偏好。';

  @override
  String get intimacyThrustUndoHint => '撤銷最近 100 次';

  @override
  String get intimacyRecordDetail => '記錄詳情';

  @override
  String get intimacyThrustTimeline => '抽插次數曲線';

  @override
  String get intimacyThrustTimelineSmoothed => '平滑';

  @override
  String get intimacyThrustTimelineMinutes => '分鐘';

  @override
  String get intimacyNotRecorded => '未記錄';

  @override
  String get intimacyDetailLocation => '地點';

  @override
  String get intimacyDetailNotes => '備註';

  @override
  String get intimacyOrgasmStatus => '高潮';

  @override
  String get intimacyWatchedPornStatus => '觀看色情片';

  @override
  String get intimacyManage => '管理';

  @override
  String get intimacyModuleVisible => '已顯示';

  @override
  String get intimacyModuleHidden => '已隱藏';

  @override
  String get intimacySortNewest => '最新優先';

  @override
  String get intimacySortOldest => '最早優先';

  @override
  String get intimacySortPleasure => '愉悅度最高';

  @override
  String get intimacySortDuration => '時長最長';

  @override
  String get intimacyFilterAll => '全部';

  @override
  String get intimacyFilterSolo => '獨自';

  @override
  String get intimacyFilterPartnered => '與伴侶';

  @override
  String get intimacyFilterOrgasm => '有高潮';

  @override
  String get intimacyFilterNoOrgasm => '無高潮';

  @override
  String get intimacyExportCsv => '匯出CSV';

  @override
  String get intimacyExportCsvSuccess => 'CSV匯出成功';

  @override
  String get intimacyExportCsvEmpty => '沒有記錄可匯出';

  @override
  String get intimacyStartDate => '交往開始';

  @override
  String get intimacyEndDate => '交往結束';

  @override
  String get intimacyPurchaseDate => '購買日期';

  @override
  String get intimacyRetiredDate => '退役日期';

  @override
  String get intimacyBreakUp => '分手';

  @override
  String get intimacyRetire => '退役';

  @override
  String get intimacyBody => '身體';

  @override
  String get intimacyTabRecords => '記錄';

  @override
  String get intimacyBodyMeasurements => '身體圍度';

  @override
  String get intimacyBodyMeasurementsFromWeight => '顯示體重模組中各項圍度的最新可用數值';

  @override
  String get intimacyBodyWeightSyncWarningTitle => '與體重模組同步';

  @override
  String get intimacyBodyWeightSyncWarning => '在此處所做的修改將同步到體重模組，並建立一筆新的體重記錄。';

  @override
  String get intimacyBodyDontRemindAgain => '不再提醒';

  @override
  String get intimacyBodyDontRemindAgainDesc => '圍度修改建立新體重記錄時不再顯示提醒';

  @override
  String get intimacyBodyUnderbust => '下胸圍';

  @override
  String get intimacyBraSize => '胸罩尺碼';

  @override
  String get intimacyBraStandard => '尺碼標準';

  @override
  String get intimacyBraStandardEu => '歐洲 / EN 13402';

  @override
  String get intimacyBraStandardFrEs => '法國 / 西班牙';

  @override
  String get intimacyBraStandardJp => '日本 / JIS';

  @override
  String get intimacyBraStandardUk => '英國';

  @override
  String get intimacyBraStandardUs => '美國';

  @override
  String get intimacyBraStandardAuNz => '澳洲 / 紐西蘭';

  @override
  String get intimacyBraEstimatedSize => '估算尺碼';

  @override
  String get intimacyBraOutOfRange => '超出支援的尺碼範圍';

  @override
  String get intimacyBraEstimateDisclaimer =>
      '計算結果僅為估算尺碼，實際合身程度可能因品牌、款式設計與測量方式而異。';

  @override
  String get intimacyBraUsVariance => '美國罩杯命名在不同品牌間差異較大，結果僅供參考。';

  @override
  String get intimacyBraHelpTitle => '胸罩尺碼計算方式';

  @override
  String get intimacyBraHelpEu =>
      'EN 13402 將下胸圍就近取整到 5 公分一級的底圍（58–62 → 60，63–67 → 65，依此類推）。罩杯由上胸圍與下胸圍的差值決定：10–12 公分 → AA，之後每 2 公分升一級，26–28 公分 → H。';

  @override
  String get intimacyBraHelpFrEs =>
      '法國 / 西班牙使用歐洲罩杯，底圍數字為歐洲底圍加 15（EU 70 → 85，EU 75 → 90，EU 80 → 95）。';

  @override
  String get intimacyBraHelpJp =>
      '日本 / JIS 將下胸圍就近取整到 5 公分一級，罩杯約每 2.5 公分升一級（10.0 公分 → A，12.5 公分 → B，15.0 公分 → C 等，每級約 ±1.25 公分）。日本尺碼通常將罩杯寫在前面，如 C75。';

  @override
  String get intimacyBraHelpUk =>
      '英國底圍由歐洲底圍換算（EU 60 → 28，65 → 30，70 → 32，75 → 34，80 → 36）。差值約每增加 1 英寸罩杯升一級：1 英寸 → A，2 → B，3 → C，4 → D，5 → DD，6 → E，7 → F，8 → FF，9 → G，10 → GG，11 → H。';

  @override
  String get intimacyBraHelpUs =>
      '美國使用與英國相同的底圍數字，罩杯順序為 A、B、C、D、DD/E、DDD/F、G、H、I、J、K，差值每增加約 1 英寸升一級。不同品牌的命名差異較大。';

  @override
  String get intimacyBraHelpAuNz =>
      '澳洲 / 紐西蘭使用英國罩杯，底圍為服裝尺碼（UK 30 → 8，32 → 10，34 → 12，36 → 14）。';

  @override
  String get intimacyCycleTitle => '月經週期';

  @override
  String get intimacyCycleEnable => '啟用月經週期記錄';

  @override
  String get intimacyCycleAddStart => '新增經期開始日期';

  @override
  String get intimacyCycleStartHint => '經期開始日期指持續性經血出血的第一天。請勿將偶發點狀出血記錄為開始日期。';

  @override
  String get intimacyCycleStartDates => '經期開始日期';

  @override
  String get intimacyCycleActualStart => '實際開始日期';

  @override
  String get intimacyCyclePredictedStart => '預測開始日期';

  @override
  String get intimacyCyclePhaseMenstrual => '月經期';

  @override
  String get intimacyCyclePhaseFollicular => '濾泡期';

  @override
  String get intimacyCyclePhaseLuteal => '黃體期';

  @override
  String get intimacyCycleFertileWindow => '易孕期';

  @override
  String get intimacyCycleOvulation => '排卵日';

  @override
  String get intimacyCycleEstimatedSuffix => '（估算）';

  @override
  String intimacyCycleLength(int days) {
    return '估算週期長度：$days 天';
  }

  @override
  String get intimacyCycleDisclaimer => '週期與排卵日期為根據記錄資料產生的估算結果，不得作為避孕方法或醫療指導。';

  @override
  String get intimacyCycleShowOnCalendarUser => '在主頁日曆上顯示我的週期';

  @override
  String get intimacyCycleShowOnCalendarPartner => '在主頁日曆上顯示該伴侶的週期';

  @override
  String get intimacyCycleMe => '我';

  @override
  String get intimacyPsiSection => '陰莖測量';

  @override
  String get intimacyPsiErectLength => '勃起長度';

  @override
  String get intimacyPsiBaseCircumference => '根部周長';

  @override
  String get intimacyPsiFrontCircumference => '前端周長';

  @override
  String get intimacyPsiValue => 'PSI';

  @override
  String get intimacyPsiExplanation =>
      'PSI 是將形狀近似為圓台計算所得的尺寸參考指數，僅用於個人記錄與比較，不代表健康、功能、吸引力或性能力。';

  @override
  String get intimacyPsiReference =>
      '成人陰莖長度與周長的統計參考文獻：王存同等《中國與其他國家成人陰莖長度和周長的系統分析與比較研究》，《中國性科學》2020 年第 29 卷第 9 期，第 143–148 頁。PSI 計算公式並非出自該文獻。';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsGeneral => '一般';

  @override
  String get settingsLanguage => '語言';

  @override
  String get settingsTheme => '主題';

  @override
  String get settingsWeekStartDay => '每週開始於';

  @override
  String get settingsThemeSystem => '跟隨系統';

  @override
  String get settingsThemeLight => '淺色';

  @override
  String get settingsThemeDark => '深色';

  @override
  String get settingsPrivacy => '隱私';

  @override
  String get settingsIntimacyModule => '親密模組';

  @override
  String get settingsData => '資料';

  @override
  String get settingsStorageLocation => '儲存位置';

  @override
  String get settingsStoragePathHint => '輸入資料儲存目錄路徑。留空使用預設路徑。';

  @override
  String get settingsDirectoryPath => '目錄路徑';

  @override
  String get settingsResetDefault => '恢復預設';

  @override
  String get settingsResetDefaultLocation => '已恢復預設儲存位置';

  @override
  String get settingsStoragePathUpdated => '儲存位置已更新';

  @override
  String get settingsOpenDataFolder => '開啟資料目錄';

  @override
  String get settingsOpenDataFolderDesc => '開啟應用程式資料夾';

  @override
  String get settingsWebDAVSync => 'WebDAV 同步';

  @override
  String get settingsWebDAVNotConfigured => '未設定';

  @override
  String get settingsWebDAVConfigured => '已設定';

  @override
  String get settingsWebDAVServerURL => '伺服器位址';

  @override
  String get settingsWebDAVUsername => '使用者名稱';

  @override
  String get settingsWebDAVPassword => '密碼';

  @override
  String get settingsWebDAVRemotePath => '遠端路徑';

  @override
  String get settingsWebDAVTestConnection => '測試連線';

  @override
  String get settingsWebDAVConnectionSuccess => '連線成功';

  @override
  String get settingsWebDAVConnectionFailed => '連線失敗';

  @override
  String get settingsWebDAVSyncNow => '立即同步';

  @override
  String get settingsWebDAVAutoSync => '自動同步';

  @override
  String get settingsWebDAVAutoSyncDesc => '編輯後和應用程式恢復時自動同步';

  @override
  String get settingsWebDAVSyncing => '同步中…';

  @override
  String get settingsWebDAVSyncSuccess => '同步完成';

  @override
  String get settingsWebDAVSyncFailed => '同步失敗';

  @override
  String get settingsWebDAVAutoSyncFailed => '自動同步失敗';

  @override
  String get settingsWebDAVAutoSyncConflict => '自動同步發現衝突';

  @override
  String get settingsWebDAVLastSuccess => '上次成功同步';

  @override
  String get settingsWebDAVConflictTitle => '同步衝突';

  @override
  String get settingsWebDAVConflictDesc => '以下紀錄在本機和遠端都有修改，請為每筆紀錄選擇要保留的版本：';

  @override
  String get settingsWebDAVKeepLocal => '保留本機';

  @override
  String get settingsWebDAVKeepRemote => '保留遠端';

  @override
  String get settingsWebDAVConflictApply => '套用';

  @override
  String get settingsWebDAVNextcloud => 'Nextcloud 預設';

  @override
  String settingsWebDAVSyncImageWarnings(int count) {
    return '同步完成，但$count張圖片傳輸失敗';
  }

  @override
  String get settingsWebDAVForceUpload => '強制上傳';

  @override
  String get settingsWebDAVForceDownload => '強制下載';

  @override
  String get settingsWebDAVForceUploadConfirmTitle => '確認強制上傳？';

  @override
  String get settingsWebDAVForceUploadConfirmBody =>
      '將用本地資料與圖片覆蓋遠端內容。上次同步後遠端的變更將遺失。';

  @override
  String get settingsWebDAVForceDownloadConfirmTitle => '確認強制下載？';

  @override
  String get settingsWebDAVForceDownloadConfirmBody =>
      '將用遠端資料與圖片取代本地內容。上次同步後本地的變更將遺失。';

  @override
  String get syncPhaseConnecting => '正在連線…';

  @override
  String syncPhaseDownloadingData(String file, int current, int total) {
    return '正在下載 $file（$current/$total）';
  }

  @override
  String syncPhaseMerging(String file) {
    return '正在合併 $file…';
  }

  @override
  String syncPhaseUploadingData(String file) {
    return '正在上傳 $file…';
  }

  @override
  String syncPhaseUploadingImages(int current, int total) {
    return '正在上傳圖片（$current/$total）';
  }

  @override
  String syncPhaseDownloadingImages(int current, int total) {
    return '正在下載圖片（$current/$total）';
  }

  @override
  String get settingsWebDAVCustom => '自訂伺服器';

  @override
  String get settingsImportExport => '匯入/匯出';

  @override
  String get settingsExportJSON => '匯出資料';

  @override
  String get settingsExportCSV => '匯出 CSV';

  @override
  String get csvExportFinance => '匯出財務 CSV';

  @override
  String get csvExportFinanceDesc => '財務交易為純文字';

  @override
  String get csvExportIntimacy => '匯出親密 CSV';

  @override
  String get csvExportIntimacyDesc => '親密記錄為純文字';

  @override
  String get csvExportWeight => '匯出體重 CSV';

  @override
  String get csvExportWeightDesc => '體重記錄為純文字';

  @override
  String get settingsExportSuccess => '匯出成功';

  @override
  String get settingsExportFailed => '匯出失敗';

  @override
  String get settingsImportSuccess => '匯入成功';

  @override
  String get settingsImportFailed => '匯入失敗';

  @override
  String get settingsImportUnsupportedType =>
      '不支援的檔案類型，請選擇 .zip、.json 或 .csv 檔案。';

  @override
  String get settingsImportConfirm => '此操作將取代所有目前資料。是否繼續？';

  @override
  String get settingsExportCSVWarning => 'CSV 資料將以明文匯出。是否繼續？';

  @override
  String get settingsAbout => '關於';

  @override
  String get settingsAboutTitle => '關於 MyDay!!!!!';

  @override
  String get commonSave => '儲存';

  @override
  String get commonDiscard => '捨棄';

  @override
  String get commonDiscardChangesTitle => '捨棄修改？';

  @override
  String get commonDiscardChangesMessage => '目前變更尚未儲存，確定要捨棄並關閉嗎？';

  @override
  String get commonCancel => '取消';

  @override
  String get commonDelete => '刪除';

  @override
  String get commonEdit => '編輯';

  @override
  String get commonAdd => '新增';

  @override
  String get commonDate => '日期';

  @override
  String get commonConfirm => '確認';

  @override
  String get commonYes => '是';

  @override
  String get commonNo => '否';

  @override
  String get commonOk => '好';

  @override
  String get commonClose => '關閉';

  @override
  String get commonName => '名稱';

  @override
  String get commonEmojiOptional => '圖示（可選）';

  @override
  String get commonOptional => '可選';

  @override
  String commonDeleteConfirm(String item) {
    return '刪除$item？';
  }

  @override
  String commonMinutes(int count) {
    return '$count分鐘';
  }

  @override
  String get settingsExportSection => '匯出';

  @override
  String get settingsImportSection => '匯入';

  @override
  String get settingsExportFullBackup => '所有資料的完整備份';

  @override
  String get settingsExportJSONPlaintext => '所有資料將以 ZIP 壓縮檔匯出';

  @override
  String get settingsExportCSVPlaintext => '財務交易為純文字';

  @override
  String get settingsImportRestore => '從 ZIP 或 JSON 備份還原';

  @override
  String get settingsImportData => '匯入資料';

  @override
  String get csvImportFinance => '匯入財務 CSV';

  @override
  String get csvImportFinanceDesc => '從 CSV 合併交易記錄（不會覆蓋現有資料）';

  @override
  String get csvImportIntimacy => '匯入親密 CSV';

  @override
  String get csvImportIntimacyDesc => '從 CSV 合併記錄（不會覆蓋現有資料）';

  @override
  String get csvImportConfirm => 'CSV 資料將合併到現有記錄中，是否繼續？';

  @override
  String csvImportSuccess(int count) {
    return '成功匯入 $count 筆記錄';
  }

  @override
  String get csvImportFailed => 'CSV 匯入失敗';

  @override
  String get csvImportEmpty => 'CSV 中未找到有效記錄';

  @override
  String get csvTemplate => 'CSV 模板';

  @override
  String get csvTemplateFinance => '下載財務模板';

  @override
  String get csvTemplateIntimacy => '下載親密模板';

  @override
  String get csvTemplateSaved => '模板已儲存';

  @override
  String get settingsWebDAVDisconnect => '中斷連線';

  @override
  String get settingsWebDAVConfigSaved => '設定已儲存';

  @override
  String get settingsWebDAVConfigRemoved => '設定已移除';

  @override
  String get commonDontAskMinutes => '5分鐘內不再詢問';

  @override
  String get intimacyHideConfirm => '關閉親密模組不會刪除資料，隨時可以重新開啟。';

  @override
  String get settingsLicense => '授權條款 (GPLv3)';

  @override
  String get settingsLicenses => '開源授權條款';

  @override
  String get settingsPrivacyPolicy => '隱私政策';

  @override
  String get settingsDesktop => '桌面';

  @override
  String get settingsMinimizeToTray => '最小化至系統匙';

  @override
  String get settingsCloseToTray => '關閉至系統匙';

  @override
  String get financeBankPresets => '銀行預設';

  @override
  String get financeBankSearch => '搜尋銀行或應用…';

  @override
  String get financeBankNoResults => '未找到符合的銀行';

  @override
  String get financeDataUnreadableTitle => '財務資料無法讀取';

  @override
  String get financeDataUnreadableMessage =>
      '財務檔案存在，但不是有效資料。已停用編輯，避免覆蓋原檔案。請還原備份或替換損壞檔案後重試。';

  @override
  String get financeDataRetry => '重試';

  @override
  String get financeDataWriteBlocked => '財務資料無法讀取，已阻止儲存以保護現有檔案。';

  @override
  String get intimacyDataUnreadableTitle => '親密資料無法讀取';

  @override
  String get intimacyDataUnreadableMessage =>
      '親密檔案存在，但不是有效資料。已停用編輯，避免覆蓋原檔案。請還原備份或替換損壞檔案後重試。';

  @override
  String get intimacyDataRetry => '重試';

  @override
  String get intimacyDataWriteBlocked => '親密資料無法讀取，已阻止儲存以保護現有檔案。';

  @override
  String get weightDataUnreadableTitle => '體重資料無法讀取';

  @override
  String get weightDataUnreadableMessage =>
      '體重檔案存在，但不是有效資料。已停用編輯，避免覆蓋原檔案。請還原備份或替換損壞檔案後重試。';

  @override
  String get weightDataRetry => '重試';

  @override
  String get weightDataWriteBlocked => '體重資料無法讀取，已阻止儲存以保護現有檔案。';

  @override
  String get todoDataUnreadableTitle => '待辦資料無法讀取';

  @override
  String get todoDataUnreadableMessage =>
      '待辦檔案存在，但不是有效資料。已停用編輯，避免覆蓋原檔案。請還原備份或替換損壞檔案後重試。';

  @override
  String get todoDataRetry => '重試';

  @override
  String get todoDataWriteBlocked => '待辦資料無法讀取，已阻止儲存以保護現有檔案。';

  @override
  String get financeSubscriptions => '訂閱';

  @override
  String get financeSubscription => '訂閱';

  @override
  String get financeAddSubscription => '新增訂閱';

  @override
  String get financeEditSubscription => '編輯訂閱';

  @override
  String get financeStartDate => '開始日期';

  @override
  String get financeTrialDays => '試用天數';

  @override
  String get financeBillingCycle => '付費週期';

  @override
  String get financeBillingCycleMonthly => '按月';

  @override
  String get financeBillingCycleYearly => '按年';

  @override
  String financeEveryXMonths(int count) {
    return '每 $count 個月';
  }

  @override
  String financeEveryXYears(int count) {
    return '每 $count 年';
  }

  @override
  String get financeBillingDay => '扣費日';

  @override
  String get financeBillingMonth => '扣費月份';

  @override
  String get financeMonthlyDue => '月應付';

  @override
  String get financeMonthlyAvg => '月均花費';

  @override
  String get financeYearlyAvg => '年均花費';

  @override
  String get financeNoSubscriptions => '暫無訂閱';

  @override
  String get financeActiveSubscriptions => '進行中';

  @override
  String get financeHistoricalSubscriptions => '歷史';

  @override
  String get financeCancelSubscription => '取消訂閱';

  @override
  String get financeCancelImmediate => '立即取消';

  @override
  String get financeCancelAtExpiry => '到期取消';

  @override
  String get financeNextBilling => '下次扣費';

  @override
  String get financeExpiryDate => '到期日期';

  @override
  String get financeTotalSpent => '累計花費';

  @override
  String get financeImportHistory => '匯入歷史交易';

  @override
  String get financeImportHistoryDesc => '開始日期在今天之前，是否匯入歷史交易？';

  @override
  String get financeThisSubscription => '此訂閱';

  @override
  String financeCancelledOn(String date) {
    return '已於 $date 取消';
  }

  @override
  String get financeInterval => '間隔';

  @override
  String get financeImage => '圖片';

  @override
  String get financePickImage => '選擇圖片';

  @override
  String get financeChangeImage => '更換';

  @override
  String get financeUpcomingRenewals => '即將續費';

  @override
  String get financeSubscriptionReminder => '訂閱提醒';

  @override
  String get financeReminderTime => '通知時間';

  @override
  String get financeReminderEnabled => '提醒即將續費的服務';

  @override
  String financeSubscriptionDueSoon(String name, int days) {
    return '$name 將在 $days 天後續費';
  }

  @override
  String financeSubscriptionDueToday(String name) {
    return '$name 今天續費';
  }

  @override
  String get financeSortBy => '排序';

  @override
  String get financeSortByRenewal => '按續費日期';

  @override
  String get financeSortByName => '按名稱';

  @override
  String get financeSortByBank => '按銀行 / 應用';

  @override
  String get financeSortCustom => '自訂';

  @override
  String get financeSortReorder => '調整順序';

  @override
  String get financeSortDone => '完成';

  @override
  String get financeRestoreSubscription => '恢復訂閱';

  @override
  String get backupTitle => '備份';

  @override
  String get backupLocalOnlyNote => '還原點只保存在本機。WebDAV 只同步目前的資料。';

  @override
  String get backupLatest => '最近備份';

  @override
  String get backupFull => '完整備份';

  @override
  String get backupProtection => '還原前保護點';

  @override
  String backupChangeCount(int count) {
    return '$count 項變更';
  }

  @override
  String get backupUnchanged => '與上次備份相比沒有變更';

  @override
  String get backupRestoreWarning => '還原會暫停自動同步，請確認資料後再開啟。';

  @override
  String get replicaTitle => 'WebDAV v2 · 增量同步';

  @override
  String get replicaIntro => '僅同步變更的記錄和圖片。切換前先檢查伺服器。';

  @override
  String get replicaConfigure => '請先儲存 WebDAV 連線，保留原來的目錄路徑。';

  @override
  String get replicaStart => '設定新版同步';

  @override
  String get replicaCheck => '檢查伺服器';

  @override
  String get replicaDisclosure =>
      '將以暫存測試檔案檢查下方目錄。確認切換後，本機使用 SQLite，保留原始檔案。舊版應用程式看不到新版的修改。伺服器能讀取同步內容，請使用 HTTPS。';

  @override
  String get replicaLocalSource => '使用本機資料，略過舊版雲端';

  @override
  String get replicaLegacySource => '預覽舊版雲端資料';

  @override
  String get replicaChoose => '此目錄還沒有新版資料庫。請選擇初始資料。若要匯入舊版雲端資料，請先暫停其他舊裝置上的編輯。';

  @override
  String get replicaJoin => '加入現有的新版資料庫';

  @override
  String get replicaInitialize => '在此建立新版資料庫';

  @override
  String get replicaReview => '檢視差異';

  @override
  String get replicaReviewHint =>
      '展開項目可比較內容。加入或匯入時預設使用雲端版本，請選取要保留的本機修改。原始檔案仍在本機。切換後自動同步預設關閉。';

  @override
  String get replicaActivate => '確認切換至新版同步';

  @override
  String get replicaReady => '本機已使用新版同步。請保持目前的伺服器、帳號和目錄。';

  @override
  String get replicaPending => '待同步變更';

  @override
  String get replicaRevision => '雲端版本';

  @override
  String get replicaConflicts => '待處理衝突';

  @override
  String get replicaLocal => '本機';

  @override
  String get replicaCloud => '雲端';

  @override
  String get replicaAbsent => '無此項目';

  @override
  String get replicaApply => '套用選擇';

  @override
  String get replicaPaused =>
      '還原後已暫停發佈。請檢查還原的資料。確認後，下次同步可將修改和刪除上傳至雲端。自動同步會保持關閉。';

  @override
  String get replicaApprove => '允許還原後同步';

  @override
  String get replicaFailure => '操作未完成。請檢查網路及可用空間後重試。';

  @override
  String get replicaAddress =>
      '請檢查 WebDAV 位址和資料夾。使用 Nextcloud 時，請從「檔案」設定複製 WebDAV 位址。';

  @override
  String get replicaLocked => '伺服器暫時鎖定了檔案。請等其他上傳完成後，在原資料夾重試。';

  @override
  String get replicaLimited => '伺服器正在限制請求頻率，請稍等幾分鐘再試。';

  @override
  String get replicaQuota => '雲端空間不足，請檢查帳號的儲存配額後重試。';

  @override
  String get replicaServer => 'WebDAV 請求失敗，請檢查伺服器和代理伺服器設定後重試。';

  @override
  String get replicaNetwork => '無法連線至伺服器，請檢查網路、WebDAV 位址和 HTTPS 憑證。';

  @override
  String get replicaUnsupported =>
      '伺服器未通過並行寫入測試。請使用支援排他建立和強 ETag 的 WebDAV 伺服器。';

  @override
  String get replicaChanged => '資料已變更或有操作尚未完成。請先完成原有同步或處理衝突，再重新開啟設定。';

  @override
  String get replicaDenied => '請檢查帳號、密碼與目錄權限。';

  @override
  String get replicaInvalid => '請核對應用程式目錄、資料格式及引用圖片。資料驗證失敗，無法啟用。';

  @override
  String get replicaReconnect => '請重新連線至原伺服器、帳號和目錄。本機新版資料仍保留。';

  @override
  String get replicaWorking => '正在處理資料…';

  @override
  String get replicaVerify => '正在核對本機資料';

  @override
  String get replicaPublish => '正在上傳並驗證資料庫';

  @override
  String get replicaInstall => '正在切換本機儲存空間';

  @override
  String get replicaRefresh => '重新整理預覽';

  @override
  String get replicaRecheck => '檢查已登記的資料庫';

  @override
  String get replicaBusy => '有其他操作正在進行。此頁已保留預覽和選擇，請等操作完成後再確認。';

  @override
  String get replicaLegacyConflict => '舊版同步仍有未處理的衝突。請關閉設定精靈，點選「立即同步」並逐項檢查衝突。';

  @override
  String get replicaLegacyUncertain =>
      '舊版有一次上傳結果尚未確認。請關閉設定精靈，使用原帳號和資料夾執行「立即同步」來核對。';

  @override
  String get replicaLocalChanged => '預覽後本機資料有變更。請重新整理預覽，再次核對後再確認。';

  @override
  String get replicaRemoteChanged => '雲端資料庫已變更。請重新檢查原資料夾，核對最新版本。';

  @override
  String get replicaLegacyBusy => '舊版雲端資料夾仍有同步鎖。請等舊裝置同步完成後再預覽。';

  @override
  String get replicaLegacyEmpty => '這裡沒有舊版雲端資料。請核對資料夾，或在確認本機資料完整後選擇使用本機資料。';

  @override
  String get replicaReconcile => '伺服器可能已登記資料庫。請保留原資料夾，重新檢查後加入現有資料庫。';

  @override
  String get replicaLocalReview =>
      '確認後會將這些記錄和圖片上傳至上方資料夾，本機切換為 SQLite。保留原始檔案，自動同步預設關閉。';

  @override
  String get replicaSource => '選擇初始資料';

  @override
  String get backupIncrementalFailed => '增量備份失敗。可先關閉「增量備份」並建立完整備份，再核對記錄與引用圖片。';

  @override
  String get replicaImages => '圖片';

  @override
  String get syncPending => '本機變更待同步';

  @override
  String get syncUncertain => '上傳結果尚未確認，下次同步會先核對雲端。';

  @override
  String get syncRetry => '下次重試';

  @override
  String get backupActionFailed => '操作未完成，請檢查儲存空間後重試。';

  @override
  String get backupSettings => '設定';

  @override
  String get backupAutoDaily => '自動備份';

  @override
  String get backupAutoDailyDesc => '每天自動建立一次備份';

  @override
  String get backupRetention => '保留期限';

  @override
  String get backupRetentionForever => '永久保留';

  @override
  String backupRetentionDays(int count) {
    return '$count 天';
  }

  @override
  String get backupManual => '手動備份';

  @override
  String get backupCreateNow => '建立備份';

  @override
  String backupHistory(int count) {
    return '歷史記錄 ($count)';
  }

  @override
  String get backupEmpty => '暫無備份';

  @override
  String get backupCreated => '備份已建立';

  @override
  String get backupFailed => '備份失敗';

  @override
  String get backupRestore => '還原';

  @override
  String get backupRestoreConfirmTitle => '確認還原';

  @override
  String get backupRestoreConfirmDesc => '這將使用備份覆蓋所選資料，是否繼續？';

  @override
  String get backupRestoreSelectModules => '選擇要還原的模組';

  @override
  String get backupRestoreAll => '全選';

  @override
  String get backupRestoreSuccess => '備份已還原';

  @override
  String get backupRestoreFailed => '還原失敗';

  @override
  String backupRestoreMissingImages(int count) {
    return '已還原，但備份圖片儲存中缺少 $count 張圖片';
  }

  @override
  String get backupDeleteConfirmTitle => '刪除備份';

  @override
  String get backupDeleteConfirmDesc => '該備份將被永久刪除，此操作無法復原。';

  @override
  String get backupModuleTodo => '待辦事項';

  @override
  String get backupModuleFinance => '財務';

  @override
  String get backupModuleRates => '匯率';

  @override
  String get backupModuleIntimacy => '親密';

  @override
  String get backupModuleWeight => '體重';

  @override
  String get backupSubtitle => '本機備份與還原點';

  @override
  String get backupIncremental => '增量備份';

  @override
  String get backupIncrementalHelp =>
      '儲存變更與引用的圖片。請完整保留 timeline-v3 資料夾，舊版應用程式無法讀取這些還原點。';

  @override
  String get backupCorrupt => '已損壞';

  @override
  String get backupRestoredSyncDisabled => '備份已還原。為保護還原的資料，已停用自動同步。';

  @override
  String get backupForceUploadPrompt =>
      '現在將還原的資料上傳到 WebDAV 嗎？遠端資料將被還原後的本地資料覆蓋。';

  @override
  String get backupForceUploadSkip => '暫不';

  @override
  String get backupForceUploadDone => '強制上傳完成';

  @override
  String get backupForceUploadFailed => '強制上傳失敗';

  @override
  String intimacyRecordCount(int count) {
    return '$count 條記錄';
  }

  @override
  String get weightTitle => '體重';

  @override
  String get weightSetHeight => '設定身高';

  @override
  String get weightNoRecords => '暫無體重記錄';

  @override
  String get weightAddRecord => '新增記錄';

  @override
  String get weightEditRecord => '編輯記錄';

  @override
  String get weightKg => '體重（kg）';

  @override
  String get weightHeightCm => '身高（cm）';

  @override
  String get weightMeasurements => '三圍';

  @override
  String get weightBust => '胸圍';

  @override
  String get weightWaist => '腰圍';

  @override
  String get weightHip => '臀圍';

  @override
  String get weightMeasurementTrend => '三圍趨勢';

  @override
  String get weightWaistHipRatio => '腰臀比';

  @override
  String get weightNote => '備註';

  @override
  String get weightNoteHint => '可選備註';

  @override
  String get weightChart => '趨勢';

  @override
  String get weightAll => '全部';

  @override
  String get weightHistory => '歷史';

  @override
  String get weightShowAll => '查看全部記錄';

  @override
  String get weightDays => '天';

  @override
  String get weightDaysAgo => '天前';

  @override
  String get weightWeeksAgo => '週前';

  @override
  String get weightToday => '今天';

  @override
  String get weightYesterday => '昨天';

  @override
  String get weightRecent => '近期';

  @override
  String get weightExportCsv => '匯出CSV';

  @override
  String get weightExportCsvSuccess => '體重資料匯出成功';

  @override
  String get weightExportCsvEmpty => '沒有體重記錄可匯出';

  @override
  String get csvImportWeight => '匯入體重 CSV';

  @override
  String get csvImportWeightDesc => '從 CSV 合併體重記錄（日期、時間、體重，可選三圍）';

  @override
  String get csvTemplateWeight => '下載體重模板';

  @override
  String get financeSubscriptionPresets => '快速填入';

  @override
  String get intimacyPurchaseLink => '購買連結';

  @override
  String get intimacyPrice => '價格';

  @override
  String get intimacyTotalCost => '總成本';

  @override
  String get intimacyDailyCost => '日均成本';

  @override
  String get intimacyCostTrend => '成本趨勢';

  @override
  String get intimacyCostHistory => '歷史';

  @override
  String get intimacyCostProjection => '預測';

  @override
  String get intimacyToyCosts => '玩具成本';

  @override
  String get intimacyActiveCost => '在役成本';

  @override
  String get intimacyRetiredCostFinalized => '退役玩具的成本已經確定，因此不顯示未來趨勢。';

  @override
  String get intimacyPositions => '體位';

  @override
  String get intimacyAddPosition => '新增體位';

  @override
  String get intimacyEditPosition => '編輯體位';

  @override
  String get intimacyNoPositions => '尚無體位';

  @override
  String get intimacyImportDefaults => '匯入預設';

  @override
  String get intimacyTrend => '趨勢';

  @override
  String get intimacyFrequency => '頻率';

  @override
  String get intimacyChartNoData => '資料不足';

  @override
  String get weightTrend => '趨勢';

  @override
  String get weightRaw => '實際';

  @override
  String get weightReminder => '體重提醒';

  @override
  String get weightReminderNone => '不提醒';

  @override
  String get weightReminderOnce => '每天一次';

  @override
  String get weightReminderTwice => '每天兩次（早晚）';

  @override
  String get weightReminderMorning => '早晨';

  @override
  String get weightReminderEvening => '晚間';

  @override
  String get weightReminderSkipWindow => '已有記錄則跳過';

  @override
  String weightReminderSkipWindowValue(String hours) {
    return '提醒前 $hours 小時內';
  }

  @override
  String get weightReminderSkipWindowHours => '提醒前小時數';

  @override
  String get commonChange => '更換';

  @override
  String get commonPickImage => '選擇圖片';

  @override
  String get commonRemoveIcon => '移除圖示';

  @override
  String get commonPickIcon => '選擇圖示';

  @override
  String get commonNoData => '無資料';

  @override
  String commonWeekGroup(int year, int week, String range) {
    return '$year 第$week週（$range）';
  }

  @override
  String get todoDailyReminders => '每日提醒';

  @override
  String get todoRemindReviewHint => '提醒查看今日待辦事項';

  @override
  String get todoRemindUndoneHint => '提醒未完成的任務';

  @override
  String get todoTapReturnToday => '點擊返回今天';

  @override
  String get todoCalendar => '日曆';

  @override
  String get todoWeekMon => '一';

  @override
  String get todoWeekTue => '二';

  @override
  String get todoWeekWed => '三';

  @override
  String get todoWeekThu => '四';

  @override
  String get todoWeekFri => '五';

  @override
  String get todoWeekSat => '六';

  @override
  String get todoWeekSun => '日';

  @override
  String get todoCalendarSomeDaily => '部分完成';

  @override
  String get todoCalendarAllDaily => '日常全完成';

  @override
  String get todoCalendarAllDone => '全部完成';

  @override
  String get todoCalendarScheduledTodo => '排程待辦';

  @override
  String get todoDailyScore => '本日評分';

  @override
  String get todoDailyScoreHint => '為這一天整體打分，範圍 -5 到 5，預設 0。';

  @override
  String get todoScoreTrend => '每日評分趨勢';

  @override
  String get todoJoyfulDays => '歡喜日列表';

  @override
  String get todoSufferingDays => '受難日列表';

  @override
  String get todoNoJoyfulDays => '本月暫無歡喜日。';

  @override
  String get todoNoSufferingDays => '本月暫無受難日。';

  @override
  String get todoWhatNeedsDone => '需要做什麼？';

  @override
  String todoReminderAt(String time) {
    return '提醒：$time';
  }

  @override
  String get todoAddReminder => '新增提醒（選填）';

  @override
  String todoScheduledAt(String date) {
    return '排程：$date';
  }

  @override
  String get todoSetScheduledDate => '設定排程日期';

  @override
  String get todoSetStartDate => '設定開始日期';

  @override
  String todoCompletedAt(String date) {
    return '完成：$date';
  }

  @override
  String get todoSetCompletedDate => '設定完成日期';

  @override
  String get todoSortBy => '排序';

  @override
  String get todoSortByAdded => '按新增時間';

  @override
  String get todoSortByDueDate => '按截止日期';

  @override
  String get todoSortByName => '按名稱';

  @override
  String get todoSortCustom => '自訂';

  @override
  String get weightUnitKg => 'kg';

  @override
  String weightValueKg(String value) {
    return '$value kg';
  }

  @override
  String get positionMissionary => '傳教士式';

  @override
  String get positionCowgirl => '騎乘式';

  @override
  String get positionDoggyStyle => '後入式';

  @override
  String get positionReverseCowgirl => '反騎乘式';

  @override
  String get positionSpooning => '側入式';

  @override
  String get positionStanding => '站立式';

  @override
  String get position69 => '69式';

  @override
  String get positionLotus => '蓮花式';

  @override
  String get positionProneBone => '趴伏式';

  @override
  String get notifTodoMorning => '早安！是時候查看和更新您的待辦事項了 📝';

  @override
  String get notifTodoCompletion => '別忘了完成今天剩餘的任務！';

  @override
  String notifTodoUncompleted(int count) {
    return '今天還有 $count 個任務未完成！';
  }

  @override
  String get notifWeightReminder => '記得記錄體重！⚖️';

  @override
  String notifUpcomingRenewals(String list) {
    return '即將續費：$list';
  }

  @override
  String notifSubscriptionToday(String name) {
    return '$name（今天）';
  }

  @override
  String notifSubscriptionDays(String name, int days) {
    return '$name（$days天後）';
  }

  @override
  String get trayShow => '顯示';

  @override
  String get trayQuit => '退出';

  @override
  String get filePickerExportLocation => '選擇匯出位置';

  @override
  String get filePickerBackupFile => '選擇備份檔案';

  @override
  String get filePickerCsvFile => '選擇CSV檔案';

  @override
  String get filePickerSaveTemplate => '儲存範本到';

  @override
  String get financeBalance => '餘額';

  @override
  String get financeEditAccount => '編輯帳戶';

  @override
  String get financeNewAccount => '新增帳戶';

  @override
  String get financeAccountTypeFund => '活存';

  @override
  String get financeAccountTypeCredit => '信用卡';

  @override
  String get financeAccountTypeRecharge => '儲值';

  @override
  String get financeAccountTypeFinancial => '理財';

  @override
  String get financeAccountName => '帳戶名稱';

  @override
  String get financeBankApp => '銀行 / App';

  @override
  String get financeBankAppHint => '例如：玉山銀行、街口支付';

  @override
  String get financeCardNumber => '卡號（選填）';

  @override
  String get financeCardNumberHint => '末4碼';

  @override
  String get financeFeeWaiverConditions => '免月管理費條件';

  @override
  String get financeFeeWaiverConditionsHint => '選填，用於記錄銀行免收月管理費的條件。';

  @override
  String get financeFeeWaiverMinimumBalance => '最低餘額';

  @override
  String get financeFeeWaiverMinimumBalanceHint => '例如 1500';

  @override
  String get financeFeeWaiverMonthlyDeposit => '每月轉入額';

  @override
  String get financeFeeWaiverMonthlyDepositHint => '例如 500';

  @override
  String get financeFeeWaiverSeparator => ' 或 ';

  @override
  String get financeIcon => '圖示';

  @override
  String get financeForceBalance => '強制餘額';

  @override
  String get financeCurrentBalance => '目前餘額';

  @override
  String get financeCurrentBalanceHint => '留空則從交易記錄計算';

  @override
  String get financeAsOfToday => '截至今日';

  @override
  String get financeBalanceEffectiveDate => '餘額生效日期';

  @override
  String get financeFetchIcon => '取得圖示';

  @override
  String get financeAccountsCategories => '帳戶與分類';

  @override
  String get financeEditRate => '編輯匯率';

  @override
  String get financeNewRate => '新增匯率';

  @override
  String get financeFrom => '從';

  @override
  String get financeTo => '到';

  @override
  String get financeRate => '匯率';

  @override
  String financeRateHint(String from, String to) {
    return '1 $from = ? $to';
  }

  @override
  String get financeNoRates => '尚未設定匯率';

  @override
  String get financeNoExpenseData => '此期間無支出資料';

  @override
  String get financeUncategorized => '未分類';

  @override
  String get financeTotal => '合計';

  @override
  String get financeSelectDateRange => '選擇日期範圍';

  @override
  String get financeNoTransactionData => '此期間無交易資料';

  @override
  String financeReceivedAmount(String currency) {
    return '入帳金額 ($currency)';
  }

  @override
  String get financeReceivedAmountHelper => '對方帳戶幣別的入帳金額';

  @override
  String get financeNoteHint => '這筆是為了什麼？';

  @override
  String get financeFromAccount => '轉出帳戶';

  @override
  String get financeToAccount => '轉入帳戶';

  @override
  String get financeThisAccount => '此帳戶';

  @override
  String get commonThisRecord => '此記錄';

  @override
  String get financeBalanceAdjustment => '餘額調整';

  @override
  String get financeCatCreditCardPayment => '還信用卡';

  @override
  String get financeCatFixedDeposit => '定存到期';

  @override
  String get financeCatInternalTransfer => '內部轉帳';

  @override
  String get financeCatLoanRepayment => '還貸';

  @override
  String get financeCatInvestmentTransfer => '投資轉入';

  @override
  String get financeCatReimburse => '報帳';

  @override
  String get settingsAutoStart => '開機自動啟動';

  @override
  String get settingsApiEnabled => '本機 API 伺服器';

  @override
  String get settingsApiServer => 'API 伺服器設定';

  @override
  String settingsApiRunning(int port) {
    return '運行中，連接埠 $port';
  }

  @override
  String get settingsApiStopped => '已停止';

  @override
  String get settingsApiNeedCredentials => '監聽非 localhost 時需設定使用者名稱和密碼';

  @override
  String settingsApiRestarted(int port) {
    return 'API 伺服器已重啟，連接埠 $port';
  }

  @override
  String get settingsApiListenAddress => '監聽地址';

  @override
  String get settingsApiPort => '連接埠';

  @override
  String get settingsApiUsername => '使用者名稱';

  @override
  String get settingsApiPassword => '密碼';

  @override
  String get todoRecurrence => '重複';

  @override
  String get todoRecurrenceNone => '無';

  @override
  String todoRecurrenceEveryNDays(int n) {
    return '每隔 $n 天';
  }

  @override
  String todoRecurrenceMonthlyOnDay(int n) {
    return '每月 $n 日';
  }

  @override
  String todoRecurrenceYearlyOnDate(int month, int day) {
    return '每年 $month/$day';
  }

  @override
  String get todoNextOccurrence => '安排下次任務';

  @override
  String get intimacyActivePartners => '現役伴侶';

  @override
  String get intimacyPastPartners => '已分手伴侶';

  @override
  String get intimacyActiveToys => '現役玩具';

  @override
  String get intimacyRetiredToys => '退役玩具';

  @override
  String get intimacySortByRelationshipDate => '按交往時間';

  @override
  String get intimacySortByPurchaseDate => '按購買時間';

  @override
  String get intimacySortByUseCount => '按使用次數';

  @override
  String get listColumns => '欄數';

  @override
  String get listColumnsAuto => '自動';

  @override
  String listColumnsCount(int count) {
    return '$count 欄';
  }

  @override
  String get settingsSelectItem => '從左側清單中選擇一項';

  @override
  String get aiSectionTitle => '裝置端 AI';

  @override
  String get aiUseOnDevice => '使用裝置端 AI';

  @override
  String get aiUseOnDeviceDesc =>
      '預設關閉。借助本裝置內建的模型，在待辦、財務、體重和性生活頁面寫出簡短的總結與建議。任何內容都不會離開本裝置，結果也只儲存在本裝置上。';

  @override
  String get aiNotSupportedHere => '此平台不支援裝置端 AI。';

  @override
  String get aiStatusAvailable => '可以使用';

  @override
  String get aiStatusUnavailable => '本裝置不支援';

  @override
  String get aiStatusUnreachable => '無法存取裝置端模型';

  @override
  String get aiStatusUnknown => '裝置回報了本版本無法辨識的狀態';

  @override
  String get aiStatusDownloadable => '需要下載一次';

  @override
  String get aiStatusDownloading => '正在準備模型…';

  @override
  String get aiStatusNotEnabled => 'Apple Intelligence 已關閉';

  @override
  String get aiStatusUnsupportedApple =>
      '需要支援 Apple Intelligence 的 iOS 26 或 macOS 26';

  @override
  String get aiTurnOnAppleIntelligence =>
      '請在系統設定中開啟 Apple Intelligence，然後重新檢查。';

  @override
  String get aiCheckAgain => '重新檢查';

  @override
  String get aiDownload => '下載';

  @override
  String aiDownloadedBytes(String megabytes) {
    return '已下載 $megabytes MB';
  }

  @override
  String get aiDownloadNote => '模型由 Android 下載，不是本應用程式，而且只在你點「下載」時才開始。';

  @override
  String get aiPreferFast => '使用較快的模型';

  @override
  String get aiPreferFastBody => '回答來得更快，通常也更簡短。';

  @override
  String get aiModelStorageNote => '模型屬於 Android，與使用它的其他應用程式共用，因此無法在這裡刪除。';

  @override
  String get aiModelAppleNote => '模型屬於 Apple Intelligence，由系統管理。';

  @override
  String get aiTechnicalDetails => '技術詳情';

  @override
  String aiCoreVersion(String version) {
    return 'AICore $version';
  }

  @override
  String get aiCoreMissing => '本裝置未安裝 AICore。';

  @override
  String get aiGeneratedLabel => '在本裝置上生成——可能有誤';

  @override
  String get aiClearInsights => '清除已生成的洞察';

  @override
  String get aiClearInsightsBody => '它們只儲存在本裝置上，下次開啟頁面時會重新生成。';

  @override
  String get aiClearInsightsDone => '已清除生成的洞察';

  @override
  String get aiInsightTitle => 'AI 洞察';

  @override
  String get aiRegenerate => '重新生成';

  @override
  String get aiGenerating => '正在思考…';

  @override
  String aiGeneratedAt(String time) {
    return '生成於 $time';
  }

  @override
  String get aiInsightFailed => '模型這次沒能給出回答。';

  @override
  String get aiInsightSkipped => '模型拒絕對這些資料發表意見。';

  @override
  String get aiQuotaHint => '本裝置今天的模型使用次數已達上限，請明天再試。';

  @override
  String get aiForegroundHint => '模型運作時請讓應用程式保持在前景。';

  @override
  String get aiLanguageUnsupported => '裝置端模型無法使用這種語言寫作。';

  @override
  String get aiOpenSettings => '設定';

  @override
  String get aiFinanceFlow => '收入與支出';

  @override
  String get aiFinanceSubscriptions => '訂閱';

  @override
  String get aiTodoMorning => '今日計畫';

  @override
  String get aiTodoAfternoon => '今日進展';

  @override
  String get aiTodoEvening => '今日回顧與明日建議';

  @override
  String get aiIntimacyTrend => '趨勢';

  @override
  String get aiIntimacyBody => '身體狀況';

  @override
  String get aiIntimacyPartners => '伴侶與玩具';

  @override
  String get aiWeightTrend => '趨勢';

  @override
  String get aiWeightBody => '身體狀況';

  @override
  String get aiEstimateDisclaimer => '週期資訊是統計估算，不是醫療建議。';

  @override
  String get settingsUiStyle => '介面風格';

  @override
  String get settingsUiStyleDesc =>
      'Expressive 使用更圓潤的形狀、更粗的標題和懸浮導覽列。Material 3 為標準外觀，使用通欄導覽列。';

  @override
  String get settingsUiStyleMaterial3 => 'Material 3';

  @override
  String get settingsUiStyleExpressive => 'Expressive';

  @override
  String get settingsNavPlacement => '導覽列位置';

  @override
  String get settingsNavPlacementDesc =>
      '全部放在底部；寬螢幕（摺疊螢幕展開、平板、桌面）時放在側邊；或全部放在側邊（手機上不建議）。';

  @override
  String get settingsNavPlacementBottom => '全部底部';

  @override
  String get settingsNavPlacementSideOnWide => '寬螢幕側邊';

  @override
  String get settingsNavPlacementSide => '全部側邊';

  @override
  String get settingsRailSide => '側邊導覽列位置';

  @override
  String get settingsRailSideDesc => '側邊導覽列顯示在視窗的哪一側。';

  @override
  String get settingsRailSideLeft => '左側';

  @override
  String get settingsRailSideRight => '右側';

  @override
  String get backupModuleProfile => '個人資料';

  @override
  String get profileTitle => '個人資料';

  @override
  String get profileName => '名稱';

  @override
  String get profileNamePlaceholder => '設定你的名稱';

  @override
  String get profileEditHint => '名稱和頭像會在你的裝置間同步';

  @override
  String get profileChangeAvatar => '選擇頭像';

  @override
  String get profileRemoveAvatar => '移除';

  @override
  String get profileAvatarError => '無法使用此圖片';

  @override
  String get profileOpenSettings => '個人資料與設定';

  @override
  String get profileAdjustAvatar => '調整頭像';

  @override
  String get profileAvatarRotate => '旋轉';

  @override
  String get profileAvatarReset => '重設';

  @override
  String get profileAvatarEditorHint => '拖曳以移動，雙指縮放或捲動滑鼠滾輪以縮放。';

  @override
  String get aiGpuTitle => '本機模型使用 GPU';

  @override
  String get aiGpuDescription => '在支援的裝置上更快。如果 GPU 無法載入或執行模型，會自動改用 CPU，並記住這一點。';

  @override
  String get aiGpuUnavailable => '此裝置沒有經過驗證的 GPU 支援，本機模型在 CPU 上執行。';

  @override
  String get aiDiagnosticsCopy => '複製';

  @override
  String get aiDiagnosticsCopied => '已複製技術詳情';

  @override
  String get aiDiagnosticsNotIncluded => '此版本未包含';

  @override
  String get aiCustomModelAdd => '新增自訂模型';

  @override
  String get aiCustomModelRepository => 'Hugging Face 儲存庫';

  @override
  String get aiCustomModelRepositoryHint => 'owner/name 或 huggingface.co 連結';

  @override
  String get aiCustomModelList => '列出檔案';

  @override
  String get aiCustomModelNoFiles => '這個儲存庫沒有 GGUF 檔案。';

  @override
  String get aiCustomModelSplit => '分成多個檔案——不支援';

  @override
  String aiCustomModelListFailed(String reason) {
    return '無法列出這個儲存庫（$reason）';
  }

  @override
  String get aiCustomModelWarningTitle => '未經驗證的模型';

  @override
  String get aiCustomModelWarningBody =>
      '這個模型沒有在本應用程式中測試過。它可能無法載入、執行緩慢或記憶體不足，回答也可能品質差或出錯。';

  @override
  String aiCustomModelArchSupported(String architecture) {
    return '架構：$architecture——內建 llama.cpp 支援';
  }

  @override
  String aiCustomModelArchUnsupported(String architecture) {
    return '架構：$architecture——內建 llama.cpp 不支援，很可能無法載入';
  }

  @override
  String get aiCustomModelArchUnknown => '架構：未知——無法讀取檔案標頭';

  @override
  String aiCustomModelStorage(String size) {
    return '需要約 $size 儲存空間，執行時也需要差不多同樣多的可用記憶體';
  }

  @override
  String aiCustomModelLicense(String license) {
    return '授權：$license。遵守授權由你自行負責。';
  }

  @override
  String get aiCustomModelLicenseUnknown => '授權：未註明。請自行確認。';

  @override
  String get aiCustomModelAccept => '我了解這個模型不受支援';

  @override
  String get aiCustomModelBadge => '未驗證';

  @override
  String get aiCustomModelRemove => '從清單中移除';

  @override
  String get aiModelRename => '重新命名';

  @override
  String get aiModelAliasHint => '留空則使用自動產生的名稱';

  @override
  String get aiModelSave => '儲存';

  @override
  String get hwOpenToUpdate => '打開 MyDay 以更新';

  @override
  String get hwNoRecords => '還沒有記錄';

  @override
  String hwTodayAt(String time) {
    return '今天 $time';
  }

  @override
  String hwDaysAgo(String count) {
    return '$count 天前';
  }

  @override
  String get hwTodoNew => '新增';

  @override
  String hwTodoLeft(String count) {
    return '還剩 $count 項';
  }

  @override
  String hwTodoProgress(String done, String total) {
    return '已完成 $done/$total';
  }

  @override
  String get hwTodoTomorrow => '明天';

  @override
  String get hwTodoOverdue => '逾期';

  @override
  String get hwTodoAllDone => '全部完成';

  @override
  String get hwTodoNothing => '今天沒有安排';

  @override
  String get hwTodoScore => '今日評分';

  @override
  String get hwWeightTitle => '體重';

  @override
  String get hwWeightLog => '記錄';

  @override
  String get hwWeight30Days => '30 天';

  @override
  String get hwWeightNotLogged => '今天還沒記錄';

  @override
  String get hwFinanceAdd => '記一筆';

  @override
  String get hwFinanceExpense => '本月支出';

  @override
  String get hwFinanceIncome => '收入';

  @override
  String get hwFinanceNet => '結餘';

  @override
  String get hwFinanceTop => '最大支出';

  @override
  String hwFinanceBillsSoon(String count) {
    return '$count 筆訂閱即將扣款';
  }

  @override
  String get hwFinanceNoBills => '本週沒有扣款';

  @override
  String get hwFinanceUncategorized => '未分類';

  @override
  String get hwPrivateTitle => '私密';

  @override
  String get hwPrivateAdd => '記錄';

  @override
  String get hwPrivateDaysAgo => '天前';

  @override
  String get hwPrivateToday => '今天';

  @override
  String hwPrivateMonth(String count) {
    return '本月 $count 次';
  }

  @override
  String hwPrivateAvg(String minutes) {
    return '平均 $minutes 分鐘';
  }

  @override
  String hwPrivateCycleIn(String count) {
    return '週期預計 $count 天後';
  }

  @override
  String get hwPrivateCycleToday => '週期預計今天開始';

  @override
  String get hwTimerTitle => '計時器';

  @override
  String get hwTimerRunning => '進行中';

  @override
  String get hwTimerPaused => '已暫停';

  @override
  String hwTimerCount(String count) {
    return '次數 $count';
  }

  @override
  String get hwTimerStart => '開始';

  @override
  String get hwTimerResume => '繼續';

  @override
  String get hwTimerPause => '暫停';

  @override
  String get hwTimerFinish => '結束';

  @override
  String hwTimerLast(String ago, String minutes) {
    return '上次 $ago · $minutes 分鐘';
  }

  @override
  String hwTimerLastToday(String minutes) {
    return '上次 今天 · $minutes 分鐘';
  }

  @override
  String get hwTimerIdle => '未在計時';

  @override
  String get homeWidgetsTitle => '桌面小工具';

  @override
  String get homeWidgetsSubtitle => '每個小工具的字級和隱私';

  @override
  String get homeWidgetsHint =>
      '在桌面的小工具選擇器中新增小工具。核取方塊和計時器按鈕在 Android 及 iOS 17 以上可用；點按會在 MyDay 下次執行時儲存。';

  @override
  String get homeWidgetKindTodo => '待辦';

  @override
  String get homeWidgetKindWeight => '體重';

  @override
  String get homeWidgetKindFinance => '財務';

  @override
  String get homeWidgetKindPrivate => '私密記錄';

  @override
  String get homeWidgetKindTimer => '計時器';

  @override
  String get homeWidgetTextSize => '字級';

  @override
  String get homeWidgetPrivacy => '隱私';

  @override
  String get homeWidgetPrivacyShow => '顯示';

  @override
  String get homeWidgetPrivacyMask => '隱藏數值';

  @override
  String get homeWidgetPrivacyIcon => '只顯示圖示';

  @override
  String get homeWidgetPrivacyNote => '在 iOS 上，裝置鎖定時數值也會被隱藏。';
}
