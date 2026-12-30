// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get aiLocalPrivacyPolicy =>
      'ローカル AI モデル：Qwen3.5 0.8B/2B または Gemma 4 E2B（4bit）を Hugging Face から明示的にダウンロードできます。警告を確認したうえで、Hugging Face のリポジトリから GGUF モデルを選ぶこともできます。リポジトリの一覧表示、ファイル冒頭の読み取り、ダウンロードの際に IP アドレスが Hugging Face に伝わりますが、アプリの記録は送信されません。ファイルはリポジトリのコミットに固定された SHA-256 で検証され、この端末にのみ保存され、同期・バックアップ・ZIP エクスポートの対象外です。推論は端末のプロセッサで行われ、GPU はオンにした場合だけ使います。プロンプトはサーバーに送信されません。ファイルを削除しても生成済みの内容は残ります。モデルが自動でダウンロードされることはありません。';

  @override
  String get webdavPrivacyTitle => 'WebDAV のプライバシー通知';

  @override
  String get webdavPrivacyIntro => '同期を有効にする前に、送信されるデータを確認してください。';

  @override
  String get webdavPrivacyData => '同期されるデータ';

  @override
  String get webdavPrivacyOptional => '参照される画像';

  @override
  String get webdavPrivacyDestination => '設定したサーバー';

  @override
  String get webdavPrivacyEncryption => 'サーバー上の保存';

  @override
  String get webdavPrivacyTransport => '接続の安全性';

  @override
  String get webdavPrivacyHttps =>
      'HTTPS は転送中のデータを暗号化します。サーバー管理者は保存されたデータを読めます。';

  @override
  String get webdavPrivacyHttp =>
      'HTTP は接続を暗号化しません。データと認証情報が漏れる可能性があります。プライベートネットワークだけでは暗号化されません。';

  @override
  String get webdavPrivacyNoThirdParties => '同期データは設定した WebDAV サーバーにのみ送信されます。';

  @override
  String get webdavPrivacyConfirm => '理解して続行';

  @override
  String get webdavPrivacyInventory => 'タスク、家計、親密な記録、体重、為替レートとプロフィール';

  @override
  String get webdavPrivacyImages => '参照される写真とプロフィール画像';

  @override
  String get webdavPrivacyPlaintext =>
      'JSON 記録と画像はアプリによって暗号化されません。サーバーのアクセス権が閲覧できる人を決めます。';

  @override
  String get webdavPrivacyPaused => 'この端末でプライバシー通知を確認するまで同期は一時停止します。';

  @override
  String get webdavPrivacyReview => '通知を確認';

  @override
  String get aiSourceTitle => 'AI のソースとモデル';

  @override
  String get aiSourceAuto => '自動（システム AI）';

  @override
  String get aiSourceSystem => 'システム AI';

  @override
  String get aiSourceNeedsPreparation => '使用前にモデルを準備してください';

  @override
  String get aiLocalModels => 'ローカルモデル';

  @override
  String get aiModelInstalled => 'インストール済み';

  @override
  String get aiModelDownloading => 'ダウンロード中';

  @override
  String get aiModelVerifying => '検証中';

  @override
  String get aiModelFailed => 'モデル操作に失敗しました。空き容量と接続を確認して再試行してください。';

  @override
  String get aiModelNotInstalled => '未インストール';

  @override
  String get aiModelVerify => '検証';

  @override
  String get aiModelRemove => 'モデルファイルを削除';

  @override
  String get aiModelRemoveBody => 'ダウンロードしたモデルファイルのみ削除します。モデルの記録と生成履歴は残ります。';

  @override
  String get aiSourceClearBody =>
      'AI ソースが変更されました。以前のソースで生成した内容を削除しますか？保持すると既存の内容が残ります。';

  @override
  String get aiSourceKeep => '既存の内容を保持';

  @override
  String get aiActionCancel => 'キャンセル';

  @override
  String get appTitle => 'MyDay!!!!!';

  @override
  String get navTodo => 'ToDo';

  @override
  String get navFinance => '家計';

  @override
  String get navWeight => '体重';

  @override
  String get navIntimacy => 'プライベート';

  @override
  String get navSettings => '設定';

  @override
  String get todoSectionDaily => '毎日';

  @override
  String get todoSectionRoutine => '日課';

  @override
  String get todoSectionWork => '仕事';

  @override
  String get todoAddTask => 'タスクを追加';

  @override
  String get todoEditTask => 'タスクを編集';

  @override
  String get todoTitle => 'タイトル';

  @override
  String get todoNote => 'メモ';

  @override
  String get todoNoteHint => '任意のメモを追加';

  @override
  String get todoSubtasks => 'サブタスク';

  @override
  String get todoAddSubtask => 'サブタスクを追加';

  @override
  String get todoReminderTime => 'リマインダー時間';

  @override
  String get todoNoTasks => 'タスクなし';

  @override
  String get todoType => '種類';

  @override
  String get todoEmoji => '絵文字';

  @override
  String get todoDailyTask => '毎日';

  @override
  String get todoRoutineTask => '日課（1回）';

  @override
  String get todoWorkTask => '仕事（1回）';

  @override
  String todoCreatedDate(String date) {
    return '作成日：$date';
  }

  @override
  String todoStartDate(String date) {
    return '開始日：$date';
  }

  @override
  String todoDeletedDate(String date) {
    return '削除日：$date';
  }

  @override
  String get todoPermanentDelete => '完全に削除';

  @override
  String get todoPermanentDeleteConfirm => 'このタスクとその履歴を完全に削除します。続行しますか？';

  @override
  String get todoMorningReminder => '朝のプランリマインダー';

  @override
  String get todoCompletionReminder => '完了チェックリマインダー';

  @override
  String get todoSetReminder => 'リマインダーを設定';

  @override
  String get todoClearReminder => 'クリア';

  @override
  String todoReminderSet(String time) {
    return 'リマインダー設定済み：$time';
  }

  @override
  String get todoCompleted => '完了';

  @override
  String get todoDueDate => '期限';

  @override
  String get todoSetDueDate => '期限を設定（任意）';

  @override
  String get todoCustomEmoji => 'カスタム絵文字';

  @override
  String get todoCustomEmojiHint => '絵文字を入力';

  @override
  String get todoSuggestedIcons => 'おすすめのアイコン';

  @override
  String get todoEditSubtask => 'サブタスクを編集';

  @override
  String todoSubtasksProgress(int done, int total) {
    return 'サブタスク：$done/$total';
  }

  @override
  String todoTaskDue(String date) {
    return '締切：$date';
  }

  @override
  String todoTaskNote(String note) {
    return 'メモ：$note';
  }

  @override
  String get todoThisTask => 'このタスク';

  @override
  String get financeTitle => '家計';

  @override
  String get financeMonthlyExpense => '月間支出';

  @override
  String get financeTotalAssets => '総資産';

  @override
  String financeMissingRateWarning(String pairs) {
    return '為替レート未設定: $pairs(1:1で換算)';
  }

  @override
  String get financeAccounts => '口座';

  @override
  String get financeCategories => 'カテゴリ';

  @override
  String get financeTrends => 'トレンド';

  @override
  String get financeAnalysis => '分析';

  @override
  String get financeExchangeRates => '為替レート';

  @override
  String get financeRefreshRates => 'レートを更新';

  @override
  String get financeAddTransaction => '取引を追加';

  @override
  String get financeEditTransaction => '取引を編集';

  @override
  String get financeExpense => '支出';

  @override
  String get financeIncome => '収入';

  @override
  String get financeTransfer => '振替';

  @override
  String get financeAmount => '金額';

  @override
  String get financeNote => 'メモ';

  @override
  String get financeCategory => 'カテゴリ';

  @override
  String get financeAccount => '口座';

  @override
  String get financeAccountPickerSettings => '取引の口座リスト';

  @override
  String get financeAccountPickerGroupByType => '口座タイプでグループ化';

  @override
  String get financeAccountPickerCustomOrder => 'カスタム口座順';

  @override
  String get financeAccountPickerMoreAccounts => 'さらに表示に入れる口座';

  @override
  String get financeAccountPickerMoreDescription =>
      'チェックした口座は取引の口座選択で非表示になり、さらに表示をタップすると表示されます。';

  @override
  String get financeAccountPickerMore => 'さらに表示';

  @override
  String financeAccountPickerShowMore(int count) {
    return 'さらに表示（$count）';
  }

  @override
  String get financeCurrency => '通貨';

  @override
  String get financeDate => '日付';

  @override
  String get financeNoTransactions => '取引なし';

  @override
  String get financeAddAccount => '口座を追加';

  @override
  String get financeAddCategory => 'カテゴリを追加';

  @override
  String get financeEditCategory => 'カテゴリを編集';

  @override
  String get financeName => '名前';

  @override
  String get financeExpiry => '有効期限';

  @override
  String get financeSecurityCode => 'セキュリティコード';

  @override
  String get financeEmoji => '絵文字';

  @override
  String get financeCategoryHintExpense => '例: 食費、交通費';

  @override
  String get financeCategoryHintIncome => '例: 給料、投資';

  @override
  String get financeThisTransaction => 'この取引';

  @override
  String get financeNoAccounts => '口座なし';

  @override
  String get financeNoCategories => 'カテゴリなし';

  @override
  String get financeByYear => '年別';

  @override
  String get financeByMonth => '月別';

  @override
  String get financeByDay => '日別';

  @override
  String get financeCustomRange => 'カスタム範囲';

  @override
  String get financeExpenseTrend => '支出推移';

  @override
  String get financeIncomeTrend => '収入推移';

  @override
  String get financeAssetsTrend => '資産推移';

  @override
  String get financeThisCategory => 'このカテゴリ';

  @override
  String financeNoCategoriesOfType(String type) {
    return '$typeカテゴリなし';
  }

  @override
  String get financeImportDefaults => 'デフォルトをインポート';

  @override
  String get financeCatFood => '食費';

  @override
  String get financeCatTransport => '交通費';

  @override
  String get financeCatShopping => '買い物';

  @override
  String get financeCatRent => '家賃';

  @override
  String get financeCatDigital => 'デジタル';

  @override
  String get financeCatEntertainment => '娯楽';

  @override
  String get financeCatHealthcare => '医療';

  @override
  String get financeCatEducation => '教育';

  @override
  String get financeCatSalary => '給料';

  @override
  String get financeCatBonus => 'ボーナス';

  @override
  String get financeCatInvestment => '投資';

  @override
  String get financeCatFreelance => 'フリーランス';

  @override
  String get intimacyTitle => 'プライベート記録';

  @override
  String get intimacyNewRecord => '新規記録';

  @override
  String get intimacyEditRecord => '記録を編集';

  @override
  String get intimacySolo => 'ソロ';

  @override
  String get intimacyPartner => 'パートナー';

  @override
  String get intimacyPartners => 'パートナー';

  @override
  String get intimacyAddPartner => 'パートナーを追加';

  @override
  String get intimacyEditPartner => 'パートナーを編集';

  @override
  String get intimacyToys => 'トイ';

  @override
  String get intimacyAddToy => 'トイを追加';

  @override
  String get intimacyEditToy => 'トイを編集';

  @override
  String get intimacyPleasure => '満足度';

  @override
  String get intimacyDuration => '時間';

  @override
  String get intimacyThrustCount => '挿入回数';

  @override
  String get intimacyThrustCountShort => '回数';

  @override
  String get intimacyThrustCountHint => '任意。概算は x100、正確な記録は x1 を選択。';

  @override
  String get intimacyAvgPleasure => '平均満足度';

  @override
  String get intimacyAvgDuration => '平均時間';

  @override
  String get intimacyThrustRate => '挿入ペース';

  @override
  String get intimacyAvgThrustRate => '平均挿入ペース';

  @override
  String get intimacyLocation => '場所（任意）';

  @override
  String get intimacyNotes => 'メモ（任意）';

  @override
  String get intimacyOrgasm => 'オーガズムあり？';

  @override
  String get intimacyWatchedPorn => 'ポルノ視聴？';

  @override
  String get intimacyUsedCondom => 'コンドーム使用？';

  @override
  String get intimacyUsedCondomStatus => 'コンドーム使用';

  @override
  String get intimacyTimer => 'タイマー';

  @override
  String get intimacyNoRecords => '記録なし';

  @override
  String get intimacyNoPartners => 'パートナーなし';

  @override
  String get intimacyNoToys => 'トイなし';

  @override
  String get intimacyNoPartnersHint => 'パートナーなし — 設定から追加してください';

  @override
  String get intimacyShowAll => 'すべて表示';

  @override
  String get intimacyShowAllRecords => 'すべての記録を表示';

  @override
  String get intimacyAllRecords => '全記録';

  @override
  String get intimacyStart => '開始';

  @override
  String get intimacyPause => '一時停止';

  @override
  String get intimacyResume => '再開';

  @override
  String get intimacyStopSave => '停止して保存';

  @override
  String get intimacyReset => 'リセット';

  @override
  String get intimacyTimerStartedAt => '開始時刻';

  @override
  String get intimacyTimerHistory => '履歴';

  @override
  String get intimacyTimerRestore => '復元';

  @override
  String get intimacyTimerRestoreConfirmTitle => 'このタイマーを復元しますか？';

  @override
  String get intimacyTimerRestoreConfirmMessage =>
      '現在のタイマーをこの履歴で置き換え、この履歴から削除します。';

  @override
  String get intimacyTimerClearHistory => 'クリア';

  @override
  String get intimacyTimerRetention3d => '3日間';

  @override
  String get intimacyTimerRetention7d => '7日間';

  @override
  String get intimacyTimerRetention14d => '14日間';

  @override
  String get intimacyTimerRetentionForever => '永久';

  @override
  String get intimacyTimerKeepScreenAwake => '画面をオンのままにする';

  @override
  String get intimacyTimerKeepScreenAwakeDesc => 'この端末のタイマー設定として記憶します。';

  @override
  String get intimacyThrustUndoHint => '直近100回を取り消す';

  @override
  String get intimacyRecordDetail => '記録の詳細';

  @override
  String get intimacyThrustTimeline => '回数の推移';

  @override
  String get intimacyThrustTimelineSmoothed => '平滑化';

  @override
  String get intimacyThrustTimelineMinutes => '分';

  @override
  String get intimacyNotRecorded => '未記録';

  @override
  String get intimacyDetailLocation => '場所';

  @override
  String get intimacyDetailNotes => 'メモ';

  @override
  String get intimacyOrgasmStatus => 'オーガズム';

  @override
  String get intimacyWatchedPornStatus => 'ポルノ視聴';

  @override
  String get intimacyManage => '管理';

  @override
  String get intimacyModuleVisible => '表示中';

  @override
  String get intimacyModuleHidden => '非表示';

  @override
  String get intimacySortNewest => '新しい順';

  @override
  String get intimacySortOldest => '古い順';

  @override
  String get intimacySortPleasure => '快感度順';

  @override
  String get intimacySortDuration => '時間順';

  @override
  String get intimacyFilterAll => 'すべて';

  @override
  String get intimacyFilterSolo => 'ソロ';

  @override
  String get intimacyFilterPartnered => 'パートナーと';

  @override
  String get intimacyFilterOrgasm => 'オーガズムあり';

  @override
  String get intimacyFilterNoOrgasm => 'オーガズムなし';

  @override
  String get intimacyExportCsv => 'CSVエクスポート';

  @override
  String get intimacyExportCsvSuccess => 'CSVエクスポート完了';

  @override
  String get intimacyExportCsvEmpty => 'エクスポートする記録がありません';

  @override
  String get intimacyStartDate => '交際開始';

  @override
  String get intimacyEndDate => '交際終了';

  @override
  String get intimacyPurchaseDate => '購入日';

  @override
  String get intimacyRetiredDate => '引退日';

  @override
  String get intimacyBreakUp => '別れる';

  @override
  String get intimacyRetire => '引退';

  @override
  String get intimacyBody => 'ボディ';

  @override
  String get intimacyTabRecords => '記録';

  @override
  String get intimacyBodyMeasurements => '身体サイズ';

  @override
  String get intimacyBodyMeasurementsFromWeight =>
      '各項目について体重モジュールの最新の測定値を表示します';

  @override
  String get intimacyBodyWeightSyncWarningTitle => '体重モジュールと同期';

  @override
  String get intimacyBodyWeightSyncWarning =>
      'ここでの変更は体重モジュールと同期され、新しい体重記録が作成されます。';

  @override
  String get intimacyBodyDontRemindAgain => '今後表示しない';

  @override
  String get intimacyBodyDontRemindAgainDesc => 'サイズ変更で新しい体重記録を作成する際の警告を表示しません';

  @override
  String get intimacyBodyUnderbust => 'アンダーバスト';

  @override
  String get intimacyBraSize => 'ブラサイズ';

  @override
  String get intimacyBraStandard => 'サイズ規格';

  @override
  String get intimacyBraStandardEu => 'EU / EN 13402';

  @override
  String get intimacyBraStandardFrEs => 'フランス / スペイン';

  @override
  String get intimacyBraStandardJp => '日本 / JIS';

  @override
  String get intimacyBraStandardUk => 'イギリス';

  @override
  String get intimacyBraStandardUs => 'アメリカ';

  @override
  String get intimacyBraStandardAuNz => 'オーストラリア / ニュージーランド';

  @override
  String get intimacyBraEstimatedSize => '推定サイズ';

  @override
  String get intimacyBraOutOfRange => '対応サイズ範囲外です';

  @override
  String get intimacyBraEstimateDisclaimer =>
      '計算結果はあくまで推定サイズです。実際のフィット感はブランド、デザイン、測定方法によって異なる場合があります。';

  @override
  String get intimacyBraUsVariance =>
      'アメリカのカップ表記はブランドによって大きく異なるため、結果は目安としてください。';

  @override
  String get intimacyBraHelpTitle => 'ブラサイズの計算方法';

  @override
  String get intimacyBraHelpEu =>
      'EN 13402 ではアンダーバストを最も近い5cm刻みのバンド（58–62 → 60、63–67 → 65 など）に丸めます。カップはトップバストとアンダーバストの差で決まり、10–12cm → AA、以降2cmごとに1カップ上がり、26–28cm → H です。';

  @override
  String get intimacyBraHelpFrEs =>
      'フランス / スペインは EU のカップを使い、バンド番号は EU に15を加えた値です（EU 70 → 85、EU 75 → 90、EU 80 → 95）。';

  @override
  String get intimacyBraHelpJp =>
      '日本 / JIS はアンダーバストを最も近い5cm刻みに丸め、カップは約2.5cmごとに1段階上がります（10.0cm → A、12.5cm → B、15.0cm → C など、各段階は約±1.25cm）。サイズは C75 のようにカップを先に表記します。';

  @override
  String get intimacyBraHelpUk =>
      'イギリスのバンドは EU バンドから換算します（EU 60 → 28、65 → 30、70 → 32、75 → 34、80 → 36）。カップは差が約1インチ増えるごとに1段階上がります：1インチ → A、2 → B、3 → C、4 → D、5 → DD、6 → E、7 → F、8 → FF、9 → G、10 → GG、11 → H。';

  @override
  String get intimacyBraHelpUs =>
      'アメリカはイギリスと同じバンド番号を使い、カップは A、B、C、D、DD/E、DDD/F、G、H、I、J、K の順で、差が約1インチ増えるごとに1段階上がります。表記はブランドによって大きく異なります。';

  @override
  String get intimacyBraHelpAuNz =>
      'オーストラリア / ニュージーランドはイギリスのカップを使い、バンドはドレスサイズ表記です（UK 30 → 8、32 → 10、34 → 12、36 → 14）。';

  @override
  String get intimacyCycleTitle => '生理周期';

  @override
  String get intimacyCycleEnable => '生理周期の記録を有効にする';

  @override
  String get intimacyCycleAddStart => '生理開始日を追加';

  @override
  String get intimacyCycleStartHint =>
      '生理開始日は持続的な出血が始まった最初の日です。単発の少量出血は開始日として記録しないでください。';

  @override
  String get intimacyCycleStartDates => '生理開始日';

  @override
  String get intimacyCycleActualStart => '実際の開始日';

  @override
  String get intimacyCyclePredictedStart => '予測開始日';

  @override
  String get intimacyCyclePhaseMenstrual => '月経期';

  @override
  String get intimacyCyclePhaseFollicular => '卵胞期';

  @override
  String get intimacyCyclePhaseLuteal => '黄体期';

  @override
  String get intimacyCycleFertileWindow => '妊娠しやすい期間';

  @override
  String get intimacyCycleOvulation => '排卵日';

  @override
  String get intimacyCycleEstimatedSuffix => '（推定）';

  @override
  String intimacyCycleLength(int days) {
    return '推定周期：$days日';
  }

  @override
  String get intimacyCycleDisclaimer =>
      '周期と排卵日は記録データから生成された推定値です。避妊方法や医学的助言として使用しないでください。';

  @override
  String get intimacyCycleShowOnCalendarUser => 'ホームのカレンダーに自分の周期を表示';

  @override
  String get intimacyCycleShowOnCalendarPartner => 'ホームのカレンダーにこのパートナーの周期を表示';

  @override
  String get intimacyCycleMe => '自分';

  @override
  String get intimacyPsiSection => 'ペニス測定値';

  @override
  String get intimacyPsiErectLength => '勃起時の長さ';

  @override
  String get intimacyPsiBaseCircumference => '根元の周囲長';

  @override
  String get intimacyPsiFrontCircumference => '先端側の周囲長';

  @override
  String get intimacyPsiValue => 'PSI';

  @override
  String get intimacyPsiExplanation =>
      'PSI は形状を円錐台として近似して計算するサイズ参考指数です。個人的な記録と比較のためのものであり、健康、機能、魅力、性的能力を表すものではありません。';

  @override
  String get intimacyPsiReference =>
      '成人ペニスの長さ・周囲長の統計参考文献：王存同ほか「中国と諸外国における成人陰茎の長さと周囲長の系統的分析と比較研究」中国性科学、2020年、第29巻第9号、143–148頁。PSI の計算式自体はこの文献に由来するものではありません。';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsGeneral => '一般';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsTheme => 'テーマ';

  @override
  String get settingsWeekStartDay => '週の開始曜日';

  @override
  String get settingsThemeSystem => 'システム';

  @override
  String get settingsThemeLight => 'ライト';

  @override
  String get settingsThemeDark => 'ダーク';

  @override
  String get settingsPrivacy => 'プライバシー';

  @override
  String get settingsIntimacyModule => 'プライベートモジュール';

  @override
  String get settingsData => 'データ';

  @override
  String get settingsStorageLocation => '保存場所';

  @override
  String get settingsStoragePathHint => 'データ保存先のディレクトリパスを入力。空欄でデフォルトを使用。';

  @override
  String get settingsDirectoryPath => 'ディレクトリパス';

  @override
  String get settingsResetDefault => 'デフォルトに戻す';

  @override
  String get settingsResetDefaultLocation => 'デフォルトの保存場所に戻しました';

  @override
  String get settingsStoragePathUpdated => '保存場所を更新しました';

  @override
  String get settingsOpenDataFolder => 'データフォルダを開く';

  @override
  String get settingsOpenDataFolderDesc => 'アプリケーションデータディレクトリを開く';

  @override
  String get settingsWebDAVSync => 'WebDAV 同期';

  @override
  String get settingsWebDAVNotConfigured => '未設定';

  @override
  String get settingsWebDAVConfigured => '設定済み';

  @override
  String get settingsWebDAVServerURL => 'サーバーURL';

  @override
  String get settingsWebDAVUsername => 'ユーザー名';

  @override
  String get settingsWebDAVPassword => 'パスワード';

  @override
  String get settingsWebDAVRemotePath => 'リモートパス';

  @override
  String get settingsWebDAVTestConnection => '接続テスト';

  @override
  String get settingsWebDAVConnectionSuccess => '接続成功';

  @override
  String get settingsWebDAVConnectionFailed => '接続失敗';

  @override
  String get settingsWebDAVSyncNow => '今すぐ同期';

  @override
  String get settingsWebDAVAutoSync => '自動同期';

  @override
  String get settingsWebDAVAutoSyncDesc => '編集後やアプリ復帰時に自動で同期します';

  @override
  String get settingsWebDAVSyncing => '同期中…';

  @override
  String get settingsWebDAVSyncSuccess => '同期完了';

  @override
  String get settingsWebDAVSyncFailed => '同期失敗';

  @override
  String get settingsWebDAVAutoSyncFailed => '自動同期失敗';

  @override
  String get settingsWebDAVAutoSyncConflict => '自動同期で競合を検出';

  @override
  String get settingsWebDAVLastSuccess => '前回の同期成功';

  @override
  String get settingsWebDAVConflictTitle => '同期の競合';

  @override
  String get settingsWebDAVConflictDesc =>
      '以下のレコードがローカルとリモートの両方で変更されています。それぞれ保持するバージョンを選択してください：';

  @override
  String get settingsWebDAVKeepLocal => 'ローカルを保持';

  @override
  String get settingsWebDAVKeepRemote => 'リモートを保持';

  @override
  String get settingsWebDAVConflictApply => '適用';

  @override
  String get settingsWebDAVNextcloud => 'Nextcloud プリセット';

  @override
  String settingsWebDAVSyncImageWarnings(int count) {
    return '同期完了（画像$count件の転送に失敗）';
  }

  @override
  String get settingsWebDAVForceUpload => '強制アップロード';

  @override
  String get settingsWebDAVForceDownload => '強制ダウンロード';

  @override
  String get settingsWebDAVForceUploadConfirmTitle => '強制アップロードしますか？';

  @override
  String get settingsWebDAVForceUploadConfirmBody =>
      'リモートのデータと画像をローカルの内容で上書きします。前回の同期以降のリモートの変更は失われます。';

  @override
  String get settingsWebDAVForceDownloadConfirmTitle => '強制ダウンロードしますか？';

  @override
  String get settingsWebDAVForceDownloadConfirmBody =>
      'ローカルのデータと画像をリモートの内容で置き換えます。前回の同期以降のローカルの変更は失われます。';

  @override
  String get syncPhaseConnecting => '接続中…';

  @override
  String syncPhaseDownloadingData(String file, int current, int total) {
    return '$file をダウンロード中（$current/$total）';
  }

  @override
  String syncPhaseMerging(String file) {
    return '$file をマージ中…';
  }

  @override
  String syncPhaseUploadingData(String file) {
    return '$file をアップロード中…';
  }

  @override
  String syncPhaseUploadingImages(int current, int total) {
    return '画像をアップロード中（$current/$total）';
  }

  @override
  String syncPhaseDownloadingImages(int current, int total) {
    return '画像をダウンロード中（$current/$total）';
  }

  @override
  String get settingsWebDAVCustom => 'カスタムサーバー';

  @override
  String get settingsImportExport => 'インポート/エクスポート';

  @override
  String get settingsExportJSON => 'データをエクスポート';

  @override
  String get settingsExportCSV => 'CSV エクスポート';

  @override
  String get csvExportFinance => '財務 CSV エクスポート';

  @override
  String get csvExportFinanceDesc => '財務取引を平文で出力';

  @override
  String get csvExportIntimacy => 'プライベート CSV エクスポート';

  @override
  String get csvExportIntimacyDesc => 'プライベート記録を平文で出力';

  @override
  String get csvExportWeight => '体重 CSV エクスポート';

  @override
  String get csvExportWeightDesc => '体重記録を平文で出力';

  @override
  String get settingsExportSuccess => 'エクスポート成功';

  @override
  String get settingsExportFailed => 'エクスポート失敗';

  @override
  String get settingsImportSuccess => 'インポート成功';

  @override
  String get settingsImportFailed => 'インポート失敗';

  @override
  String get settingsImportUnsupportedType =>
      '対応していないファイル形式です。.zip、.json、または .csv ファイルを選択してください。';

  @override
  String get settingsImportConfirm => 'すべてのデータが置き換えられます。続行しますか？';

  @override
  String get settingsExportCSVWarning => 'CSVデータは平文でエクスポートされます。続行しますか？';

  @override
  String get settingsAbout => '情報';

  @override
  String get settingsAboutTitle => 'MyDay!!!!! について';

  @override
  String get commonSave => '保存';

  @override
  String get commonDiscard => '破棄';

  @override
  String get commonDiscardChangesTitle => '変更を破棄しますか？';

  @override
  String get commonDiscardChangesMessage => '保存されていない変更があります。破棄して閉じますか？';

  @override
  String get commonCancel => 'キャンセル';

  @override
  String get commonDelete => '削除';

  @override
  String get commonEdit => '編集';

  @override
  String get commonAdd => '追加';

  @override
  String get commonDate => '日付';

  @override
  String get commonConfirm => '確認';

  @override
  String get commonYes => 'はい';

  @override
  String get commonNo => 'いいえ';

  @override
  String get commonOk => 'OK';

  @override
  String get commonClose => '閉じる';

  @override
  String get commonName => '名前';

  @override
  String get commonEmojiOptional => '絵文字（任意）';

  @override
  String get commonOptional => '任意';

  @override
  String commonDeleteConfirm(String item) {
    return '$itemを削除しますか？';
  }

  @override
  String commonMinutes(int count) {
    return '$count分';
  }

  @override
  String get settingsExportSection => 'エクスポート';

  @override
  String get settingsImportSection => 'インポート';

  @override
  String get settingsExportFullBackup => '全データの完全バックアップ';

  @override
  String get settingsExportJSONPlaintext => '全データがZIPアーカイブとしてエクスポートされます';

  @override
  String get settingsExportCSVPlaintext => '財務取引を平文で出力';

  @override
  String get settingsImportRestore => 'ZIP または JSON バックアップから復元';

  @override
  String get settingsImportData => 'データをインポート';

  @override
  String get csvImportFinance => '財務 CSV インポート';

  @override
  String get csvImportFinanceDesc => 'CSV から取引をマージ（既存データは上書きされません）';

  @override
  String get csvImportIntimacy => 'プライベート CSV インポート';

  @override
  String get csvImportIntimacyDesc => 'CSV から記録をマージ（既存データは上書きされません）';

  @override
  String get csvImportConfirm => 'CSV データは既存の記録にマージされます。続行しますか？';

  @override
  String csvImportSuccess(int count) {
    return '$count 件のレコードをインポートしました';
  }

  @override
  String get csvImportFailed => 'CSV インポート失敗';

  @override
  String get csvImportEmpty => 'CSV に有効なレコードが見つかりません';

  @override
  String get csvTemplate => 'CSV テンプレート';

  @override
  String get csvTemplateFinance => '財務テンプレートをダウンロード';

  @override
  String get csvTemplateIntimacy => 'プライベートテンプレートをダウンロード';

  @override
  String get csvTemplateSaved => 'テンプレートを保存しました';

  @override
  String get settingsWebDAVDisconnect => '接続解除';

  @override
  String get settingsWebDAVConfigSaved => '設定を保存しました';

  @override
  String get settingsWebDAVConfigRemoved => '設定を削除しました';

  @override
  String get commonDontAskMinutes => '5分間確認しない';

  @override
  String get intimacyHideConfirm => 'モジュールを非表示にしてもデータは削除されません。いつでも再度有効にできます。';

  @override
  String get settingsLicense => 'ライセンス (GPLv3)';

  @override
  String get settingsLicenses => 'オープンソースライセンス';

  @override
  String get settingsPrivacyPolicy => 'プライバシーポリシー';

  @override
  String get settingsDesktop => 'デスクトップ';

  @override
  String get settingsMinimizeToTray => 'トレイに最小化';

  @override
  String get settingsCloseToTray => 'トレイに閉じる';

  @override
  String get financeBankPresets => '銀行プリセット';

  @override
  String get financeBankSearch => '銀行またはアプリを検索…';

  @override
  String get financeBankNoResults => '該当する銀行が見つかりません';

  @override
  String get financeDataUnreadableTitle => '財務データを読み取れません';

  @override
  String get financeDataUnreadableMessage =>
      '財務ファイルは存在しますが、有効なデータではありません。元のファイルを上書きしないよう編集を無効にしました。バックアップを復元するか破損したファイルを置き換えてから再試行してください。';

  @override
  String get financeDataRetry => '再試行';

  @override
  String get financeDataWriteBlocked =>
      '財務データを読み取れないため、既存ファイルを保護するため保存をブロックしました。';

  @override
  String get intimacyDataUnreadableTitle => 'プライベート記録データを読み取れません';

  @override
  String get intimacyDataUnreadableMessage =>
      'プライベート記録ファイルは存在しますが、有効なデータではありません。元のファイルを上書きしないよう編集を無効にしました。バックアップを復元するか破損したファイルを置き換えてから再試行してください。';

  @override
  String get intimacyDataRetry => '再試行';

  @override
  String get intimacyDataWriteBlocked =>
      'プライベート記録データを読み取れないため、既存ファイルを保護するため保存をブロックしました。';

  @override
  String get weightDataUnreadableTitle => '体重データを読み取れません';

  @override
  String get weightDataUnreadableMessage =>
      '体重ファイルは存在しますが、有効なデータではありません。元のファイルを上書きしないよう編集を無効にしました。バックアップを復元するか破損したファイルを置き換えてから再試行してください。';

  @override
  String get weightDataRetry => '再試行';

  @override
  String get weightDataWriteBlocked =>
      '体重データを読み取れないため、既存ファイルを保護するため保存をブロックしました。';

  @override
  String get todoDataUnreadableTitle => 'ToDoデータを読み取れません';

  @override
  String get todoDataUnreadableMessage =>
      'ToDoファイルは存在しますが、有効なデータではありません。元のファイルを上書きしないよう編集を無効にしました。バックアップを復元するか破損したファイルを置き換えてから再試行してください。';

  @override
  String get todoDataRetry => '再試行';

  @override
  String get todoDataWriteBlocked =>
      'ToDoデータを読み取れないため、既存ファイルを保護するため保存をブロックしました。';

  @override
  String get financeSubscriptions => 'サブスクリプション';

  @override
  String get financeSubscription => 'サブスク';

  @override
  String get financeAddSubscription => 'サブスクを追加';

  @override
  String get financeEditSubscription => 'サブスクを編集';

  @override
  String get financeStartDate => '開始日';

  @override
  String get financeTrialDays => '試用日数';

  @override
  String get financeBillingCycle => '請求サイクル';

  @override
  String get financeBillingCycleMonthly => '月次';

  @override
  String get financeBillingCycleYearly => '年次';

  @override
  String financeEveryXMonths(int count) {
    return '$count ヶ月ごと';
  }

  @override
  String financeEveryXYears(int count) {
    return '$count 年ごと';
  }

  @override
  String get financeBillingDay => '請求日';

  @override
  String get financeBillingMonth => '請求月';

  @override
  String get financeMonthlyDue => '月額';

  @override
  String get financeMonthlyAvg => '月平均';

  @override
  String get financeYearlyAvg => '年平均';

  @override
  String get financeNoSubscriptions => 'サブスクなし';

  @override
  String get financeActiveSubscriptions => '有効';

  @override
  String get financeHistoricalSubscriptions => '履歴';

  @override
  String get financeCancelSubscription => 'サブスクを解約';

  @override
  String get financeCancelImmediate => '今すぐ解約';

  @override
  String get financeCancelAtExpiry => '期限で解約';

  @override
  String get financeNextBilling => '次の請求';

  @override
  String get financeExpiryDate => '有効期限';

  @override
  String get financeTotalSpent => '累計支出';

  @override
  String get financeImportHistory => '過去の取引をインポート';

  @override
  String get financeImportHistoryDesc => '開始日が今日より前です。過去の取引をインポートしますか？';

  @override
  String get financeThisSubscription => 'このサブスク';

  @override
  String financeCancelledOn(String date) {
    return '$date に解約済み';
  }

  @override
  String get financeInterval => '間隔';

  @override
  String get financeImage => '画像';

  @override
  String get financePickImage => '画像を選択';

  @override
  String get financeChangeImage => '変更';

  @override
  String get financeUpcomingRenewals => '更新予定';

  @override
  String get financeSubscriptionReminder => 'サブスクリプションリマインダー';

  @override
  String get financeReminderTime => '通知時刻';

  @override
  String get financeReminderEnabled => '更新予定のサブスクリプションを通知';

  @override
  String financeSubscriptionDueSoon(String name, int days) {
    return '$name は$days日後に更新予定';
  }

  @override
  String financeSubscriptionDueToday(String name) {
    return '$name は今日更新予定';
  }

  @override
  String get financeSortBy => '並べ替え';

  @override
  String get financeSortByRenewal => '更新日順';

  @override
  String get financeSortByName => '名前順';

  @override
  String get financeSortByBank => '銀行 / アプリ順';

  @override
  String get financeSortCustom => 'カスタム';

  @override
  String get financeSortReorder => '並べ替え';

  @override
  String get financeSortDone => '完了';

  @override
  String get financeRestoreSubscription => 'サブスクリプションを復元';

  @override
  String get backupTitle => 'バックアップ';

  @override
  String get backupLocalOnlyNote =>
      '復元ポイントはこの端末のみに保存されます。WebDAV は現在のデータだけを同期します。';

  @override
  String get backupLatest => '最新のバックアップ';

  @override
  String get backupFull => 'フルバックアップ';

  @override
  String get backupProtection => '復元前の保護用バックアップ';

  @override
  String backupChangeCount(int count) {
    return '変更 $count 件';
  }

  @override
  String get backupUnchanged => '前回のバックアップから変更はありません';

  @override
  String get backupRestoreWarning => '復元すると自動同期が一時停止します。内容を確認してから再開してください。';

  @override
  String get replicaTitle => 'WebDAV v2 · 差分同期';

  @override
  String get replicaIntro => '変更したレコードと画像のみを同期します。切り替える前にサーバーを確認します。';

  @override
  String get replicaConfigure => '元のフォルダーを変更せずに WebDAV 接続を保存してください。';

  @override
  String get replicaStart => 'v2 を設定';

  @override
  String get replicaCheck => 'サーバーを確認';

  @override
  String get replicaDisclosure =>
      '下の場所で一時ファイルを使って検査します。確定後、この端末は SQLite を使用し、元のファイルも残ります。旧版では新しい変更を確認できません。サーバーは同期内容を読み取れます。HTTPS をご利用ください。';

  @override
  String get replicaLocalSource => 'この端末のデータを使用し、旧クラウドをスキップ';

  @override
  String get replicaLegacySource => '旧クラウドのデータをプレビュー';

  @override
  String get replicaChoose =>
      'この場所には v2 ライブラリがありません。初期データを選んでください。旧クラウドから読み込む場合は、先に旧端末での編集を停止してください。';

  @override
  String get replicaJoin => '既存の v2 ライブラリに参加';

  @override
  String get replicaInitialize => 'ここに v2 ライブラリを作成';

  @override
  String get replicaReview => '差分を確認';

  @override
  String get replicaReviewHint =>
      '項目を開いて比較できます。参加またはインポート時はクラウド側が初期選択されます。残す端末側の変更を選んでください。元のファイルは残り、自動同期はオフになります。';

  @override
  String get replicaActivate => '確定して v2 に切り替え';

  @override
  String get replicaReady => 'この端末は v2 を使用中です。サーバー、アカウント、フォルダーは変更しないでください。';

  @override
  String get replicaPending => '未同期の変更';

  @override
  String get replicaRevision => 'クラウドの版';

  @override
  String get replicaConflicts => '未解決の競合';

  @override
  String get replicaLocal => 'この端末';

  @override
  String get replicaCloud => 'クラウド';

  @override
  String get replicaAbsent => '該当なし';

  @override
  String get replicaApply => '選択を適用';

  @override
  String get replicaPaused =>
      '復元後の送信は一時停止中です。復元内容を確認してください。承認すると次回の同期で削除を含む変更が送信されます。自動同期はオフのままです。';

  @override
  String get replicaApprove => '復元後の同期を許可';

  @override
  String get replicaFailure => '完了できませんでした。接続と空き容量を確認して再試行してください。';

  @override
  String get replicaAddress =>
      'WebDAV のアドレスとフォルダーを確認してください。Nextcloud では「ファイル」の設定から WebDAV アドレスをコピーしてください。';

  @override
  String get replicaLocked =>
      'サーバーがファイルをロックしています。他のアップロードが終わってから同じフォルダーで再試行してください。';

  @override
  String get replicaLimited => 'サーバーがリクエスト数を制限しています。数分待ってから再試行してください。';

  @override
  String get replicaQuota => 'サーバーの空き容量が不足しています。アカウントの容量制限を確認してください。';

  @override
  String get replicaServer => 'WebDAV リクエストに失敗しました。サーバーとプロキシの設定を確認してください。';

  @override
  String get replicaNetwork =>
      'サーバーに接続できません。ネットワーク、WebDAV アドレス、HTTPS 証明書を確認してください。';

  @override
  String get replicaUnsupported =>
      '同時書き込みテストに失敗しました。排他作成と強い ETag に対応した WebDAV サーバーをご利用ください。';

  @override
  String get replicaChanged =>
      'データが変更されたか、処理中です。以前の同期や競合の確認を終えてから設定を開き直してください。';

  @override
  String get replicaDenied => 'アカウント、パスワード、フォルダー権限を確認してください。';

  @override
  String get replicaInvalid =>
      'アプリのフォルダー、データ形式、参照画像を確認してください。検証に失敗したため有効にできません。';

  @override
  String get replicaReconnect =>
      '元のサーバー、アカウント、フォルダーに再接続してください。端末の v2 データは保持されます。';

  @override
  String get replicaWorking => 'データを処理中…';

  @override
  String get replicaVerify => '端末のデータを確認中';

  @override
  String get replicaPublish => 'ライブラリをアップロードして検証中';

  @override
  String get replicaInstall => '端末の保存先を切り替え中';

  @override
  String get replicaRefresh => 'プレビューを更新';

  @override
  String get replicaRecheck => '登録済みのライブラリを確認';

  @override
  String get replicaBusy => '別の処理が実行中です。プレビューと選択内容はこの画面に残ります。完了後にもう一度確定してください。';

  @override
  String get replicaLegacyConflict =>
      '旧版の同期で未解決の競合があります。設定を閉じて「今すぐ同期」を選び、各競合を確認してください。';

  @override
  String get replicaLegacyUncertain =>
      '以前のアップロード結果を確認できていません。設定を閉じて元のアカウントとフォルダーで「今すぐ同期」を実行してください。';

  @override
  String get replicaLocalChanged =>
      'プレビュー後に端末のデータが変更されました。プレビューを更新し、内容を確認してから確定してください。';

  @override
  String get replicaRemoteChanged =>
      'クラウドのライブラリが変更されました。元のフォルダーを再確認し、最新版を確認してください。';

  @override
  String get replicaLegacyBusy =>
      '旧版のクラウドフォルダーがロックされています。旧端末の同期が終わったら再度プレビューしてください。';

  @override
  String get replicaLegacyEmpty =>
      '旧版のデータが見つかりません。フォルダーを確認するか、必要なデータがすべてある場合はこの端末を選んでください。';

  @override
  String get replicaReconcile =>
      'すでにサーバーに登録された可能性があります。フォルダーを残して再確認し、登録済みの場合はそのライブラリに参加してください。';

  @override
  String get replicaLocalReview =>
      '確定すると表示されたフォルダーにこれらの記録と画像をアップロードし、この端末を SQLite に切り替えます。元のファイルは残り、自動同期はオフになります。';

  @override
  String get replicaSource => '初期データを選択';

  @override
  String get backupIncrementalFailed =>
      '増分バックアップに失敗しました。「増分バックアップ」をオフにしてフルバックアップを作成し、記録と参照画像を確認してください。';

  @override
  String get replicaImages => '画像';

  @override
  String get syncPending => 'この端末に未同期の変更があります';

  @override
  String get syncUncertain => 'アップロード結果を次回の同期時にサーバーと照合します。';

  @override
  String get syncRetry => '次の再試行';

  @override
  String get backupActionFailed => '操作を完了できませんでした。空き容量を確認して再試行してください。';

  @override
  String get backupSettings => '設定';

  @override
  String get backupAutoDaily => '自動バックアップ';

  @override
  String get backupAutoDailyDesc => '1日1回自動でバックアップを作成します';

  @override
  String get backupRetention => '保持期間';

  @override
  String get backupRetentionForever => '永久保持';

  @override
  String backupRetentionDays(int count) {
    return '$count日間';
  }

  @override
  String get backupManual => '手動バックアップ';

  @override
  String get backupCreateNow => 'バックアップを作成';

  @override
  String backupHistory(int count) {
    return '履歴 ($count)';
  }

  @override
  String get backupEmpty => 'バックアップはまだありません';

  @override
  String get backupCreated => 'バックアップを作成しました';

  @override
  String get backupFailed => 'バックアップ失敗';

  @override
  String get backupRestore => '復元';

  @override
  String get backupRestoreConfirmTitle => '復元確認';

  @override
  String get backupRestoreConfirmDesc => '選択したデータがバックアップで上書きされます。続行しますか？';

  @override
  String get backupRestoreSelectModules => '復元するモジュールを選択';

  @override
  String get backupRestoreAll => 'すべて選択';

  @override
  String get backupRestoreSuccess => 'バックアップを復元しました';

  @override
  String get backupRestoreFailed => '復元失敗';

  @override
  String backupRestoreMissingImages(int count) {
    return '復元しましたが、バックアップ画像ストアに$count件の画像が見つかりませんでした';
  }

  @override
  String get backupDeleteConfirmTitle => 'バックアップ削除';

  @override
  String get backupDeleteConfirmDesc => 'このバックアップは完全に削除されます。この操作は取り消せません。';

  @override
  String get backupModuleTodo => 'Todo';

  @override
  String get backupModuleFinance => '財務';

  @override
  String get backupModuleRates => '為替レート';

  @override
  String get backupModuleIntimacy => '親密';

  @override
  String get backupModuleWeight => '体重';

  @override
  String get backupSubtitle => 'ローカルバックアップと復元ポイント';

  @override
  String get backupIncremental => '増分バックアップ';

  @override
  String get backupIncrementalHelp =>
      '変更内容と使用中の画像を保存します。timeline-v3 フォルダーは丸ごと保管してください。旧バージョンではこれらの復元ポイントを開けません。';

  @override
  String get backupCorrupt => '破損';

  @override
  String get backupRestoredSyncDisabled =>
      'バックアップを復元しました。復元したデータを保護するため、自動同期を無効にしました。';

  @override
  String get backupForceUploadPrompt =>
      '復元したデータを今すぐWebDAVにアップロードしますか？リモートのデータは復元したローカルデータで上書きされます。';

  @override
  String get backupForceUploadSkip => '後で';

  @override
  String get backupForceUploadDone => '強制アップロードが完了しました';

  @override
  String get backupForceUploadFailed => '強制アップロードに失敗しました';

  @override
  String intimacyRecordCount(int count) {
    return '$count 件の記録';
  }

  @override
  String get weightTitle => '体重';

  @override
  String get weightSetHeight => '身長を設定';

  @override
  String get weightNoRecords => '体重記録がありません';

  @override
  String get weightAddRecord => '記録を追加';

  @override
  String get weightEditRecord => '記録を編集';

  @override
  String get weightKg => '体重（kg）';

  @override
  String get weightHeightCm => '身長（cm）';

  @override
  String get weightMeasurements => 'スリーサイズ';

  @override
  String get weightBust => 'バスト';

  @override
  String get weightWaist => 'ウエスト';

  @override
  String get weightHip => 'ヒップ';

  @override
  String get weightMeasurementTrend => 'スリーサイズ推移';

  @override
  String get weightWaistHipRatio => 'WHR';

  @override
  String get weightNote => 'メモ';

  @override
  String get weightNoteHint => '任意のメモ';

  @override
  String get weightChart => '推移';

  @override
  String get weightAll => '全期間';

  @override
  String get weightHistory => '履歴';

  @override
  String get weightShowAll => 'すべての記録を表示';

  @override
  String get weightDays => '日';

  @override
  String get weightDaysAgo => '日前';

  @override
  String get weightWeeksAgo => '週間前';

  @override
  String get weightToday => '今日';

  @override
  String get weightYesterday => '昨日';

  @override
  String get weightRecent => '最近';

  @override
  String get weightExportCsv => 'CSVエクスポート';

  @override
  String get weightExportCsvSuccess => '体重データをエクスポートしました';

  @override
  String get weightExportCsvEmpty => 'エクスポートする体重記録がありません';

  @override
  String get csvImportWeight => '体重 CSV インポート';

  @override
  String get csvImportWeightDesc => 'CSVから体重記録を統合（日付、時刻、体重、任意のスリーサイズ）';

  @override
  String get csvTemplateWeight => '体重テンプレートをダウンロード';

  @override
  String get financeSubscriptionPresets => 'クイック入力';

  @override
  String get intimacyPurchaseLink => '購入リンク';

  @override
  String get intimacyPrice => '価格';

  @override
  String get intimacyTotalCost => '総コスト';

  @override
  String get intimacyDailyCost => '日次コスト';

  @override
  String get intimacyCostTrend => 'コスト推移';

  @override
  String get intimacyCostHistory => '履歴';

  @override
  String get intimacyCostProjection => '予測';

  @override
  String get intimacyToyCosts => 'トイのコスト';

  @override
  String get intimacyActiveCost => '使用中コスト';

  @override
  String get intimacyRetiredCostFinalized => '引退済みトイのコストは確定済みのため、将来推移は表示しません。';

  @override
  String get intimacyPositions => '体位';

  @override
  String get intimacyAddPosition => '体位を追加';

  @override
  String get intimacyEditPosition => '体位を編集';

  @override
  String get intimacyNoPositions => '体位がありません';

  @override
  String get intimacyImportDefaults => 'デフォルトをインポート';

  @override
  String get intimacyTrend => 'トレンド';

  @override
  String get intimacyFrequency => '頻度';

  @override
  String get intimacyChartNoData => 'データ不足';

  @override
  String get weightTrend => 'トレンド';

  @override
  String get weightRaw => '実測';

  @override
  String get weightReminder => '体重リマインダー';

  @override
  String get weightReminderNone => 'リマインダーなし';

  @override
  String get weightReminderOnce => '1日１回';

  @override
  String get weightReminderTwice => '1日２回（朝・夜）';

  @override
  String get weightReminderMorning => '朝';

  @override
  String get weightReminderEvening => '夜';

  @override
  String get weightReminderSkipWindow => '記録済みならスキップ';

  @override
  String weightReminderSkipWindowValue(String hours) {
    return 'リマインダー前 $hours 時間以内';
  }

  @override
  String get weightReminderSkipWindowHours => 'リマインダー前の時間';

  @override
  String get commonChange => '変更';

  @override
  String get commonPickImage => '画像を選択';

  @override
  String get commonRemoveIcon => 'アイコンを削除';

  @override
  String get commonPickIcon => 'アイコンを選択';

  @override
  String get commonNoData => 'データなし';

  @override
  String commonWeekGroup(int year, int week, String range) {
    return '$year 第$week週（$range）';
  }

  @override
  String get todoDailyReminders => '毎日リマインダー';

  @override
  String get todoRemindReviewHint => 'Todoリストを確認するリマインダー';

  @override
  String get todoRemindUndoneHint => '未完了タスクのリマインダー';

  @override
  String get todoTapReturnToday => 'タップで今日に戻る';

  @override
  String get todoCalendar => 'カレンダー';

  @override
  String get todoWeekMon => '月';

  @override
  String get todoWeekTue => '火';

  @override
  String get todoWeekWed => '水';

  @override
  String get todoWeekThu => '木';

  @override
  String get todoWeekFri => '金';

  @override
  String get todoWeekSat => '土';

  @override
  String get todoWeekSun => '日';

  @override
  String get todoCalendarSomeDaily => '一部完了';

  @override
  String get todoCalendarAllDaily => '日課全完了';

  @override
  String get todoCalendarAllDone => '全完了';

  @override
  String get todoCalendarScheduledTodo => '予定Todo';

  @override
  String get todoDailyScore => '今日のスコア';

  @override
  String get todoDailyScoreHint => 'この日全体を -5 から 5 で評価します。初期値は0です。';

  @override
  String get todoScoreTrend => '日別スコアの推移';

  @override
  String get todoJoyfulDays => 'うれしい日の一覧';

  @override
  String get todoSufferingDays => 'つらい日の一覧';

  @override
  String get todoNoJoyfulDays => '今月はうれしい日がありません。';

  @override
  String get todoNoSufferingDays => '今月はつらい日がありません。';

  @override
  String get todoWhatNeedsDone => '何をする必要がありますか？';

  @override
  String todoReminderAt(String time) {
    return 'リマインダー：$time';
  }

  @override
  String get todoAddReminder => 'リマインダーを追加（任意）';

  @override
  String todoScheduledAt(String date) {
    return '予定：$date';
  }

  @override
  String get todoSetScheduledDate => '予定日を設定';

  @override
  String get todoSetStartDate => '開始日を設定';

  @override
  String todoCompletedAt(String date) {
    return '完了：$date';
  }

  @override
  String get todoSetCompletedDate => '完了日を設定';

  @override
  String get todoSortBy => '並べ替え';

  @override
  String get todoSortByAdded => '追加日時順';

  @override
  String get todoSortByDueDate => '期限順';

  @override
  String get todoSortByName => '名前順';

  @override
  String get todoSortCustom => 'カスタム';

  @override
  String get weightUnitKg => 'kg';

  @override
  String weightValueKg(String value) {
    return '$value kg';
  }

  @override
  String get positionMissionary => '正常位';

  @override
  String get positionCowgirl => '騎乗位';

  @override
  String get positionDoggyStyle => 'バック';

  @override
  String get positionReverseCowgirl => '背面騎乗位';

  @override
  String get positionSpooning => '横向き';

  @override
  String get positionStanding => '立位';

  @override
  String get position69 => '69';

  @override
  String get positionLotus => '蓮華座';

  @override
  String get positionProneBone => 'うつ伏せ';

  @override
  String get notifTodoMorning => 'おはようございます！Todoリストを確認しましょう 📝';

  @override
  String get notifTodoCompletion => '今日の残りのタスクを完了しましょう！';

  @override
  String notifTodoUncompleted(int count) {
    return '今日はまだ $count 件のタスクが未完了です！';
  }

  @override
  String get notifWeightReminder => '体重を記録しましょう！⚖️';

  @override
  String notifUpcomingRenewals(String list) {
    return '更新予定：$list';
  }

  @override
  String notifSubscriptionToday(String name) {
    return '$name（今日）';
  }

  @override
  String notifSubscriptionDays(String name, int days) {
    return '$name（$days日後）';
  }

  @override
  String get trayShow => '表示';

  @override
  String get trayQuit => '終了';

  @override
  String get filePickerExportLocation => 'エクスポート先を選択';

  @override
  String get filePickerBackupFile => 'バックアップファイルを選択';

  @override
  String get filePickerCsvFile => 'CSVファイルを選択';

  @override
  String get filePickerSaveTemplate => 'テンプレートの保存先';

  @override
  String get financeBalance => '残高';

  @override
  String get financeEditAccount => '口座を編集';

  @override
  String get financeNewAccount => '新規口座';

  @override
  String get financeAccountTypeFund => '普通';

  @override
  String get financeAccountTypeCredit => 'クレジット';

  @override
  String get financeAccountTypeRecharge => 'チャージ';

  @override
  String get financeAccountTypeFinancial => '投資';

  @override
  String get financeAccountName => '口座名';

  @override
  String get financeBankApp => '銀行 / アプリ';

  @override
  String get financeBankAppHint => '例：三菱UFJ、PayPay';

  @override
  String get financeCardNumber => 'カード番号（任意）';

  @override
  String get financeCardNumberHint => '下4桁';

  @override
  String get financeFeeWaiverConditions => '月額管理手数料の免除条件';

  @override
  String get financeFeeWaiverConditionsHint => '月額管理手数料を避けるための任意条件です。';

  @override
  String get financeFeeWaiverMinimumBalance => '最低残高';

  @override
  String get financeFeeWaiverMinimumBalanceHint => '例：1500';

  @override
  String get financeFeeWaiverMonthlyDeposit => '毎月入金額';

  @override
  String get financeFeeWaiverMonthlyDepositHint => '例：500';

  @override
  String get financeFeeWaiverSeparator => ' または ';

  @override
  String get financeIcon => 'アイコン';

  @override
  String get financeForceBalance => '残高を固定';

  @override
  String get financeCurrentBalance => '現在の残高';

  @override
  String get financeCurrentBalanceHint => '空欄の場合取引から計算';

  @override
  String get financeAsOfToday => '今日時点';

  @override
  String get financeBalanceEffectiveDate => '残高基準日';

  @override
  String get financeFetchIcon => 'アイコンを取得';

  @override
  String get financeAccountsCategories => '口座とカテゴリ';

  @override
  String get financeEditRate => '為替レートを編集';

  @override
  String get financeNewRate => '新規為替レート';

  @override
  String get financeFrom => '変換元';

  @override
  String get financeTo => '変換先';

  @override
  String get financeRate => 'レート';

  @override
  String financeRateHint(String from, String to) {
    return '1 $from = ? $to';
  }

  @override
  String get financeNoRates => '為替レート未設定';

  @override
  String get financeNoExpenseData => 'この期間の支出データなし';

  @override
  String get financeUncategorized => '未分類';

  @override
  String get financeTotal => '合計';

  @override
  String get financeSelectDateRange => '日付範囲を選択';

  @override
  String get financeNoTransactionData => 'この期間の取引データなし';

  @override
  String financeReceivedAmount(String currency) {
    return '入金額 ($currency)';
  }

  @override
  String get financeReceivedAmountHelper => '先方口座の通貨での入金額';

  @override
  String get financeNoteHint => '何のため？';

  @override
  String get financeFromAccount => '振替元口座';

  @override
  String get financeToAccount => '振替先口座';

  @override
  String get financeThisAccount => 'この口座';

  @override
  String get commonThisRecord => 'この記録';

  @override
  String get financeBalanceAdjustment => '残高調整';

  @override
  String get financeCatCreditCardPayment => 'クレジットカード決済';

  @override
  String get financeCatFixedDeposit => '定期預金満期';

  @override
  String get financeCatInternalTransfer => '内部振替';

  @override
  String get financeCatLoanRepayment => 'ローン返済';

  @override
  String get financeCatInvestmentTransfer => '投資振替';

  @override
  String get financeCatReimburse => '立替精算';

  @override
  String get settingsAutoStart => '起動時に自動起動';

  @override
  String get settingsApiEnabled => 'ローカル API サーバー';

  @override
  String get settingsApiServer => 'API サーバー設定';

  @override
  String settingsApiRunning(int port) {
    return 'ポート $port で実行中';
  }

  @override
  String get settingsApiStopped => '停止中';

  @override
  String get settingsApiNeedCredentials =>
      'localhost以外でリッスンする場合、ユーザー名とパスワードを設定してください';

  @override
  String settingsApiRestarted(int port) {
    return 'API サーバーをポート $port で再起動しました';
  }

  @override
  String get settingsApiListenAddress => 'リッスンアドレス';

  @override
  String get settingsApiPort => 'ポート';

  @override
  String get settingsApiUsername => 'ユーザー名';

  @override
  String get settingsApiPassword => 'パスワード';

  @override
  String get todoRecurrence => '繰り返し';

  @override
  String get todoRecurrenceNone => 'なし';

  @override
  String todoRecurrenceEveryNDays(int n) {
    return '$n日ごと';
  }

  @override
  String todoRecurrenceMonthlyOnDay(int n) {
    return '毎月$n日';
  }

  @override
  String todoRecurrenceYearlyOnDate(int month, int day) {
    return '毎年$month/$day';
  }

  @override
  String get todoNextOccurrence => '次の発生をスケジュール';

  @override
  String get intimacyActivePartners => '現役パートナー';

  @override
  String get intimacyPastPartners => '過去のパートナー';

  @override
  String get intimacyActiveToys => '現役トイ';

  @override
  String get intimacyRetiredToys => '引退済みトイ';

  @override
  String get intimacySortByRelationshipDate => '交際開始日順';

  @override
  String get intimacySortByPurchaseDate => '購入日順';

  @override
  String get intimacySortByUseCount => '使用回数順';

  @override
  String get listColumns => '列数';

  @override
  String get listColumnsAuto => '自動';

  @override
  String listColumnsCount(int count) {
    return '$count 列';
  }

  @override
  String get settingsSelectItem => '左のリストから項目を選択してください';

  @override
  String get aiSectionTitle => 'オンデバイスAI';

  @override
  String get aiUseOnDevice => 'オンデバイスAIを使う';

  @override
  String get aiUseOnDeviceDesc =>
      '初期状態ではオフです。この端末に内蔵されたモデルで、ToDo・家計・体重・性生活の各ページに短い要約と提案を書きます。何も端末の外に送信されず、結果もこの端末にだけ保存されます。';

  @override
  String get aiNotSupportedHere => 'このプラットフォームではオンデバイスAIを利用できません。';

  @override
  String get aiStatusAvailable => '利用可能';

  @override
  String get aiStatusUnavailable => 'この端末では利用できません';

  @override
  String get aiStatusUnreachable => 'オンデバイスモデルに接続できませんでした';

  @override
  String get aiStatusUnknown => 'このバージョンでは認識できない状態が端末から返されました';

  @override
  String get aiStatusDownloadable => '初回のみダウンロードが必要';

  @override
  String get aiStatusDownloading => 'モデルを準備中…';

  @override
  String get aiStatusNotEnabled => 'Apple Intelligence がオフになっています';

  @override
  String get aiStatusUnsupportedApple =>
      'Apple Intelligence に対応した iOS 26 または macOS 26 が必要です';

  @override
  String get aiTurnOnAppleIntelligence =>
      '設定アプリで Apple Intelligence をオンにしてから、再確認してください。';

  @override
  String get aiCheckAgain => '再確認';

  @override
  String get aiDownload => 'ダウンロード';

  @override
  String aiDownloadedBytes(String megabytes) {
    return '$megabytes MB ダウンロード済み';
  }

  @override
  String get aiDownloadNote =>
      'モデルをダウンロードするのはこのアプリではなくAndroidで、「ダウンロード」をタップしたときだけです。';

  @override
  String get aiPreferFast => '高速なモデルを使う';

  @override
  String get aiPreferFastBody => '答えが早く返り、たいていは短めになります。';

  @override
  String get aiModelStorageNote =>
      'モデルはAndroidが管理し、ほかのアプリとも共有されるため、ここから削除することはできません。';

  @override
  String get aiModelAppleNote => 'モデルは Apple Intelligence の一部で、システムが管理します。';

  @override
  String get aiTechnicalDetails => '技術情報';

  @override
  String aiCoreVersion(String version) {
    return 'AICore $version';
  }

  @override
  String get aiCoreMissing => 'この端末にはAICoreがインストールされていません。';

  @override
  String get aiGeneratedLabel => 'この端末で生成 — 誤りを含む可能性があります';

  @override
  String get aiClearInsights => '生成したインサイトを消去';

  @override
  String get aiClearInsightsBody => 'この端末にだけ保存されており、次にページを開いたときに再生成されます。';

  @override
  String get aiClearInsightsDone => '生成したインサイトを消去しました';

  @override
  String get aiInsightTitle => 'AIインサイト';

  @override
  String get aiRegenerate => '再生成';

  @override
  String get aiGenerating => '考え中…';

  @override
  String aiGeneratedAt(String time) {
    return '$time に生成';
  }

  @override
  String get aiInsightFailed => '今回はモデルが回答できませんでした。';

  @override
  String get aiInsightSkipped => 'モデルはこのデータへのコメントを控えました。';

  @override
  String get aiQuotaHint => 'この端末の本日のモデル利用上限に達しました。明日もう一度お試しください。';

  @override
  String get aiForegroundHint => 'モデルの処理中はアプリを開いたままにしてください。';

  @override
  String get aiLanguageUnsupported => 'オンデバイスモデルはこの言語で書けません。';

  @override
  String get aiOpenSettings => '設定';

  @override
  String get aiFinanceFlow => '収入と支出';

  @override
  String get aiFinanceSubscriptions => 'サブスクリプション';

  @override
  String get aiTodoMorning => '今日の予定';

  @override
  String get aiTodoAfternoon => '今日の進み具合';

  @override
  String get aiTodoEvening => '今日の振り返りと明日';

  @override
  String get aiIntimacyTrend => '傾向';

  @override
  String get aiIntimacyBody => '体の状態';

  @override
  String get aiIntimacyPartners => 'パートナーとトイ';

  @override
  String get aiWeightTrend => '傾向';

  @override
  String get aiWeightBody => '体の状態';

  @override
  String get aiEstimateDisclaimer => '周期の情報は統計的な推定であり、医学的な助言ではありません。';

  @override
  String get settingsUiStyle => 'インターフェーススタイル';

  @override
  String get settingsUiStyleDesc =>
      'Expressive は丸みのある形、太めの見出し、フローティングナビゲーションバーを使います。Material 3 は全幅バーの標準デザインです。';

  @override
  String get settingsUiStyleMaterial3 => 'Material 3';

  @override
  String get settingsUiStyleExpressive => 'Expressive';

  @override
  String get settingsNavPlacement => 'ナビゲーションの位置';

  @override
  String get settingsNavPlacementDesc =>
      '常に下部、ワイド画面（折りたたみ端末を開いたとき、タブレット、デスクトップ）のみサイド、または常にサイド（スマートフォンでは非推奨）。';

  @override
  String get settingsNavPlacementBottom => '下部';

  @override
  String get settingsNavPlacementSideOnWide => 'ワイドはサイド';

  @override
  String get settingsNavPlacementSide => 'サイド';

  @override
  String get settingsRailSide => 'サイドナビゲーションの位置';

  @override
  String get settingsRailSideDesc => 'ナビゲーションレールをウィンドウのどちら側に表示するかです。';

  @override
  String get settingsRailSideLeft => '左';

  @override
  String get settingsRailSideRight => '右';

  @override
  String get backupModuleProfile => 'プロフィール';

  @override
  String get profileTitle => 'プロフィール';

  @override
  String get profileName => '名前';

  @override
  String get profileNamePlaceholder => '名前を設定';

  @override
  String get profileEditHint => '名前とアバターはデバイス間で同期されます';

  @override
  String get profileChangeAvatar => 'アバターを選択';

  @override
  String get profileRemoveAvatar => '削除';

  @override
  String get profileAvatarError => 'この画像は使用できません';

  @override
  String get profileOpenSettings => 'プロフィールと設定';

  @override
  String get profileAdjustAvatar => 'アバターを調整';

  @override
  String get profileAvatarRotate => '回転';

  @override
  String get profileAvatarReset => 'リセット';

  @override
  String get profileAvatarEditorHint => 'ドラッグで移動、ピンチまたはスクロールで拡大縮小します。';

  @override
  String get aiGpuTitle => 'ローカルモデルで GPU を使う';

  @override
  String get aiGpuDescription =>
      '対応する端末では高速になります。GPU でモデルを読み込めない・実行できない場合は CPU に切り替え、そのことを記憶します。';

  @override
  String get aiGpuUnavailable =>
      'この端末では検証済みの GPU サポートがありません。ローカルモデルは CPU で動作します。';

  @override
  String get aiDiagnosticsCopy => 'コピー';

  @override
  String get aiDiagnosticsCopied => '技術的な詳細をコピーしました';

  @override
  String get aiDiagnosticsNotIncluded => 'このバージョンには含まれていません';

  @override
  String get aiCustomModelAdd => 'カスタムモデルを追加';

  @override
  String get aiCustomModelRepository => 'Hugging Face リポジトリ';

  @override
  String get aiCustomModelRepositoryHint =>
      'owner/name または huggingface.co のリンク';

  @override
  String get aiCustomModelList => 'ファイルを表示';

  @override
  String get aiCustomModelNoFiles => 'このリポジトリには GGUF ファイルがありません。';

  @override
  String get aiCustomModelSplit => '複数ファイルに分割 — 非対応';

  @override
  String aiCustomModelListFailed(String reason) {
    return 'リポジトリを表示できませんでした（$reason）';
  }

  @override
  String get aiCustomModelWarningTitle => '未検証のモデル';

  @override
  String get aiCustomModelWarningBody =>
      'このモデルはこのアプリで検証されていません。読み込めない、遅い、メモリ不足になる、回答の質が低い・誤っている可能性があります。';

  @override
  String aiCustomModelArchSupported(String architecture) {
    return 'アーキテクチャ：$architecture — 内蔵の llama.cpp が対応';
  }

  @override
  String aiCustomModelArchUnsupported(String architecture) {
    return 'アーキテクチャ：$architecture — 内蔵の llama.cpp は非対応のため、おそらく読み込めません';
  }

  @override
  String get aiCustomModelArchUnknown => 'アーキテクチャ：不明 — ファイルのヘッダーを読み取れませんでした';

  @override
  String aiCustomModelStorage(String size) {
    return '約 $size の空き容量と、実行時にほぼ同じ量の空きメモリが必要です';
  }

  @override
  String aiCustomModelLicense(String license) {
    return 'ライセンス：$license。ライセンスの遵守はご自身の責任です。';
  }

  @override
  String get aiCustomModelLicenseUnknown => 'ライセンス：記載なし。ご自身で確認してください。';

  @override
  String get aiCustomModelAccept => 'このモデルがサポート対象外であることを理解しました';

  @override
  String get aiCustomModelBadge => '未検証';

  @override
  String get aiCustomModelRemove => '一覧から削除';

  @override
  String get aiModelRename => '名前を変更';

  @override
  String get aiModelAliasHint => '空欄にすると自動生成の名前を使います';

  @override
  String get aiModelSave => '保存';

  @override
  String get hwOpenToUpdate => 'MyDay を開いて更新';

  @override
  String get hwNoRecords => 'まだ記録がありません';

  @override
  String hwTodayAt(String time) {
    return '今日 $time';
  }

  @override
  String hwDaysAgo(String count) {
    return '$count 日前';
  }

  @override
  String get hwTodoNew => '追加';

  @override
  String hwTodoLeft(String count) {
    return '残り $count 件';
  }

  @override
  String hwTodoProgress(String done, String total) {
    return '$done/$total 完了';
  }

  @override
  String get hwTodoTomorrow => '明日';

  @override
  String get hwTodoOverdue => '期限切れ';

  @override
  String get hwTodoAllDone => 'すべて完了';

  @override
  String get hwTodoNothing => '予定はありません';

  @override
  String get hwTodoScore => '今日のスコア';

  @override
  String get hwWeightTitle => '体重';

  @override
  String get hwWeightLog => '記録';

  @override
  String get hwWeight30Days => '30 日';

  @override
  String get hwWeightNotLogged => '今日はまだ記録していません';

  @override
  String get hwFinanceAdd => '記録';

  @override
  String get hwFinanceExpense => '今月の支出';

  @override
  String get hwFinanceIncome => '収入';

  @override
  String get hwFinanceNet => '収支';

  @override
  String get hwFinanceTop => '最大の支出';

  @override
  String hwFinanceBillsSoon(String count) {
    return '$count 件の請求が近づいています';
  }

  @override
  String get hwFinanceNoBills => '今週の請求はありません';

  @override
  String get hwFinanceUncategorized => '未分類';

  @override
  String get hwPrivateTitle => 'プライベート';

  @override
  String get hwPrivateAdd => '記録';

  @override
  String get hwPrivateDaysAgo => '日前';

  @override
  String get hwPrivateToday => '今日';

  @override
  String hwPrivateMonth(String count) {
    return '今月 $count 回';
  }

  @override
  String hwPrivateAvg(String minutes) {
    return '平均 $minutes 分';
  }

  @override
  String hwPrivateCycleIn(String count) {
    return '周期まであと $count 日';
  }

  @override
  String get hwPrivateCycleToday => '今日周期開始予定';

  @override
  String get hwTimerTitle => 'タイマー';

  @override
  String get hwTimerRunning => '計測中';

  @override
  String get hwTimerPaused => '一時停止中';

  @override
  String hwTimerCount(String count) {
    return '回数 $count';
  }

  @override
  String get hwTimerStart => '開始';

  @override
  String get hwTimerResume => '再開';

  @override
  String get hwTimerPause => '一時停止';

  @override
  String get hwTimerFinish => '終了';

  @override
  String hwTimerLast(String ago, String minutes) {
    return '前回 $ago · $minutes 分';
  }

  @override
  String hwTimerLastToday(String minutes) {
    return '前回 今日 · $minutes 分';
  }

  @override
  String get hwTimerIdle => '停止中';

  @override
  String get homeWidgetsTitle => 'ホーム画面ウィジェット';

  @override
  String get homeWidgetsSubtitle => '各ウィジェットの文字サイズとプライバシー';

  @override
  String get homeWidgetsHint =>
      'ホーム画面のウィジェット一覧から追加できます。チェックボックスとタイマーのボタンは Android と iOS 17 以降で使えます。タップは次に MyDay を開いたときに保存されます。';

  @override
  String get homeWidgetKindTodo => 'ToDo';

  @override
  String get homeWidgetKindWeight => '体重';

  @override
  String get homeWidgetKindFinance => '家計';

  @override
  String get homeWidgetKindPrivate => 'プライベート記録';

  @override
  String get homeWidgetKindTimer => 'タイマー';

  @override
  String get homeWidgetTextSize => '文字サイズ';

  @override
  String get homeWidgetPrivacy => 'プライバシー';

  @override
  String get homeWidgetPrivacyShow => '表示';

  @override
  String get homeWidgetPrivacyMask => '数値を隠す';

  @override
  String get homeWidgetPrivacyIcon => 'アイコンのみ';

  @override
  String get homeWidgetPrivacyNote => 'iOS ではロック中も数値が隠されます。';
}
