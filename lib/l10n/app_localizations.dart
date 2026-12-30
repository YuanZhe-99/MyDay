import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja'),
    Locale('zh'),
    Locale('zh', 'TW'),
  ];

  /// No description provided for @aiLocalPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Local AI models: You can explicitly download Qwen3.5 0.8B/2B or Gemma 4 E2B (4-bit) from Hugging Face, or, after a warning, a GGUF model you choose from a Hugging Face repository. Listing a repository, reading the start of a file and downloading reveal your IP address to Hugging Face, but send no app records. Files are checked against a SHA-256 pinned to a repository commit and remain on this device, excluded from sync, backups and ZIP exports. Inference runs on your device\'s processor, on its GPU only if you turn that on, and sends no prompts to a server. Removing files keeps existing generated content. Models are never downloaded automatically.'**
  String get aiLocalPrivacyPolicy;

  /// No description provided for @webdavPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'WebDAV privacy notice'**
  String get webdavPrivacyTitle;

  /// No description provided for @webdavPrivacyIntro.
  ///
  /// In en, this message translates to:
  /// **'Review what will be sent before enabling synchronization.'**
  String get webdavPrivacyIntro;

  /// No description provided for @webdavPrivacyData.
  ///
  /// In en, this message translates to:
  /// **'Synchronized data'**
  String get webdavPrivacyData;

  /// No description provided for @webdavPrivacyOptional.
  ///
  /// In en, this message translates to:
  /// **'Referenced images'**
  String get webdavPrivacyOptional;

  /// No description provided for @webdavPrivacyDestination.
  ///
  /// In en, this message translates to:
  /// **'Your configured server'**
  String get webdavPrivacyDestination;

  /// No description provided for @webdavPrivacyEncryption.
  ///
  /// In en, this message translates to:
  /// **'Storage on the server'**
  String get webdavPrivacyEncryption;

  /// No description provided for @webdavPrivacyTransport.
  ///
  /// In en, this message translates to:
  /// **'Connection security'**
  String get webdavPrivacyTransport;

  /// No description provided for @webdavPrivacyHttps.
  ///
  /// In en, this message translates to:
  /// **'HTTPS encrypts data in transit. Server administrators can still read stored data.'**
  String get webdavPrivacyHttps;

  /// No description provided for @webdavPrivacyHttp.
  ///
  /// In en, this message translates to:
  /// **'HTTP does not encrypt the connection. Data and credentials may be exposed; a private network alone does not provide encryption.'**
  String get webdavPrivacyHttp;

  /// No description provided for @webdavPrivacyNoThirdParties.
  ///
  /// In en, this message translates to:
  /// **'Sync sends data only to your configured WebDAV server.'**
  String get webdavPrivacyNoThirdParties;

  /// No description provided for @webdavPrivacyConfirm.
  ///
  /// In en, this message translates to:
  /// **'I understand; continue'**
  String get webdavPrivacyConfirm;

  /// No description provided for @webdavPrivacyInventory.
  ///
  /// In en, this message translates to:
  /// **'Tasks, finances, intimacy records, weight records, exchange rates and profile'**
  String get webdavPrivacyInventory;

  /// No description provided for @webdavPrivacyImages.
  ///
  /// In en, this message translates to:
  /// **'Referenced photos and profile avatar'**
  String get webdavPrivacyImages;

  /// No description provided for @webdavPrivacyPlaintext.
  ///
  /// In en, this message translates to:
  /// **'JSON records and images are stored without application-level encryption. Server access determines who can read them.'**
  String get webdavPrivacyPlaintext;

  /// No description provided for @webdavPrivacyPaused.
  ///
  /// In en, this message translates to:
  /// **'Sync is paused until you review the privacy notice on this device.'**
  String get webdavPrivacyPaused;

  /// No description provided for @webdavPrivacyReview.
  ///
  /// In en, this message translates to:
  /// **'Review notice'**
  String get webdavPrivacyReview;

  /// No description provided for @aiSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'AI source and model'**
  String get aiSourceTitle;

  /// No description provided for @aiSourceAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic (system AI)'**
  String get aiSourceAuto;

  /// No description provided for @aiSourceSystem.
  ///
  /// In en, this message translates to:
  /// **'System AI'**
  String get aiSourceSystem;

  /// No description provided for @aiSourceNeedsPreparation.
  ///
  /// In en, this message translates to:
  /// **'Prepare the model before use'**
  String get aiSourceNeedsPreparation;

  /// No description provided for @aiLocalModels.
  ///
  /// In en, this message translates to:
  /// **'Local models'**
  String get aiLocalModels;

  /// No description provided for @aiModelInstalled.
  ///
  /// In en, this message translates to:
  /// **'Installed'**
  String get aiModelInstalled;

  /// No description provided for @aiModelDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get aiModelDownloading;

  /// No description provided for @aiModelVerifying.
  ///
  /// In en, this message translates to:
  /// **'Verifying'**
  String get aiModelVerifying;

  /// No description provided for @aiModelFailed.
  ///
  /// In en, this message translates to:
  /// **'Model operation failed. Check storage and connection, then retry.'**
  String get aiModelFailed;

  /// No description provided for @aiModelNotInstalled.
  ///
  /// In en, this message translates to:
  /// **'Not installed'**
  String get aiModelNotInstalled;

  /// No description provided for @aiModelVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get aiModelVerify;

  /// No description provided for @aiModelRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove model files'**
  String get aiModelRemove;

  /// No description provided for @aiModelRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'Only downloaded model files are removed. Model records and generated history are kept.'**
  String get aiModelRemoveBody;

  /// No description provided for @aiSourceClearBody.
  ///
  /// In en, this message translates to:
  /// **'The AI source has changed. Clear content generated by the previous source? Keeping it preserves existing content.'**
  String get aiSourceClearBody;

  /// No description provided for @aiSourceKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep existing content'**
  String get aiSourceKeep;

  /// No description provided for @aiActionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get aiActionCancel;

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'MyDay!!!!!'**
  String get appTitle;

  /// No description provided for @navTodo.
  ///
  /// In en, this message translates to:
  /// **'Todo'**
  String get navTodo;

  /// No description provided for @navFinance.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get navFinance;

  /// No description provided for @navWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get navWeight;

  /// No description provided for @navIntimacy.
  ///
  /// In en, this message translates to:
  /// **'Intimacy'**
  String get navIntimacy;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @todoSectionDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get todoSectionDaily;

  /// No description provided for @todoSectionRoutine.
  ///
  /// In en, this message translates to:
  /// **'Routine'**
  String get todoSectionRoutine;

  /// No description provided for @todoSectionWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get todoSectionWork;

  /// No description provided for @todoAddTask.
  ///
  /// In en, this message translates to:
  /// **'Add Task'**
  String get todoAddTask;

  /// No description provided for @todoEditTask.
  ///
  /// In en, this message translates to:
  /// **'Edit Task'**
  String get todoEditTask;

  /// No description provided for @todoTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get todoTitle;

  /// No description provided for @todoNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get todoNote;

  /// No description provided for @todoNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add an optional note'**
  String get todoNoteHint;

  /// No description provided for @todoSubtasks.
  ///
  /// In en, this message translates to:
  /// **'Subtasks'**
  String get todoSubtasks;

  /// No description provided for @todoAddSubtask.
  ///
  /// In en, this message translates to:
  /// **'Add Subtask'**
  String get todoAddSubtask;

  /// No description provided for @todoReminderTime.
  ///
  /// In en, this message translates to:
  /// **'Reminder Time'**
  String get todoReminderTime;

  /// No description provided for @todoNoTasks.
  ///
  /// In en, this message translates to:
  /// **'No tasks'**
  String get todoNoTasks;

  /// No description provided for @todoType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get todoType;

  /// No description provided for @todoEmoji.
  ///
  /// In en, this message translates to:
  /// **'Emoji'**
  String get todoEmoji;

  /// No description provided for @todoDailyTask.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get todoDailyTask;

  /// No description provided for @todoRoutineTask.
  ///
  /// In en, this message translates to:
  /// **'Routine Once'**
  String get todoRoutineTask;

  /// No description provided for @todoWorkTask.
  ///
  /// In en, this message translates to:
  /// **'Work Once'**
  String get todoWorkTask;

  /// No description provided for @todoCreatedDate.
  ///
  /// In en, this message translates to:
  /// **'Created: {date}'**
  String todoCreatedDate(String date);

  /// No description provided for @todoStartDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date: {date}'**
  String todoStartDate(String date);

  /// No description provided for @todoDeletedDate.
  ///
  /// In en, this message translates to:
  /// **'Deleted: {date}'**
  String todoDeletedDate(String date);

  /// No description provided for @todoPermanentDelete.
  ///
  /// In en, this message translates to:
  /// **'Permanently Delete'**
  String get todoPermanentDelete;

  /// No description provided for @todoPermanentDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'This will permanently remove this task and all its history. Continue?'**
  String get todoPermanentDeleteConfirm;

  /// No description provided for @todoMorningReminder.
  ///
  /// In en, this message translates to:
  /// **'Morning Plan Reminder'**
  String get todoMorningReminder;

  /// No description provided for @todoCompletionReminder.
  ///
  /// In en, this message translates to:
  /// **'Completion Check Reminder'**
  String get todoCompletionReminder;

  /// No description provided for @todoSetReminder.
  ///
  /// In en, this message translates to:
  /// **'Set Reminder'**
  String get todoSetReminder;

  /// No description provided for @todoClearReminder.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get todoClearReminder;

  /// No description provided for @todoReminderSet.
  ///
  /// In en, this message translates to:
  /// **'Reminder set for {time}'**
  String todoReminderSet(String time);

  /// No description provided for @todoCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get todoCompleted;

  /// No description provided for @todoDueDate.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get todoDueDate;

  /// No description provided for @todoSetDueDate.
  ///
  /// In en, this message translates to:
  /// **'Set due date (optional)'**
  String get todoSetDueDate;

  /// No description provided for @todoCustomEmoji.
  ///
  /// In en, this message translates to:
  /// **'Custom Emoji'**
  String get todoCustomEmoji;

  /// No description provided for @todoCustomEmojiHint.
  ///
  /// In en, this message translates to:
  /// **'Enter an emoji'**
  String get todoCustomEmojiHint;

  /// No description provided for @todoSuggestedIcons.
  ///
  /// In en, this message translates to:
  /// **'Suggested icons'**
  String get todoSuggestedIcons;

  /// No description provided for @todoEditSubtask.
  ///
  /// In en, this message translates to:
  /// **'Edit Subtask'**
  String get todoEditSubtask;

  /// No description provided for @todoSubtasksProgress.
  ///
  /// In en, this message translates to:
  /// **'Subtasks: {done}/{total}'**
  String todoSubtasksProgress(int done, int total);

  /// No description provided for @todoTaskDue.
  ///
  /// In en, this message translates to:
  /// **'Due: {date}'**
  String todoTaskDue(String date);

  /// No description provided for @todoTaskNote.
  ///
  /// In en, this message translates to:
  /// **'Note: {note}'**
  String todoTaskNote(String note);

  /// No description provided for @todoThisTask.
  ///
  /// In en, this message translates to:
  /// **'this task'**
  String get todoThisTask;

  /// No description provided for @financeTitle.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get financeTitle;

  /// No description provided for @financeMonthlyExpense.
  ///
  /// In en, this message translates to:
  /// **'Monthly Expense'**
  String get financeMonthlyExpense;

  /// No description provided for @financeTotalAssets.
  ///
  /// In en, this message translates to:
  /// **'Total Assets'**
  String get financeTotalAssets;

  /// No description provided for @financeMissingRateWarning.
  ///
  /// In en, this message translates to:
  /// **'No exchange rate for {pairs}; converted 1:1'**
  String financeMissingRateWarning(String pairs);

  /// No description provided for @financeAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get financeAccounts;

  /// No description provided for @financeCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get financeCategories;

  /// No description provided for @financeTrends.
  ///
  /// In en, this message translates to:
  /// **'Trends'**
  String get financeTrends;

  /// No description provided for @financeAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Analysis'**
  String get financeAnalysis;

  /// No description provided for @financeExchangeRates.
  ///
  /// In en, this message translates to:
  /// **'Exchange Rates'**
  String get financeExchangeRates;

  /// No description provided for @financeRefreshRates.
  ///
  /// In en, this message translates to:
  /// **'Refresh Rates'**
  String get financeRefreshRates;

  /// No description provided for @financeAddTransaction.
  ///
  /// In en, this message translates to:
  /// **'Add Transaction'**
  String get financeAddTransaction;

  /// No description provided for @financeEditTransaction.
  ///
  /// In en, this message translates to:
  /// **'Edit Transaction'**
  String get financeEditTransaction;

  /// No description provided for @financeExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get financeExpense;

  /// No description provided for @financeIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get financeIncome;

  /// No description provided for @financeTransfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get financeTransfer;

  /// No description provided for @financeAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get financeAmount;

  /// No description provided for @financeNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get financeNote;

  /// No description provided for @financeCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get financeCategory;

  /// No description provided for @financeAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get financeAccount;

  /// No description provided for @financeAccountPickerSettings.
  ///
  /// In en, this message translates to:
  /// **'Transaction Account List'**
  String get financeAccountPickerSettings;

  /// No description provided for @financeAccountPickerGroupByType.
  ///
  /// In en, this message translates to:
  /// **'Group by account type'**
  String get financeAccountPickerGroupByType;

  /// No description provided for @financeAccountPickerCustomOrder.
  ///
  /// In en, this message translates to:
  /// **'Custom account order'**
  String get financeAccountPickerCustomOrder;

  /// No description provided for @financeAccountPickerMoreAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts in More'**
  String get financeAccountPickerMoreAccounts;

  /// No description provided for @financeAccountPickerMoreDescription.
  ///
  /// In en, this message translates to:
  /// **'Checked accounts stay hidden until you tap More in the transaction account picker.'**
  String get financeAccountPickerMoreDescription;

  /// No description provided for @financeAccountPickerMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get financeAccountPickerMore;

  /// No description provided for @financeAccountPickerShowMore.
  ///
  /// In en, this message translates to:
  /// **'More ({count})'**
  String financeAccountPickerShowMore(int count);

  /// No description provided for @financeCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get financeCurrency;

  /// No description provided for @financeDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get financeDate;

  /// No description provided for @financeNoTransactions.
  ///
  /// In en, this message translates to:
  /// **'No transactions'**
  String get financeNoTransactions;

  /// No description provided for @financeAddAccount.
  ///
  /// In en, this message translates to:
  /// **'Add Account'**
  String get financeAddAccount;

  /// No description provided for @financeAddCategory.
  ///
  /// In en, this message translates to:
  /// **'Add Category'**
  String get financeAddCategory;

  /// No description provided for @financeEditCategory.
  ///
  /// In en, this message translates to:
  /// **'Edit Category'**
  String get financeEditCategory;

  /// No description provided for @financeName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get financeName;

  /// No description provided for @financeExpiry.
  ///
  /// In en, this message translates to:
  /// **'Expiry'**
  String get financeExpiry;

  /// No description provided for @financeSecurityCode.
  ///
  /// In en, this message translates to:
  /// **'Security Code'**
  String get financeSecurityCode;

  /// No description provided for @financeEmoji.
  ///
  /// In en, this message translates to:
  /// **'Emoji'**
  String get financeEmoji;

  /// No description provided for @financeCategoryHintExpense.
  ///
  /// In en, this message translates to:
  /// **'e.g. Food, Transport'**
  String get financeCategoryHintExpense;

  /// No description provided for @financeCategoryHintIncome.
  ///
  /// In en, this message translates to:
  /// **'e.g. Salary, Investment'**
  String get financeCategoryHintIncome;

  /// No description provided for @financeThisTransaction.
  ///
  /// In en, this message translates to:
  /// **'this transaction'**
  String get financeThisTransaction;

  /// No description provided for @financeNoAccounts.
  ///
  /// In en, this message translates to:
  /// **'No accounts yet'**
  String get financeNoAccounts;

  /// No description provided for @financeNoCategories.
  ///
  /// In en, this message translates to:
  /// **'No categories yet'**
  String get financeNoCategories;

  /// No description provided for @financeByYear.
  ///
  /// In en, this message translates to:
  /// **'By Year'**
  String get financeByYear;

  /// No description provided for @financeByMonth.
  ///
  /// In en, this message translates to:
  /// **'By Month'**
  String get financeByMonth;

  /// No description provided for @financeByDay.
  ///
  /// In en, this message translates to:
  /// **'By Day'**
  String get financeByDay;

  /// No description provided for @financeCustomRange.
  ///
  /// In en, this message translates to:
  /// **'Custom Range'**
  String get financeCustomRange;

  /// No description provided for @financeExpenseTrend.
  ///
  /// In en, this message translates to:
  /// **'Expense Trend'**
  String get financeExpenseTrend;

  /// No description provided for @financeIncomeTrend.
  ///
  /// In en, this message translates to:
  /// **'Income Trend'**
  String get financeIncomeTrend;

  /// No description provided for @financeAssetsTrend.
  ///
  /// In en, this message translates to:
  /// **'Assets Trend'**
  String get financeAssetsTrend;

  /// No description provided for @financeThisCategory.
  ///
  /// In en, this message translates to:
  /// **'this category'**
  String get financeThisCategory;

  /// No description provided for @financeNoCategoriesOfType.
  ///
  /// In en, this message translates to:
  /// **'No {type} categories'**
  String financeNoCategoriesOfType(String type);

  /// No description provided for @financeImportDefaults.
  ///
  /// In en, this message translates to:
  /// **'Import Defaults'**
  String get financeImportDefaults;

  /// No description provided for @financeCatFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get financeCatFood;

  /// No description provided for @financeCatTransport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get financeCatTransport;

  /// No description provided for @financeCatShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get financeCatShopping;

  /// No description provided for @financeCatRent.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get financeCatRent;

  /// No description provided for @financeCatDigital.
  ///
  /// In en, this message translates to:
  /// **'Digital'**
  String get financeCatDigital;

  /// No description provided for @financeCatEntertainment.
  ///
  /// In en, this message translates to:
  /// **'Entertainment'**
  String get financeCatEntertainment;

  /// No description provided for @financeCatHealthcare.
  ///
  /// In en, this message translates to:
  /// **'Healthcare'**
  String get financeCatHealthcare;

  /// No description provided for @financeCatEducation.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get financeCatEducation;

  /// No description provided for @financeCatSalary.
  ///
  /// In en, this message translates to:
  /// **'Salary'**
  String get financeCatSalary;

  /// No description provided for @financeCatBonus.
  ///
  /// In en, this message translates to:
  /// **'Bonus'**
  String get financeCatBonus;

  /// No description provided for @financeCatInvestment.
  ///
  /// In en, this message translates to:
  /// **'Investment'**
  String get financeCatInvestment;

  /// No description provided for @financeCatFreelance.
  ///
  /// In en, this message translates to:
  /// **'Freelance'**
  String get financeCatFreelance;

  /// No description provided for @intimacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Intimacy'**
  String get intimacyTitle;

  /// No description provided for @intimacyNewRecord.
  ///
  /// In en, this message translates to:
  /// **'New Record'**
  String get intimacyNewRecord;

  /// No description provided for @intimacyEditRecord.
  ///
  /// In en, this message translates to:
  /// **'Edit Record'**
  String get intimacyEditRecord;

  /// No description provided for @intimacySolo.
  ///
  /// In en, this message translates to:
  /// **'Solo'**
  String get intimacySolo;

  /// No description provided for @intimacyPartner.
  ///
  /// In en, this message translates to:
  /// **'Partner'**
  String get intimacyPartner;

  /// No description provided for @intimacyPartners.
  ///
  /// In en, this message translates to:
  /// **'Partners'**
  String get intimacyPartners;

  /// No description provided for @intimacyAddPartner.
  ///
  /// In en, this message translates to:
  /// **'Add Partner'**
  String get intimacyAddPartner;

  /// No description provided for @intimacyEditPartner.
  ///
  /// In en, this message translates to:
  /// **'Edit Partner'**
  String get intimacyEditPartner;

  /// No description provided for @intimacyToys.
  ///
  /// In en, this message translates to:
  /// **'Toys'**
  String get intimacyToys;

  /// No description provided for @intimacyAddToy.
  ///
  /// In en, this message translates to:
  /// **'Add Toy'**
  String get intimacyAddToy;

  /// No description provided for @intimacyEditToy.
  ///
  /// In en, this message translates to:
  /// **'Edit Toy'**
  String get intimacyEditToy;

  /// No description provided for @intimacyPleasure.
  ///
  /// In en, this message translates to:
  /// **'Pleasure'**
  String get intimacyPleasure;

  /// No description provided for @intimacyDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get intimacyDuration;

  /// No description provided for @intimacyThrustCount.
  ///
  /// In en, this message translates to:
  /// **'Thrust count'**
  String get intimacyThrustCount;

  /// No description provided for @intimacyThrustCountShort.
  ///
  /// In en, this message translates to:
  /// **'Thrust'**
  String get intimacyThrustCountShort;

  /// No description provided for @intimacyThrustCountHint.
  ///
  /// In en, this message translates to:
  /// **'Optional. Choose x100 for estimates or x1 for exact counts.'**
  String get intimacyThrustCountHint;

  /// No description provided for @intimacyAvgPleasure.
  ///
  /// In en, this message translates to:
  /// **'Avg pleasure'**
  String get intimacyAvgPleasure;

  /// No description provided for @intimacyAvgDuration.
  ///
  /// In en, this message translates to:
  /// **'Avg duration'**
  String get intimacyAvgDuration;

  /// No description provided for @intimacyThrustRate.
  ///
  /// In en, this message translates to:
  /// **'Thrust rate'**
  String get intimacyThrustRate;

  /// No description provided for @intimacyAvgThrustRate.
  ///
  /// In en, this message translates to:
  /// **'Avg thrust rate'**
  String get intimacyAvgThrustRate;

  /// No description provided for @intimacyLocation.
  ///
  /// In en, this message translates to:
  /// **'Location (optional)'**
  String get intimacyLocation;

  /// No description provided for @intimacyNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get intimacyNotes;

  /// No description provided for @intimacyOrgasm.
  ///
  /// In en, this message translates to:
  /// **'Had Orgasm?'**
  String get intimacyOrgasm;

  /// No description provided for @intimacyWatchedPorn.
  ///
  /// In en, this message translates to:
  /// **'Watched Porn?'**
  String get intimacyWatchedPorn;

  /// No description provided for @intimacyUsedCondom.
  ///
  /// In en, this message translates to:
  /// **'Used condom?'**
  String get intimacyUsedCondom;

  /// No description provided for @intimacyUsedCondomStatus.
  ///
  /// In en, this message translates to:
  /// **'Used condom'**
  String get intimacyUsedCondomStatus;

  /// No description provided for @intimacyTimer.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get intimacyTimer;

  /// No description provided for @intimacyNoRecords.
  ///
  /// In en, this message translates to:
  /// **'No records'**
  String get intimacyNoRecords;

  /// No description provided for @intimacyNoPartners.
  ///
  /// In en, this message translates to:
  /// **'No partners yet'**
  String get intimacyNoPartners;

  /// No description provided for @intimacyNoToys.
  ///
  /// In en, this message translates to:
  /// **'No toys yet'**
  String get intimacyNoToys;

  /// No description provided for @intimacyNoPartnersHint.
  ///
  /// In en, this message translates to:
  /// **'No partners — add one in Settings'**
  String get intimacyNoPartnersHint;

  /// No description provided for @intimacyShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get intimacyShowAll;

  /// No description provided for @intimacyShowAllRecords.
  ///
  /// In en, this message translates to:
  /// **'Show all records'**
  String get intimacyShowAllRecords;

  /// No description provided for @intimacyAllRecords.
  ///
  /// In en, this message translates to:
  /// **'All Records'**
  String get intimacyAllRecords;

  /// No description provided for @intimacyStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get intimacyStart;

  /// No description provided for @intimacyPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get intimacyPause;

  /// No description provided for @intimacyResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get intimacyResume;

  /// No description provided for @intimacyStopSave.
  ///
  /// In en, this message translates to:
  /// **'Stop & Save'**
  String get intimacyStopSave;

  /// No description provided for @intimacyReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get intimacyReset;

  /// No description provided for @intimacyTimerStartedAt.
  ///
  /// In en, this message translates to:
  /// **'Started at'**
  String get intimacyTimerStartedAt;

  /// No description provided for @intimacyTimerHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get intimacyTimerHistory;

  /// No description provided for @intimacyTimerRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get intimacyTimerRestore;

  /// No description provided for @intimacyTimerRestoreConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore this timer?'**
  String get intimacyTimerRestoreConfirmTitle;

  /// No description provided for @intimacyTimerRestoreConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'This will replace the current timer with this history entry and remove it from history.'**
  String get intimacyTimerRestoreConfirmMessage;

  /// No description provided for @intimacyTimerClearHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get intimacyTimerClearHistory;

  /// No description provided for @intimacyTimerRetention3d.
  ///
  /// In en, this message translates to:
  /// **'3 days'**
  String get intimacyTimerRetention3d;

  /// No description provided for @intimacyTimerRetention7d.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get intimacyTimerRetention7d;

  /// No description provided for @intimacyTimerRetention14d.
  ///
  /// In en, this message translates to:
  /// **'14 days'**
  String get intimacyTimerRetention14d;

  /// No description provided for @intimacyTimerRetentionForever.
  ///
  /// In en, this message translates to:
  /// **'Forever'**
  String get intimacyTimerRetentionForever;

  /// No description provided for @intimacyTimerKeepScreenAwake.
  ///
  /// In en, this message translates to:
  /// **'Keep screen awake'**
  String get intimacyTimerKeepScreenAwake;

  /// No description provided for @intimacyTimerKeepScreenAwakeDesc.
  ///
  /// In en, this message translates to:
  /// **'Remember this local timer preference.'**
  String get intimacyTimerKeepScreenAwakeDesc;

  /// No description provided for @intimacyThrustUndoHint.
  ///
  /// In en, this message translates to:
  /// **'Undo the last 100'**
  String get intimacyThrustUndoHint;

  /// No description provided for @intimacyRecordDetail.
  ///
  /// In en, this message translates to:
  /// **'Record details'**
  String get intimacyRecordDetail;

  /// No description provided for @intimacyThrustTimeline.
  ///
  /// In en, this message translates to:
  /// **'Thrust count over time'**
  String get intimacyThrustTimeline;

  /// No description provided for @intimacyThrustTimelineSmoothed.
  ///
  /// In en, this message translates to:
  /// **'Smoothed'**
  String get intimacyThrustTimelineSmoothed;

  /// No description provided for @intimacyThrustTimelineMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get intimacyThrustTimelineMinutes;

  /// No description provided for @intimacyNotRecorded.
  ///
  /// In en, this message translates to:
  /// **'Not recorded'**
  String get intimacyNotRecorded;

  /// No description provided for @intimacyDetailLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get intimacyDetailLocation;

  /// No description provided for @intimacyDetailNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get intimacyDetailNotes;

  /// No description provided for @intimacyOrgasmStatus.
  ///
  /// In en, this message translates to:
  /// **'Orgasm'**
  String get intimacyOrgasmStatus;

  /// No description provided for @intimacyWatchedPornStatus.
  ///
  /// In en, this message translates to:
  /// **'Watched porn'**
  String get intimacyWatchedPornStatus;

  /// No description provided for @intimacyManage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get intimacyManage;

  /// No description provided for @intimacyModuleVisible.
  ///
  /// In en, this message translates to:
  /// **'Visible'**
  String get intimacyModuleVisible;

  /// No description provided for @intimacyModuleHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get intimacyModuleHidden;

  /// No description provided for @intimacySortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get intimacySortNewest;

  /// No description provided for @intimacySortOldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest first'**
  String get intimacySortOldest;

  /// No description provided for @intimacySortPleasure.
  ///
  /// In en, this message translates to:
  /// **'Highest pleasure'**
  String get intimacySortPleasure;

  /// No description provided for @intimacySortDuration.
  ///
  /// In en, this message translates to:
  /// **'Longest duration'**
  String get intimacySortDuration;

  /// No description provided for @intimacyFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get intimacyFilterAll;

  /// No description provided for @intimacyFilterSolo.
  ///
  /// In en, this message translates to:
  /// **'Solo'**
  String get intimacyFilterSolo;

  /// No description provided for @intimacyFilterPartnered.
  ///
  /// In en, this message translates to:
  /// **'With partner'**
  String get intimacyFilterPartnered;

  /// No description provided for @intimacyFilterOrgasm.
  ///
  /// In en, this message translates to:
  /// **'Had orgasm'**
  String get intimacyFilterOrgasm;

  /// No description provided for @intimacyFilterNoOrgasm.
  ///
  /// In en, this message translates to:
  /// **'No orgasm'**
  String get intimacyFilterNoOrgasm;

  /// No description provided for @intimacyExportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get intimacyExportCsv;

  /// No description provided for @intimacyExportCsvSuccess.
  ///
  /// In en, this message translates to:
  /// **'CSV exported successfully'**
  String get intimacyExportCsvSuccess;

  /// No description provided for @intimacyExportCsvEmpty.
  ///
  /// In en, this message translates to:
  /// **'No records to export'**
  String get intimacyExportCsvEmpty;

  /// No description provided for @intimacyStartDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get intimacyStartDate;

  /// No description provided for @intimacyEndDate.
  ///
  /// In en, this message translates to:
  /// **'End Date'**
  String get intimacyEndDate;

  /// No description provided for @intimacyPurchaseDate.
  ///
  /// In en, this message translates to:
  /// **'Purchase Date'**
  String get intimacyPurchaseDate;

  /// No description provided for @intimacyRetiredDate.
  ///
  /// In en, this message translates to:
  /// **'Retired Date'**
  String get intimacyRetiredDate;

  /// No description provided for @intimacyBreakUp.
  ///
  /// In en, this message translates to:
  /// **'Break Up'**
  String get intimacyBreakUp;

  /// No description provided for @intimacyRetire.
  ///
  /// In en, this message translates to:
  /// **'Retire'**
  String get intimacyRetire;

  /// No description provided for @intimacyBody.
  ///
  /// In en, this message translates to:
  /// **'Body'**
  String get intimacyBody;

  /// No description provided for @intimacyTabRecords.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get intimacyTabRecords;

  /// No description provided for @intimacyBodyMeasurements.
  ///
  /// In en, this message translates to:
  /// **'Body Measurements'**
  String get intimacyBodyMeasurements;

  /// No description provided for @intimacyBodyMeasurementsFromWeight.
  ///
  /// In en, this message translates to:
  /// **'Shows each measurement\'s latest available value from the Weight module'**
  String get intimacyBodyMeasurementsFromWeight;

  /// No description provided for @intimacyBodyWeightSyncWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync with Weight module'**
  String get intimacyBodyWeightSyncWarningTitle;

  /// No description provided for @intimacyBodyWeightSyncWarning.
  ///
  /// In en, this message translates to:
  /// **'Changes made here will be synchronized with the Weight module and will create a new weight record.'**
  String get intimacyBodyWeightSyncWarning;

  /// No description provided for @intimacyBodyDontRemindAgain.
  ///
  /// In en, this message translates to:
  /// **'Do not remind me again'**
  String get intimacyBodyDontRemindAgain;

  /// No description provided for @intimacyBodyDontRemindAgainDesc.
  ///
  /// In en, this message translates to:
  /// **'Skip the warning when measurement changes create a new weight record'**
  String get intimacyBodyDontRemindAgainDesc;

  /// No description provided for @intimacyBodyUnderbust.
  ///
  /// In en, this message translates to:
  /// **'Underbust'**
  String get intimacyBodyUnderbust;

  /// No description provided for @intimacyBraSize.
  ///
  /// In en, this message translates to:
  /// **'Bra Size'**
  String get intimacyBraSize;

  /// No description provided for @intimacyBraStandard.
  ///
  /// In en, this message translates to:
  /// **'Sizing standard'**
  String get intimacyBraStandard;

  /// No description provided for @intimacyBraStandardEu.
  ///
  /// In en, this message translates to:
  /// **'EU / EN 13402'**
  String get intimacyBraStandardEu;

  /// No description provided for @intimacyBraStandardFrEs.
  ///
  /// In en, this message translates to:
  /// **'France / Spain'**
  String get intimacyBraStandardFrEs;

  /// No description provided for @intimacyBraStandardJp.
  ///
  /// In en, this message translates to:
  /// **'Japan / JIS'**
  String get intimacyBraStandardJp;

  /// No description provided for @intimacyBraStandardUk.
  ///
  /// In en, this message translates to:
  /// **'UK'**
  String get intimacyBraStandardUk;

  /// No description provided for @intimacyBraStandardUs.
  ///
  /// In en, this message translates to:
  /// **'US'**
  String get intimacyBraStandardUs;

  /// No description provided for @intimacyBraStandardAuNz.
  ///
  /// In en, this message translates to:
  /// **'Australia / New Zealand'**
  String get intimacyBraStandardAuNz;

  /// No description provided for @intimacyBraEstimatedSize.
  ///
  /// In en, this message translates to:
  /// **'Estimated size'**
  String get intimacyBraEstimatedSize;

  /// No description provided for @intimacyBraOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Outside the supported size range'**
  String get intimacyBraOutOfRange;

  /// No description provided for @intimacyBraEstimateDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'The calculated result is only an estimated size. The actual fit may vary by brand, garment design, and measurement method.'**
  String get intimacyBraEstimateDisclaimer;

  /// No description provided for @intimacyBraUsVariance.
  ///
  /// In en, this message translates to:
  /// **'US cup naming varies considerably between brands; treat the result as a rough estimate.'**
  String get intimacyBraUsVariance;

  /// No description provided for @intimacyBraHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'Bra size calculation'**
  String get intimacyBraHelpTitle;

  /// No description provided for @intimacyBraHelpEu.
  ///
  /// In en, this message translates to:
  /// **'EN 13402 rounds the underbust measurement to the nearest 5 cm band (58–62 → 60, 63–67 → 65, and so on). The cup letter comes from the difference between full bust and underbust: 10–12 cm → AA, then one letter per 2 cm up to 26–28 cm → H.'**
  String get intimacyBraHelpEu;

  /// No description provided for @intimacyBraHelpFrEs.
  ///
  /// In en, this message translates to:
  /// **'France / Spain uses the EU cup letters, and the band number is the EU band plus 15 (EU 70 → 85, EU 75 → 90, EU 80 → 95).'**
  String get intimacyBraHelpFrEs;

  /// No description provided for @intimacyBraHelpJp.
  ///
  /// In en, this message translates to:
  /// **'Japan / JIS rounds the underbust to the nearest 5 cm band and uses about 2.5 cm per cup step (10.0 cm → A, 12.5 cm → B, 15.0 cm → C, and so on), each step covering about ±1.25 cm. Sizes are written cup-first, for example C75.'**
  String get intimacyBraHelpJp;

  /// No description provided for @intimacyBraHelpUk.
  ///
  /// In en, this message translates to:
  /// **'UK bands convert from the EU band (EU 60 → 28, 65 → 30, 70 → 32, 75 → 34, 80 → 36). The cup increases one level for roughly every additional inch of difference: 1 in → A, 2 → B, 3 → C, 4 → D, 5 → DD, 6 → E, 7 → F, 8 → FF, 9 → G, 10 → GG, 11 → H.'**
  String get intimacyBraHelpUk;

  /// No description provided for @intimacyBraHelpUs.
  ///
  /// In en, this message translates to:
  /// **'US uses the same band numbers as the UK with the cup sequence A, B, C, D, DD/E, DDD/F, G, H, I, J, K, one level per additional inch of difference. US naming varies considerably between brands.'**
  String get intimacyBraHelpUs;

  /// No description provided for @intimacyBraHelpAuNz.
  ///
  /// In en, this message translates to:
  /// **'Australia / New Zealand uses UK cup letters with dress-size band numbers (UK 30 → 8, 32 → 10, 34 → 12, 36 → 14).'**
  String get intimacyBraHelpAuNz;

  /// No description provided for @intimacyCycleTitle.
  ///
  /// In en, this message translates to:
  /// **'Menstrual Cycle'**
  String get intimacyCycleTitle;

  /// No description provided for @intimacyCycleEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable menstrual-cycle tracking'**
  String get intimacyCycleEnable;

  /// No description provided for @intimacyCycleAddStart.
  ///
  /// In en, this message translates to:
  /// **'Add period start date'**
  String get intimacyCycleAddStart;

  /// No description provided for @intimacyCycleStartHint.
  ///
  /// In en, this message translates to:
  /// **'A period start date is the first day of continuous menstrual bleeding. Do not record isolated spotting as a start.'**
  String get intimacyCycleStartHint;

  /// No description provided for @intimacyCycleStartDates.
  ///
  /// In en, this message translates to:
  /// **'Period start dates'**
  String get intimacyCycleStartDates;

  /// No description provided for @intimacyCycleActualStart.
  ///
  /// In en, this message translates to:
  /// **'Actual start'**
  String get intimacyCycleActualStart;

  /// No description provided for @intimacyCyclePredictedStart.
  ///
  /// In en, this message translates to:
  /// **'Predicted start'**
  String get intimacyCyclePredictedStart;

  /// No description provided for @intimacyCyclePhaseMenstrual.
  ///
  /// In en, this message translates to:
  /// **'Menstrual'**
  String get intimacyCyclePhaseMenstrual;

  /// No description provided for @intimacyCyclePhaseFollicular.
  ///
  /// In en, this message translates to:
  /// **'Follicular'**
  String get intimacyCyclePhaseFollicular;

  /// No description provided for @intimacyCyclePhaseLuteal.
  ///
  /// In en, this message translates to:
  /// **'Luteal'**
  String get intimacyCyclePhaseLuteal;

  /// No description provided for @intimacyCycleFertileWindow.
  ///
  /// In en, this message translates to:
  /// **'Fertile window'**
  String get intimacyCycleFertileWindow;

  /// No description provided for @intimacyCycleOvulation.
  ///
  /// In en, this message translates to:
  /// **'Ovulation'**
  String get intimacyCycleOvulation;

  /// No description provided for @intimacyCycleEstimatedSuffix.
  ///
  /// In en, this message translates to:
  /// **'(estimated)'**
  String get intimacyCycleEstimatedSuffix;

  /// No description provided for @intimacyCycleLength.
  ///
  /// In en, this message translates to:
  /// **'Estimated cycle length: {days} days'**
  String intimacyCycleLength(int days);

  /// No description provided for @intimacyCycleDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Cycle and ovulation dates are estimates generated from recorded data. They must not be used as a method of contraception or as medical guidance.'**
  String get intimacyCycleDisclaimer;

  /// No description provided for @intimacyCycleShowOnCalendarUser.
  ///
  /// In en, this message translates to:
  /// **'Show my cycle on the home-page calendar'**
  String get intimacyCycleShowOnCalendarUser;

  /// No description provided for @intimacyCycleShowOnCalendarPartner.
  ///
  /// In en, this message translates to:
  /// **'Show this partner\'s cycle on the home-page calendar'**
  String get intimacyCycleShowOnCalendarPartner;

  /// No description provided for @intimacyCycleMe.
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get intimacyCycleMe;

  /// No description provided for @intimacyPsiSection.
  ///
  /// In en, this message translates to:
  /// **'Penis Measurements'**
  String get intimacyPsiSection;

  /// No description provided for @intimacyPsiErectLength.
  ///
  /// In en, this message translates to:
  /// **'Erect length'**
  String get intimacyPsiErectLength;

  /// No description provided for @intimacyPsiBaseCircumference.
  ///
  /// In en, this message translates to:
  /// **'Base circumference'**
  String get intimacyPsiBaseCircumference;

  /// No description provided for @intimacyPsiFrontCircumference.
  ///
  /// In en, this message translates to:
  /// **'Front circumference'**
  String get intimacyPsiFrontCircumference;

  /// No description provided for @intimacyPsiValue.
  ///
  /// In en, this message translates to:
  /// **'PSI'**
  String get intimacyPsiValue;

  /// No description provided for @intimacyPsiExplanation.
  ///
  /// In en, this message translates to:
  /// **'PSI is a size-reference index calculated by approximating the shape as a truncated cone. It is intended only for personal recording and comparison and does not represent health, function, attractiveness, or sexual performance.'**
  String get intimacyPsiExplanation;

  /// No description provided for @intimacyPsiReference.
  ///
  /// In en, this message translates to:
  /// **'Statistical reference for adult penile length and circumference: Wang Cuntong et al., \"A Systematic Analysis and Comparative Study of Adult Penile Length and Circumference in China and Other Countries\", Chinese Journal of Human Sexuality, 2020, Vol. 29, No. 9, pp. 143–148. The PSI formula itself does not originate from this publication.'**
  String get intimacyPsiReference;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get settingsGeneral;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @settingsWeekStartDay.
  ///
  /// In en, this message translates to:
  /// **'Week Starts On'**
  String get settingsWeekStartDay;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get settingsPrivacy;

  /// No description provided for @settingsIntimacyModule.
  ///
  /// In en, this message translates to:
  /// **'Intimacy Module'**
  String get settingsIntimacyModule;

  /// No description provided for @settingsData.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get settingsData;

  /// No description provided for @settingsStorageLocation.
  ///
  /// In en, this message translates to:
  /// **'Storage Location'**
  String get settingsStorageLocation;

  /// No description provided for @settingsStoragePathHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the directory path for storing data. Leave empty to use default.'**
  String get settingsStoragePathHint;

  /// No description provided for @settingsDirectoryPath.
  ///
  /// In en, this message translates to:
  /// **'Directory Path'**
  String get settingsDirectoryPath;

  /// No description provided for @settingsResetDefault.
  ///
  /// In en, this message translates to:
  /// **'Reset to Default'**
  String get settingsResetDefault;

  /// No description provided for @settingsResetDefaultLocation.
  ///
  /// In en, this message translates to:
  /// **'Storage location reset to default'**
  String get settingsResetDefaultLocation;

  /// No description provided for @settingsStoragePathUpdated.
  ///
  /// In en, this message translates to:
  /// **'Storage location updated'**
  String get settingsStoragePathUpdated;

  /// No description provided for @settingsOpenDataFolder.
  ///
  /// In en, this message translates to:
  /// **'Open Data Folder'**
  String get settingsOpenDataFolder;

  /// No description provided for @settingsOpenDataFolderDesc.
  ///
  /// In en, this message translates to:
  /// **'Open the application data directory'**
  String get settingsOpenDataFolderDesc;

  /// No description provided for @settingsWebDAVSync.
  ///
  /// In en, this message translates to:
  /// **'WebDAV Sync'**
  String get settingsWebDAVSync;

  /// No description provided for @settingsWebDAVNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Not configured'**
  String get settingsWebDAVNotConfigured;

  /// No description provided for @settingsWebDAVConfigured.
  ///
  /// In en, this message translates to:
  /// **'Configured'**
  String get settingsWebDAVConfigured;

  /// No description provided for @settingsWebDAVServerURL.
  ///
  /// In en, this message translates to:
  /// **'Server URL'**
  String get settingsWebDAVServerURL;

  /// No description provided for @settingsWebDAVUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get settingsWebDAVUsername;

  /// No description provided for @settingsWebDAVPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get settingsWebDAVPassword;

  /// No description provided for @settingsWebDAVRemotePath.
  ///
  /// In en, this message translates to:
  /// **'Remote Path'**
  String get settingsWebDAVRemotePath;

  /// No description provided for @settingsWebDAVTestConnection.
  ///
  /// In en, this message translates to:
  /// **'Test Connection'**
  String get settingsWebDAVTestConnection;

  /// No description provided for @settingsWebDAVConnectionSuccess.
  ///
  /// In en, this message translates to:
  /// **'Connection successful'**
  String get settingsWebDAVConnectionSuccess;

  /// No description provided for @settingsWebDAVConnectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection failed'**
  String get settingsWebDAVConnectionFailed;

  /// No description provided for @settingsWebDAVSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync Now'**
  String get settingsWebDAVSyncNow;

  /// No description provided for @settingsWebDAVAutoSync.
  ///
  /// In en, this message translates to:
  /// **'Auto-sync'**
  String get settingsWebDAVAutoSync;

  /// No description provided for @settingsWebDAVAutoSyncDesc.
  ///
  /// In en, this message translates to:
  /// **'Automatically sync after editing and when the app resumes'**
  String get settingsWebDAVAutoSyncDesc;

  /// No description provided for @settingsWebDAVSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing…'**
  String get settingsWebDAVSyncing;

  /// No description provided for @settingsWebDAVSyncSuccess.
  ///
  /// In en, this message translates to:
  /// **'Sync completed'**
  String get settingsWebDAVSyncSuccess;

  /// No description provided for @settingsWebDAVSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed'**
  String get settingsWebDAVSyncFailed;

  /// No description provided for @settingsWebDAVAutoSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Auto-sync failed'**
  String get settingsWebDAVAutoSyncFailed;

  /// No description provided for @settingsWebDAVAutoSyncConflict.
  ///
  /// In en, this message translates to:
  /// **'Auto-sync found conflicts'**
  String get settingsWebDAVAutoSyncConflict;

  /// No description provided for @settingsWebDAVLastSuccess.
  ///
  /// In en, this message translates to:
  /// **'Last successful sync'**
  String get settingsWebDAVLastSuccess;

  /// No description provided for @settingsWebDAVConflictTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync Conflicts'**
  String get settingsWebDAVConflictTitle;

  /// No description provided for @settingsWebDAVConflictDesc.
  ///
  /// In en, this message translates to:
  /// **'Both local and remote have changes for the following records. Choose which version to keep for each:'**
  String get settingsWebDAVConflictDesc;

  /// No description provided for @settingsWebDAVKeepLocal.
  ///
  /// In en, this message translates to:
  /// **'Keep Local'**
  String get settingsWebDAVKeepLocal;

  /// No description provided for @settingsWebDAVKeepRemote.
  ///
  /// In en, this message translates to:
  /// **'Keep Remote'**
  String get settingsWebDAVKeepRemote;

  /// No description provided for @settingsWebDAVConflictApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get settingsWebDAVConflictApply;

  /// No description provided for @settingsWebDAVNextcloud.
  ///
  /// In en, this message translates to:
  /// **'Nextcloud Preset'**
  String get settingsWebDAVNextcloud;

  /// No description provided for @settingsWebDAVSyncImageWarnings.
  ///
  /// In en, this message translates to:
  /// **'Sync completed, but {count} image(s) failed to transfer'**
  String settingsWebDAVSyncImageWarnings(int count);

  /// No description provided for @settingsWebDAVForceUpload.
  ///
  /// In en, this message translates to:
  /// **'Force Upload'**
  String get settingsWebDAVForceUpload;

  /// No description provided for @settingsWebDAVForceDownload.
  ///
  /// In en, this message translates to:
  /// **'Force Download'**
  String get settingsWebDAVForceDownload;

  /// No description provided for @settingsWebDAVForceUploadConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Force upload?'**
  String get settingsWebDAVForceUploadConfirmTitle;

  /// No description provided for @settingsWebDAVForceUploadConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This will overwrite all remote data and images with your local copies. Remote changes since the last sync will be lost.'**
  String get settingsWebDAVForceUploadConfirmBody;

  /// No description provided for @settingsWebDAVForceDownloadConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Force download?'**
  String get settingsWebDAVForceDownloadConfirmTitle;

  /// No description provided for @settingsWebDAVForceDownloadConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This will replace all local data and images with the remote copies. Local changes since the last sync will be lost.'**
  String get settingsWebDAVForceDownloadConfirmBody;

  /// No description provided for @syncPhaseConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get syncPhaseConnecting;

  /// No description provided for @syncPhaseDownloadingData.
  ///
  /// In en, this message translates to:
  /// **'Downloading {file} ({current}/{total})'**
  String syncPhaseDownloadingData(String file, int current, int total);

  /// No description provided for @syncPhaseMerging.
  ///
  /// In en, this message translates to:
  /// **'Merging {file}…'**
  String syncPhaseMerging(String file);

  /// No description provided for @syncPhaseUploadingData.
  ///
  /// In en, this message translates to:
  /// **'Uploading {file}…'**
  String syncPhaseUploadingData(String file);

  /// No description provided for @syncPhaseUploadingImages.
  ///
  /// In en, this message translates to:
  /// **'Uploading images ({current}/{total})'**
  String syncPhaseUploadingImages(int current, int total);

  /// No description provided for @syncPhaseDownloadingImages.
  ///
  /// In en, this message translates to:
  /// **'Downloading images ({current}/{total})'**
  String syncPhaseDownloadingImages(int current, int total);

  /// No description provided for @settingsWebDAVCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom Server'**
  String get settingsWebDAVCustom;

  /// No description provided for @settingsImportExport.
  ///
  /// In en, this message translates to:
  /// **'Import / Export'**
  String get settingsImportExport;

  /// No description provided for @settingsExportJSON.
  ///
  /// In en, this message translates to:
  /// **'Export Data'**
  String get settingsExportJSON;

  /// No description provided for @settingsExportCSV.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get settingsExportCSV;

  /// No description provided for @csvExportFinance.
  ///
  /// In en, this message translates to:
  /// **'Export Finance CSV'**
  String get csvExportFinance;

  /// No description provided for @csvExportFinanceDesc.
  ///
  /// In en, this message translates to:
  /// **'Finance transactions as plaintext'**
  String get csvExportFinanceDesc;

  /// No description provided for @csvExportIntimacy.
  ///
  /// In en, this message translates to:
  /// **'Export Intimacy CSV'**
  String get csvExportIntimacy;

  /// No description provided for @csvExportIntimacyDesc.
  ///
  /// In en, this message translates to:
  /// **'Intimacy records as plaintext'**
  String get csvExportIntimacyDesc;

  /// No description provided for @csvExportWeight.
  ///
  /// In en, this message translates to:
  /// **'Export Weight CSV'**
  String get csvExportWeight;

  /// No description provided for @csvExportWeightDesc.
  ///
  /// In en, this message translates to:
  /// **'Weight records as plaintext'**
  String get csvExportWeightDesc;

  /// No description provided for @settingsExportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Exported successfully'**
  String get settingsExportSuccess;

  /// No description provided for @settingsExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed'**
  String get settingsExportFailed;

  /// No description provided for @settingsImportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Imported successfully'**
  String get settingsImportSuccess;

  /// No description provided for @settingsImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed'**
  String get settingsImportFailed;

  /// No description provided for @settingsImportUnsupportedType.
  ///
  /// In en, this message translates to:
  /// **'Unsupported file type. Please select a .zip, .json, or .csv file.'**
  String get settingsImportUnsupportedType;

  /// No description provided for @settingsImportConfirm.
  ///
  /// In en, this message translates to:
  /// **'This will replace all current data. Continue?'**
  String get settingsImportConfirm;

  /// No description provided for @settingsExportCSVWarning.
  ///
  /// In en, this message translates to:
  /// **'CSV data will be exported as plaintext. Continue?'**
  String get settingsExportCSVWarning;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @settingsAboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About MyDay!!!!!'**
  String get settingsAboutTitle;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get commonDiscard;

  /// No description provided for @commonDiscardChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get commonDiscardChangesTitle;

  /// No description provided for @commonDiscardChangesMessage.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes. Discard them and close?'**
  String get commonDiscardChangesMessage;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// No description provided for @commonAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonAdd;

  /// No description provided for @commonDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get commonDate;

  /// No description provided for @commonConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get commonConfirm;

  /// No description provided for @commonYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get commonYes;

  /// No description provided for @commonNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get commonNo;

  /// No description provided for @commonOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get commonName;

  /// No description provided for @commonEmojiOptional.
  ///
  /// In en, this message translates to:
  /// **'Emoji (optional)'**
  String get commonEmojiOptional;

  /// No description provided for @commonOptional.
  ///
  /// In en, this message translates to:
  /// **'optional'**
  String get commonOptional;

  /// No description provided for @commonDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete {item}?'**
  String commonDeleteConfirm(String item);

  /// No description provided for @commonMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count}min'**
  String commonMinutes(int count);

  /// No description provided for @settingsExportSection.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get settingsExportSection;

  /// No description provided for @settingsImportSection.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get settingsImportSection;

  /// No description provided for @settingsExportFullBackup.
  ///
  /// In en, this message translates to:
  /// **'Full backup of all data'**
  String get settingsExportFullBackup;

  /// No description provided for @settingsExportJSONPlaintext.
  ///
  /// In en, this message translates to:
  /// **'All data will be exported as a ZIP archive'**
  String get settingsExportJSONPlaintext;

  /// No description provided for @settingsExportCSVPlaintext.
  ///
  /// In en, this message translates to:
  /// **'Finance transactions as plaintext'**
  String get settingsExportCSVPlaintext;

  /// No description provided for @settingsImportRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore from ZIP or JSON backup'**
  String get settingsImportRestore;

  /// No description provided for @settingsImportData.
  ///
  /// In en, this message translates to:
  /// **'Import Data'**
  String get settingsImportData;

  /// No description provided for @csvImportFinance.
  ///
  /// In en, this message translates to:
  /// **'Import Finance CSV'**
  String get csvImportFinance;

  /// No description provided for @csvImportFinanceDesc.
  ///
  /// In en, this message translates to:
  /// **'Merge transactions from CSV (will not overwrite existing data)'**
  String get csvImportFinanceDesc;

  /// No description provided for @csvImportIntimacy.
  ///
  /// In en, this message translates to:
  /// **'Import Intimacy CSV'**
  String get csvImportIntimacy;

  /// No description provided for @csvImportIntimacyDesc.
  ///
  /// In en, this message translates to:
  /// **'Merge records from CSV (will not overwrite existing data)'**
  String get csvImportIntimacyDesc;

  /// No description provided for @csvImportConfirm.
  ///
  /// In en, this message translates to:
  /// **'CSV data will be merged into existing records. Continue?'**
  String get csvImportConfirm;

  /// No description provided for @csvImportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Imported {count} records successfully'**
  String csvImportSuccess(int count);

  /// No description provided for @csvImportFailed.
  ///
  /// In en, this message translates to:
  /// **'CSV import failed'**
  String get csvImportFailed;

  /// No description provided for @csvImportEmpty.
  ///
  /// In en, this message translates to:
  /// **'No valid records found in CSV'**
  String get csvImportEmpty;

  /// No description provided for @csvTemplate.
  ///
  /// In en, this message translates to:
  /// **'CSV Templates'**
  String get csvTemplate;

  /// No description provided for @csvTemplateFinance.
  ///
  /// In en, this message translates to:
  /// **'Download Finance Template'**
  String get csvTemplateFinance;

  /// No description provided for @csvTemplateIntimacy.
  ///
  /// In en, this message translates to:
  /// **'Download Intimacy Template'**
  String get csvTemplateIntimacy;

  /// No description provided for @csvTemplateSaved.
  ///
  /// In en, this message translates to:
  /// **'Template saved'**
  String get csvTemplateSaved;

  /// No description provided for @settingsWebDAVDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get settingsWebDAVDisconnect;

  /// No description provided for @settingsWebDAVConfigSaved.
  ///
  /// In en, this message translates to:
  /// **'Configuration saved'**
  String get settingsWebDAVConfigSaved;

  /// No description provided for @settingsWebDAVConfigRemoved.
  ///
  /// In en, this message translates to:
  /// **'Configuration removed'**
  String get settingsWebDAVConfigRemoved;

  /// No description provided for @commonDontAskMinutes.
  ///
  /// In en, this message translates to:
  /// **'Don\'t ask for 5 minutes'**
  String get commonDontAskMinutes;

  /// No description provided for @intimacyHideConfirm.
  ///
  /// In en, this message translates to:
  /// **'Hiding the module will not delete your data. You can re-enable it anytime.'**
  String get intimacyHideConfirm;

  /// No description provided for @settingsLicense.
  ///
  /// In en, this message translates to:
  /// **'License (GPLv3)'**
  String get settingsLicense;

  /// No description provided for @settingsLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open Source Licenses'**
  String get settingsLicenses;

  /// No description provided for @settingsPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get settingsPrivacyPolicy;

  /// No description provided for @settingsDesktop.
  ///
  /// In en, this message translates to:
  /// **'Desktop'**
  String get settingsDesktop;

  /// No description provided for @settingsMinimizeToTray.
  ///
  /// In en, this message translates to:
  /// **'Minimize to Tray'**
  String get settingsMinimizeToTray;

  /// No description provided for @settingsCloseToTray.
  ///
  /// In en, this message translates to:
  /// **'Close to Tray'**
  String get settingsCloseToTray;

  /// No description provided for @financeBankPresets.
  ///
  /// In en, this message translates to:
  /// **'Bank Presets'**
  String get financeBankPresets;

  /// No description provided for @financeBankSearch.
  ///
  /// In en, this message translates to:
  /// **'Search bank or app…'**
  String get financeBankSearch;

  /// No description provided for @financeBankNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matching banks found'**
  String get financeBankNoResults;

  /// No description provided for @financeDataUnreadableTitle.
  ///
  /// In en, this message translates to:
  /// **'Finance data cannot be read'**
  String get financeDataUnreadableTitle;

  /// No description provided for @financeDataUnreadableMessage.
  ///
  /// In en, this message translates to:
  /// **'The finance file exists but is not valid data. Editing is disabled so the file cannot be overwritten. Restore a backup or replace the damaged file, then retry.'**
  String get financeDataUnreadableMessage;

  /// No description provided for @financeDataRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get financeDataRetry;

  /// No description provided for @financeDataWriteBlocked.
  ///
  /// In en, this message translates to:
  /// **'Finance data is unreadable. Save is blocked to protect the existing file.'**
  String get financeDataWriteBlocked;

  /// No description provided for @intimacyDataUnreadableTitle.
  ///
  /// In en, this message translates to:
  /// **'Intimacy data cannot be read'**
  String get intimacyDataUnreadableTitle;

  /// No description provided for @intimacyDataUnreadableMessage.
  ///
  /// In en, this message translates to:
  /// **'The intimacy file exists but is not valid data. Editing is disabled so the file cannot be overwritten. Restore a backup or replace the damaged file, then retry.'**
  String get intimacyDataUnreadableMessage;

  /// No description provided for @intimacyDataRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get intimacyDataRetry;

  /// No description provided for @intimacyDataWriteBlocked.
  ///
  /// In en, this message translates to:
  /// **'Intimacy data is unreadable. Save is blocked to protect the existing file.'**
  String get intimacyDataWriteBlocked;

  /// No description provided for @weightDataUnreadableTitle.
  ///
  /// In en, this message translates to:
  /// **'Weight data cannot be read'**
  String get weightDataUnreadableTitle;

  /// No description provided for @weightDataUnreadableMessage.
  ///
  /// In en, this message translates to:
  /// **'The weight file exists but is not valid data. Editing is disabled so the file cannot be overwritten. Restore a backup or replace the damaged file, then retry.'**
  String get weightDataUnreadableMessage;

  /// No description provided for @weightDataRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get weightDataRetry;

  /// No description provided for @weightDataWriteBlocked.
  ///
  /// In en, this message translates to:
  /// **'Weight data is unreadable. Save is blocked to protect the existing file.'**
  String get weightDataWriteBlocked;

  /// No description provided for @todoDataUnreadableTitle.
  ///
  /// In en, this message translates to:
  /// **'Todo data cannot be read'**
  String get todoDataUnreadableTitle;

  /// No description provided for @todoDataUnreadableMessage.
  ///
  /// In en, this message translates to:
  /// **'The todo file exists but is not valid data. Editing is disabled so the file cannot be overwritten. Restore a backup or replace the damaged file, then retry.'**
  String get todoDataUnreadableMessage;

  /// No description provided for @todoDataRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get todoDataRetry;

  /// No description provided for @todoDataWriteBlocked.
  ///
  /// In en, this message translates to:
  /// **'Todo data is unreadable. Save is blocked to protect the existing file.'**
  String get todoDataWriteBlocked;

  /// No description provided for @financeSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get financeSubscriptions;

  /// No description provided for @financeSubscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get financeSubscription;

  /// No description provided for @financeAddSubscription.
  ///
  /// In en, this message translates to:
  /// **'Add Subscription'**
  String get financeAddSubscription;

  /// No description provided for @financeEditSubscription.
  ///
  /// In en, this message translates to:
  /// **'Edit Subscription'**
  String get financeEditSubscription;

  /// No description provided for @financeStartDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get financeStartDate;

  /// No description provided for @financeTrialDays.
  ///
  /// In en, this message translates to:
  /// **'Trial Days'**
  String get financeTrialDays;

  /// No description provided for @financeBillingCycle.
  ///
  /// In en, this message translates to:
  /// **'Billing Cycle'**
  String get financeBillingCycle;

  /// No description provided for @financeBillingCycleMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get financeBillingCycleMonthly;

  /// No description provided for @financeBillingCycleYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get financeBillingCycleYearly;

  /// No description provided for @financeEveryXMonths.
  ///
  /// In en, this message translates to:
  /// **'Every {count} month(s)'**
  String financeEveryXMonths(int count);

  /// No description provided for @financeEveryXYears.
  ///
  /// In en, this message translates to:
  /// **'Every {count} year(s)'**
  String financeEveryXYears(int count);

  /// No description provided for @financeBillingDay.
  ///
  /// In en, this message translates to:
  /// **'Billing Day'**
  String get financeBillingDay;

  /// No description provided for @financeBillingMonth.
  ///
  /// In en, this message translates to:
  /// **'Billing Month'**
  String get financeBillingMonth;

  /// No description provided for @financeMonthlyDue.
  ///
  /// In en, this message translates to:
  /// **'Monthly Due'**
  String get financeMonthlyDue;

  /// No description provided for @financeMonthlyAvg.
  ///
  /// In en, this message translates to:
  /// **'Monthly Avg'**
  String get financeMonthlyAvg;

  /// No description provided for @financeYearlyAvg.
  ///
  /// In en, this message translates to:
  /// **'Yearly Avg'**
  String get financeYearlyAvg;

  /// No description provided for @financeNoSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'No subscriptions'**
  String get financeNoSubscriptions;

  /// No description provided for @financeActiveSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get financeActiveSubscriptions;

  /// No description provided for @financeHistoricalSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get financeHistoricalSubscriptions;

  /// No description provided for @financeCancelSubscription.
  ///
  /// In en, this message translates to:
  /// **'Cancel Subscription'**
  String get financeCancelSubscription;

  /// No description provided for @financeCancelImmediate.
  ///
  /// In en, this message translates to:
  /// **'Cancel Now'**
  String get financeCancelImmediate;

  /// No description provided for @financeCancelAtExpiry.
  ///
  /// In en, this message translates to:
  /// **'Cancel at Expiry'**
  String get financeCancelAtExpiry;

  /// No description provided for @financeNextBilling.
  ///
  /// In en, this message translates to:
  /// **'Next Billing'**
  String get financeNextBilling;

  /// No description provided for @financeExpiryDate.
  ///
  /// In en, this message translates to:
  /// **'Expiry'**
  String get financeExpiryDate;

  /// No description provided for @financeTotalSpent.
  ///
  /// In en, this message translates to:
  /// **'Total Spent'**
  String get financeTotalSpent;

  /// No description provided for @financeImportHistory.
  ///
  /// In en, this message translates to:
  /// **'Import Historical Transactions'**
  String get financeImportHistory;

  /// No description provided for @financeImportHistoryDesc.
  ///
  /// In en, this message translates to:
  /// **'Start date is before today. Import historical transactions?'**
  String get financeImportHistoryDesc;

  /// No description provided for @financeThisSubscription.
  ///
  /// In en, this message translates to:
  /// **'this subscription'**
  String get financeThisSubscription;

  /// No description provided for @financeCancelledOn.
  ///
  /// In en, this message translates to:
  /// **'Cancelled {date}'**
  String financeCancelledOn(String date);

  /// No description provided for @financeInterval.
  ///
  /// In en, this message translates to:
  /// **'Interval'**
  String get financeInterval;

  /// No description provided for @financeImage.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get financeImage;

  /// No description provided for @financePickImage.
  ///
  /// In en, this message translates to:
  /// **'Pick Image'**
  String get financePickImage;

  /// No description provided for @financeChangeImage.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get financeChangeImage;

  /// No description provided for @financeUpcomingRenewals.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Renewals'**
  String get financeUpcomingRenewals;

  /// No description provided for @financeSubscriptionReminder.
  ///
  /// In en, this message translates to:
  /// **'Subscription Reminder'**
  String get financeSubscriptionReminder;

  /// No description provided for @financeReminderTime.
  ///
  /// In en, this message translates to:
  /// **'Notification Time'**
  String get financeReminderTime;

  /// No description provided for @financeReminderEnabled.
  ///
  /// In en, this message translates to:
  /// **'Notify upcoming renewals'**
  String get financeReminderEnabled;

  /// No description provided for @financeSubscriptionDueSoon.
  ///
  /// In en, this message translates to:
  /// **'{name} is due in {days} day(s)'**
  String financeSubscriptionDueSoon(String name, int days);

  /// No description provided for @financeSubscriptionDueToday.
  ///
  /// In en, this message translates to:
  /// **'{name} is due today'**
  String financeSubscriptionDueToday(String name);

  /// No description provided for @financeSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get financeSortBy;

  /// No description provided for @financeSortByRenewal.
  ///
  /// In en, this message translates to:
  /// **'By Renewal Date'**
  String get financeSortByRenewal;

  /// No description provided for @financeSortByName.
  ///
  /// In en, this message translates to:
  /// **'By Name'**
  String get financeSortByName;

  /// No description provided for @financeSortByBank.
  ///
  /// In en, this message translates to:
  /// **'By Bank / App'**
  String get financeSortByBank;

  /// No description provided for @financeSortCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get financeSortCustom;

  /// No description provided for @financeSortReorder.
  ///
  /// In en, this message translates to:
  /// **'Reorder'**
  String get financeSortReorder;

  /// No description provided for @financeSortDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get financeSortDone;

  /// No description provided for @financeRestoreSubscription.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get financeRestoreSubscription;

  /// No description provided for @backupTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backupTitle;

  /// No description provided for @backupLocalOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Recovery points stay on this device. WebDAV sync only transfers current data.'**
  String get backupLocalOnlyNote;

  /// No description provided for @backupLatest.
  ///
  /// In en, this message translates to:
  /// **'Latest backup'**
  String get backupLatest;

  /// No description provided for @backupFull.
  ///
  /// In en, this message translates to:
  /// **'Full backup'**
  String get backupFull;

  /// No description provided for @backupProtection.
  ///
  /// In en, this message translates to:
  /// **'Before restore'**
  String get backupProtection;

  /// No description provided for @backupChangeCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 change} other{{count} changes}}'**
  String backupChangeCount(int count);

  /// No description provided for @backupUnchanged.
  ///
  /// In en, this message translates to:
  /// **'No changes since your last backup'**
  String get backupUnchanged;

  /// No description provided for @backupRestoreWarning.
  ///
  /// In en, this message translates to:
  /// **'Restoring pauses automatic sync. Check the result before turning it back on.'**
  String get backupRestoreWarning;

  /// No description provided for @replicaTitle.
  ///
  /// In en, this message translates to:
  /// **'WebDAV v2 · Incremental sync'**
  String get replicaTitle;

  /// No description provided for @replicaIntro.
  ///
  /// In en, this message translates to:
  /// **'Sync only changed records and images. Check the server before switching this device.'**
  String get replicaIntro;

  /// No description provided for @replicaConfigure.
  ///
  /// In en, this message translates to:
  /// **'Save your WebDAV connection first. Keep the original folder path.'**
  String get replicaConfigure;

  /// No description provided for @replicaStart.
  ///
  /// In en, this message translates to:
  /// **'Set up v2'**
  String get replicaStart;

  /// No description provided for @replicaCheck.
  ///
  /// In en, this message translates to:
  /// **'Check server'**
  String get replicaCheck;

  /// No description provided for @replicaDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Check this location with temporary test files. After you confirm, this device will use SQLite. Its old local files stay in place. Older apps cannot see new edits. The server can read synced data. Use HTTPS.'**
  String get replicaDisclosure;

  /// No description provided for @replicaLocalSource.
  ///
  /// In en, this message translates to:
  /// **'Use this device and skip the old cloud data'**
  String get replicaLocalSource;

  /// No description provided for @replicaLegacySource.
  ///
  /// In en, this message translates to:
  /// **'Preview data from the old cloud folder'**
  String get replicaLegacySource;

  /// No description provided for @replicaChoose.
  ///
  /// In en, this message translates to:
  /// **'This folder has no v2 library. Choose the initial data once. Pause editing on older devices before importing old cloud data.'**
  String get replicaChoose;

  /// No description provided for @replicaJoin.
  ///
  /// In en, this message translates to:
  /// **'Join the existing v2 library'**
  String get replicaJoin;

  /// No description provided for @replicaInitialize.
  ///
  /// In en, this message translates to:
  /// **'Create the first v2 library here'**
  String get replicaInitialize;

  /// No description provided for @replicaReview.
  ///
  /// In en, this message translates to:
  /// **'Review differences'**
  String get replicaReview;

  /// No description provided for @replicaReviewHint.
  ///
  /// In en, this message translates to:
  /// **'Expand a row to compare. When joining or importing, cloud values are selected by default. Choose any local changes to keep. Original files stay on this device. Automatic sync starts off.'**
  String get replicaReviewHint;

  /// No description provided for @replicaActivate.
  ///
  /// In en, this message translates to:
  /// **'Confirm and switch to v2'**
  String get replicaActivate;

  /// No description provided for @replicaReady.
  ///
  /// In en, this message translates to:
  /// **'This device uses v2. Keep the current server, account and folder.'**
  String get replicaReady;

  /// No description provided for @replicaPending.
  ///
  /// In en, this message translates to:
  /// **'Pending changes'**
  String get replicaPending;

  /// No description provided for @replicaRevision.
  ///
  /// In en, this message translates to:
  /// **'Cloud revision'**
  String get replicaRevision;

  /// No description provided for @replicaConflicts.
  ///
  /// In en, this message translates to:
  /// **'Conflicts to review'**
  String get replicaConflicts;

  /// No description provided for @replicaLocal.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get replicaLocal;

  /// No description provided for @replicaCloud.
  ///
  /// In en, this message translates to:
  /// **'Cloud'**
  String get replicaCloud;

  /// No description provided for @replicaAbsent.
  ///
  /// In en, this message translates to:
  /// **'Absent'**
  String get replicaAbsent;

  /// No description provided for @replicaApply.
  ///
  /// In en, this message translates to:
  /// **'Apply choices'**
  String get replicaApply;

  /// No description provided for @replicaPaused.
  ///
  /// In en, this message translates to:
  /// **'Publishing is paused after a restore. Check the restored data first. Approving allows the next sync to publish changes, including deletions. Automatic sync stays off.'**
  String get replicaPaused;

  /// No description provided for @replicaApprove.
  ///
  /// In en, this message translates to:
  /// **'Allow sync after restore'**
  String get replicaApprove;

  /// No description provided for @replicaFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not finish. Check connectivity and available storage, then try again.'**
  String get replicaFailure;

  /// No description provided for @replicaAddress.
  ///
  /// In en, this message translates to:
  /// **'Check the WebDAV address and folder. For Nextcloud, copy the WebDAV address from Files settings.'**
  String get replicaAddress;

  /// No description provided for @replicaLocked.
  ///
  /// In en, this message translates to:
  /// **'The server has locked the file. Let other uploads finish, then try again in the same folder.'**
  String get replicaLocked;

  /// No description provided for @replicaLimited.
  ///
  /// In en, this message translates to:
  /// **'The server is limiting requests. Wait a few minutes and try again.'**
  String get replicaLimited;

  /// No description provided for @replicaQuota.
  ///
  /// In en, this message translates to:
  /// **'The server is out of space. Check your account quota before trying again.'**
  String get replicaQuota;

  /// No description provided for @replicaServer.
  ///
  /// In en, this message translates to:
  /// **'The WebDAV request failed. Check the server and proxy settings, then try again.'**
  String get replicaServer;

  /// No description provided for @replicaNetwork.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the server. Check your network, the WebDAV address and the HTTPS certificate.'**
  String get replicaNetwork;

  /// No description provided for @replicaUnsupported.
  ///
  /// In en, this message translates to:
  /// **'The server failed the concurrent write test. Use a WebDAV server that supports exclusive creation and strong ETags.'**
  String get replicaUnsupported;

  /// No description provided for @replicaChanged.
  ///
  /// In en, this message translates to:
  /// **'Data changed or another operation is running. Finish any earlier sync or conflict review, then reopen setup.'**
  String get replicaChanged;

  /// No description provided for @replicaDenied.
  ///
  /// In en, this message translates to:
  /// **'Check account credentials and folder permissions.'**
  String get replicaDenied;

  /// No description provided for @replicaInvalid.
  ///
  /// In en, this message translates to:
  /// **'Check the app folder, data format and referenced images. Invalid data cannot be activated.'**
  String get replicaInvalid;

  /// No description provided for @replicaReconnect.
  ///
  /// In en, this message translates to:
  /// **'Reconnect to the original server, account and folder. Local v2 data stays on this device.'**
  String get replicaReconnect;

  /// No description provided for @replicaWorking.
  ///
  /// In en, this message translates to:
  /// **'Processing data…'**
  String get replicaWorking;

  /// No description provided for @replicaVerify.
  ///
  /// In en, this message translates to:
  /// **'Checking local data'**
  String get replicaVerify;

  /// No description provided for @replicaPublish.
  ///
  /// In en, this message translates to:
  /// **'Uploading and verifying the library'**
  String get replicaPublish;

  /// No description provided for @replicaInstall.
  ///
  /// In en, this message translates to:
  /// **'Switching local storage'**
  String get replicaInstall;

  /// No description provided for @replicaRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh preview'**
  String get replicaRefresh;

  /// No description provided for @replicaRecheck.
  ///
  /// In en, this message translates to:
  /// **'Check for an existing library'**
  String get replicaRecheck;

  /// No description provided for @replicaBusy.
  ///
  /// In en, this message translates to:
  /// **'Another operation is running. Your preview and choices are saved here. Try again when it finishes.'**
  String get replicaBusy;

  /// No description provided for @replicaLegacyConflict.
  ///
  /// In en, this message translates to:
  /// **'There are unresolved changes from file sync. Close setup, choose Sync now and review each conflict.'**
  String get replicaLegacyConflict;

  /// No description provided for @replicaLegacyUncertain.
  ///
  /// In en, this message translates to:
  /// **'A previous upload is unconfirmed. Close setup and use Sync now on the original account and folder to check it.'**
  String get replicaLegacyUncertain;

  /// No description provided for @replicaLocalChanged.
  ///
  /// In en, this message translates to:
  /// **'Local data changed after the preview. Refresh the preview and review the updated data before confirming.'**
  String get replicaLocalChanged;

  /// No description provided for @replicaRemoteChanged.
  ///
  /// In en, this message translates to:
  /// **'The cloud library changed. Check the same folder again and review the latest version.'**
  String get replicaRemoteChanged;

  /// No description provided for @replicaLegacyBusy.
  ///
  /// In en, this message translates to:
  /// **'The old cloud folder is locked. Let the old client finish syncing, then preview it again.'**
  String get replicaLegacyBusy;

  /// No description provided for @replicaLegacyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No old data was found here. Check the folder, or use this device if it has everything you need.'**
  String get replicaLegacyEmpty;

  /// No description provided for @replicaReconcile.
  ///
  /// In en, this message translates to:
  /// **'The server may already have registered the library. Keep the folder intact. Check again to join it if present.'**
  String get replicaReconcile;

  /// No description provided for @replicaLocalReview.
  ///
  /// In en, this message translates to:
  /// **'Confirm to upload these records and images to the folder shown above and switch this device to SQLite. The original files stay on this device. Auto-sync starts off.'**
  String get replicaLocalReview;

  /// No description provided for @replicaSource.
  ///
  /// In en, this message translates to:
  /// **'Choose initial data'**
  String get replicaSource;

  /// No description provided for @backupIncrementalFailed.
  ///
  /// In en, this message translates to:
  /// **'Incremental backup failed. Turn off Incremental backup and create a full backup first. Then check the data and linked images.'**
  String get backupIncrementalFailed;

  /// No description provided for @replicaImages.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get replicaImages;

  /// No description provided for @syncPending.
  ///
  /// In en, this message translates to:
  /// **'Local changes waiting to sync'**
  String get syncPending;

  /// No description provided for @syncUncertain.
  ///
  /// In en, this message translates to:
  /// **'Upload unconfirmed. The next sync will check the server.'**
  String get syncUncertain;

  /// No description provided for @syncRetry.
  ///
  /// In en, this message translates to:
  /// **'Next retry'**
  String get syncRetry;

  /// No description provided for @backupActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not finish the backup operation. Check available storage and try again.'**
  String get backupActionFailed;

  /// No description provided for @backupSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get backupSettings;

  /// No description provided for @backupAutoDaily.
  ///
  /// In en, this message translates to:
  /// **'Auto Backup'**
  String get backupAutoDaily;

  /// No description provided for @backupAutoDailyDesc.
  ///
  /// In en, this message translates to:
  /// **'Automatically creates one backup per day'**
  String get backupAutoDailyDesc;

  /// No description provided for @backupRetention.
  ///
  /// In en, this message translates to:
  /// **'Retention Period'**
  String get backupRetention;

  /// No description provided for @backupRetentionForever.
  ///
  /// In en, this message translates to:
  /// **'Keep forever'**
  String get backupRetentionForever;

  /// No description provided for @backupRetentionDays.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String backupRetentionDays(int count);

  /// No description provided for @backupManual.
  ///
  /// In en, this message translates to:
  /// **'Manual Backup'**
  String get backupManual;

  /// No description provided for @backupCreateNow.
  ///
  /// In en, this message translates to:
  /// **'Create Backup'**
  String get backupCreateNow;

  /// No description provided for @backupHistory.
  ///
  /// In en, this message translates to:
  /// **'History ({count})'**
  String backupHistory(int count);

  /// No description provided for @backupEmpty.
  ///
  /// In en, this message translates to:
  /// **'No backups yet'**
  String get backupEmpty;

  /// No description provided for @backupCreated.
  ///
  /// In en, this message translates to:
  /// **'Backup created'**
  String get backupCreated;

  /// No description provided for @backupFailed.
  ///
  /// In en, this message translates to:
  /// **'Backup failed'**
  String get backupFailed;

  /// No description provided for @backupRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get backupRestore;

  /// No description provided for @backupRestoreConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm Restore'**
  String get backupRestoreConfirmTitle;

  /// No description provided for @backupRestoreConfirmDesc.
  ///
  /// In en, this message translates to:
  /// **'This will overwrite the selected data with the backup. Continue?'**
  String get backupRestoreConfirmDesc;

  /// No description provided for @backupRestoreSelectModules.
  ///
  /// In en, this message translates to:
  /// **'Select Modules to Restore'**
  String get backupRestoreSelectModules;

  /// No description provided for @backupRestoreAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get backupRestoreAll;

  /// No description provided for @backupRestoreSuccess.
  ///
  /// In en, this message translates to:
  /// **'Backup restored'**
  String get backupRestoreSuccess;

  /// No description provided for @backupRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Restore failed'**
  String get backupRestoreFailed;

  /// No description provided for @backupRestoreMissingImages.
  ///
  /// In en, this message translates to:
  /// **'Restored, but {count} image(s) were missing from the backup image store'**
  String backupRestoreMissingImages(int count);

  /// No description provided for @backupDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Backup'**
  String get backupDeleteConfirmTitle;

  /// No description provided for @backupDeleteConfirmDesc.
  ///
  /// In en, this message translates to:
  /// **'This backup will be permanently deleted. This cannot be undone.'**
  String get backupDeleteConfirmDesc;

  /// No description provided for @backupModuleTodo.
  ///
  /// In en, this message translates to:
  /// **'Todo'**
  String get backupModuleTodo;

  /// No description provided for @backupModuleFinance.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get backupModuleFinance;

  /// No description provided for @backupModuleRates.
  ///
  /// In en, this message translates to:
  /// **'Exchange Rates'**
  String get backupModuleRates;

  /// No description provided for @backupModuleIntimacy.
  ///
  /// In en, this message translates to:
  /// **'Intimacy'**
  String get backupModuleIntimacy;

  /// No description provided for @backupModuleWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get backupModuleWeight;

  /// No description provided for @backupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Local backups and recovery points'**
  String get backupSubtitle;

  /// No description provided for @backupIncremental.
  ///
  /// In en, this message translates to:
  /// **'Incremental backup'**
  String get backupIncremental;

  /// No description provided for @backupIncrementalHelp.
  ///
  /// In en, this message translates to:
  /// **'Save changes and referenced images. Keep the entire timeline-v3 folder together. Older versions cannot open these recovery points.'**
  String get backupIncrementalHelp;

  /// No description provided for @backupCorrupt.
  ///
  /// In en, this message translates to:
  /// **'Corrupted'**
  String get backupCorrupt;

  /// No description provided for @backupRestoredSyncDisabled.
  ///
  /// In en, this message translates to:
  /// **'Backup restored. Auto-sync has been disabled to protect the restored data.'**
  String get backupRestoredSyncDisabled;

  /// No description provided for @backupForceUploadPrompt.
  ///
  /// In en, this message translates to:
  /// **'Upload the restored data to WebDAV now? The remote data will be overwritten with the restored local data.'**
  String get backupForceUploadPrompt;

  /// No description provided for @backupForceUploadSkip.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get backupForceUploadSkip;

  /// No description provided for @backupForceUploadDone.
  ///
  /// In en, this message translates to:
  /// **'Force upload completed'**
  String get backupForceUploadDone;

  /// No description provided for @backupForceUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Force upload failed'**
  String get backupForceUploadFailed;

  /// No description provided for @intimacyRecordCount.
  ///
  /// In en, this message translates to:
  /// **'{count} records'**
  String intimacyRecordCount(int count);

  /// No description provided for @weightTitle.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weightTitle;

  /// No description provided for @weightSetHeight.
  ///
  /// In en, this message translates to:
  /// **'Set Height'**
  String get weightSetHeight;

  /// No description provided for @weightNoRecords.
  ///
  /// In en, this message translates to:
  /// **'No weight records yet'**
  String get weightNoRecords;

  /// No description provided for @weightAddRecord.
  ///
  /// In en, this message translates to:
  /// **'Add Record'**
  String get weightAddRecord;

  /// No description provided for @weightEditRecord.
  ///
  /// In en, this message translates to:
  /// **'Edit Record'**
  String get weightEditRecord;

  /// No description provided for @weightKg.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get weightKg;

  /// No description provided for @weightHeightCm.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get weightHeightCm;

  /// No description provided for @weightMeasurements.
  ///
  /// In en, this message translates to:
  /// **'Measurements'**
  String get weightMeasurements;

  /// No description provided for @weightBust.
  ///
  /// In en, this message translates to:
  /// **'Bust'**
  String get weightBust;

  /// No description provided for @weightWaist.
  ///
  /// In en, this message translates to:
  /// **'Waist'**
  String get weightWaist;

  /// No description provided for @weightHip.
  ///
  /// In en, this message translates to:
  /// **'Hip'**
  String get weightHip;

  /// No description provided for @weightMeasurementTrend.
  ///
  /// In en, this message translates to:
  /// **'Measurements'**
  String get weightMeasurementTrend;

  /// No description provided for @weightWaistHipRatio.
  ///
  /// In en, this message translates to:
  /// **'WHR'**
  String get weightWaistHipRatio;

  /// No description provided for @weightNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get weightNote;

  /// No description provided for @weightNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Optional note'**
  String get weightNoteHint;

  /// No description provided for @weightChart.
  ///
  /// In en, this message translates to:
  /// **'Trend'**
  String get weightChart;

  /// No description provided for @weightAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get weightAll;

  /// No description provided for @weightHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get weightHistory;

  /// No description provided for @weightShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all records'**
  String get weightShowAll;

  /// No description provided for @weightDays.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get weightDays;

  /// No description provided for @weightDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'days ago'**
  String get weightDaysAgo;

  /// No description provided for @weightWeeksAgo.
  ///
  /// In en, this message translates to:
  /// **'weeks ago'**
  String get weightWeeksAgo;

  /// No description provided for @weightToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get weightToday;

  /// No description provided for @weightYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get weightYesterday;

  /// No description provided for @weightRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get weightRecent;

  /// No description provided for @weightExportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get weightExportCsv;

  /// No description provided for @weightExportCsvSuccess.
  ///
  /// In en, this message translates to:
  /// **'Weight data exported successfully'**
  String get weightExportCsvSuccess;

  /// No description provided for @weightExportCsvEmpty.
  ///
  /// In en, this message translates to:
  /// **'No weight records to export'**
  String get weightExportCsvEmpty;

  /// No description provided for @csvImportWeight.
  ///
  /// In en, this message translates to:
  /// **'Import Weight CSV'**
  String get csvImportWeight;

  /// No description provided for @csvImportWeightDesc.
  ///
  /// In en, this message translates to:
  /// **'Merge weight records from CSV (Date, Time, Weight, optional measurements)'**
  String get csvImportWeightDesc;

  /// No description provided for @csvTemplateWeight.
  ///
  /// In en, this message translates to:
  /// **'Download Weight Template'**
  String get csvTemplateWeight;

  /// No description provided for @financeSubscriptionPresets.
  ///
  /// In en, this message translates to:
  /// **'Quick Fill'**
  String get financeSubscriptionPresets;

  /// No description provided for @intimacyPurchaseLink.
  ///
  /// In en, this message translates to:
  /// **'Purchase Link'**
  String get intimacyPurchaseLink;

  /// No description provided for @intimacyPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get intimacyPrice;

  /// No description provided for @intimacyTotalCost.
  ///
  /// In en, this message translates to:
  /// **'Total cost'**
  String get intimacyTotalCost;

  /// No description provided for @intimacyDailyCost.
  ///
  /// In en, this message translates to:
  /// **'Daily cost'**
  String get intimacyDailyCost;

  /// No description provided for @intimacyCostTrend.
  ///
  /// In en, this message translates to:
  /// **'Cost trend'**
  String get intimacyCostTrend;

  /// No description provided for @intimacyCostHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get intimacyCostHistory;

  /// No description provided for @intimacyCostProjection.
  ///
  /// In en, this message translates to:
  /// **'Projection'**
  String get intimacyCostProjection;

  /// No description provided for @intimacyToyCosts.
  ///
  /// In en, this message translates to:
  /// **'Toy costs'**
  String get intimacyToyCosts;

  /// No description provided for @intimacyActiveCost.
  ///
  /// In en, this message translates to:
  /// **'Active cost'**
  String get intimacyActiveCost;

  /// No description provided for @intimacyRetiredCostFinalized.
  ///
  /// In en, this message translates to:
  /// **'Retired toy costs are finalized, so no future trend is shown.'**
  String get intimacyRetiredCostFinalized;

  /// No description provided for @intimacyPositions.
  ///
  /// In en, this message translates to:
  /// **'Positions'**
  String get intimacyPositions;

  /// No description provided for @intimacyAddPosition.
  ///
  /// In en, this message translates to:
  /// **'Add Position'**
  String get intimacyAddPosition;

  /// No description provided for @intimacyEditPosition.
  ///
  /// In en, this message translates to:
  /// **'Edit Position'**
  String get intimacyEditPosition;

  /// No description provided for @intimacyNoPositions.
  ///
  /// In en, this message translates to:
  /// **'No positions yet'**
  String get intimacyNoPositions;

  /// No description provided for @intimacyImportDefaults.
  ///
  /// In en, this message translates to:
  /// **'Import Defaults'**
  String get intimacyImportDefaults;

  /// No description provided for @intimacyTrend.
  ///
  /// In en, this message translates to:
  /// **'Trend'**
  String get intimacyTrend;

  /// No description provided for @intimacyFrequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get intimacyFrequency;

  /// No description provided for @intimacyChartNoData.
  ///
  /// In en, this message translates to:
  /// **'Not enough data'**
  String get intimacyChartNoData;

  /// No description provided for @weightTrend.
  ///
  /// In en, this message translates to:
  /// **'Trend'**
  String get weightTrend;

  /// No description provided for @weightRaw.
  ///
  /// In en, this message translates to:
  /// **'Actual'**
  String get weightRaw;

  /// No description provided for @weightReminder.
  ///
  /// In en, this message translates to:
  /// **'Weight Reminder'**
  String get weightReminder;

  /// No description provided for @weightReminderNone.
  ///
  /// In en, this message translates to:
  /// **'No Reminder'**
  String get weightReminderNone;

  /// No description provided for @weightReminderOnce.
  ///
  /// In en, this message translates to:
  /// **'Once Daily'**
  String get weightReminderOnce;

  /// No description provided for @weightReminderTwice.
  ///
  /// In en, this message translates to:
  /// **'Twice Daily (Morning & Evening)'**
  String get weightReminderTwice;

  /// No description provided for @weightReminderMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get weightReminderMorning;

  /// No description provided for @weightReminderEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get weightReminderEvening;

  /// No description provided for @weightReminderSkipWindow.
  ///
  /// In en, this message translates to:
  /// **'Skip if already logged'**
  String get weightReminderSkipWindow;

  /// No description provided for @weightReminderSkipWindowValue.
  ///
  /// In en, this message translates to:
  /// **'{hours} h before reminder'**
  String weightReminderSkipWindowValue(String hours);

  /// No description provided for @weightReminderSkipWindowHours.
  ///
  /// In en, this message translates to:
  /// **'Hours before reminder'**
  String get weightReminderSkipWindowHours;

  /// No description provided for @commonChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get commonChange;

  /// No description provided for @commonPickImage.
  ///
  /// In en, this message translates to:
  /// **'Pick Image'**
  String get commonPickImage;

  /// No description provided for @commonRemoveIcon.
  ///
  /// In en, this message translates to:
  /// **'Remove icon'**
  String get commonRemoveIcon;

  /// No description provided for @commonPickIcon.
  ///
  /// In en, this message translates to:
  /// **'Pick an icon'**
  String get commonPickIcon;

  /// No description provided for @commonNoData.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get commonNoData;

  /// No description provided for @commonWeekGroup.
  ///
  /// In en, this message translates to:
  /// **'{year} Week {week} ({range})'**
  String commonWeekGroup(int year, int week, String range);

  /// No description provided for @todoDailyReminders.
  ///
  /// In en, this message translates to:
  /// **'Daily Reminders'**
  String get todoDailyReminders;

  /// No description provided for @todoRemindReviewHint.
  ///
  /// In en, this message translates to:
  /// **'Remind to review today\'s Todo list'**
  String get todoRemindReviewHint;

  /// No description provided for @todoRemindUndoneHint.
  ///
  /// In en, this message translates to:
  /// **'Remind if tasks are still undone'**
  String get todoRemindUndoneHint;

  /// No description provided for @todoTapReturnToday.
  ///
  /// In en, this message translates to:
  /// **'Tap to return to today'**
  String get todoTapReturnToday;

  /// No description provided for @todoCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get todoCalendar;

  /// No description provided for @todoWeekMon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get todoWeekMon;

  /// No description provided for @todoWeekTue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get todoWeekTue;

  /// No description provided for @todoWeekWed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get todoWeekWed;

  /// No description provided for @todoWeekThu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get todoWeekThu;

  /// No description provided for @todoWeekFri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get todoWeekFri;

  /// No description provided for @todoWeekSat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get todoWeekSat;

  /// No description provided for @todoWeekSun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get todoWeekSun;

  /// No description provided for @todoCalendarSomeDaily.
  ///
  /// In en, this message translates to:
  /// **'Some daily'**
  String get todoCalendarSomeDaily;

  /// No description provided for @todoCalendarAllDaily.
  ///
  /// In en, this message translates to:
  /// **'All daily'**
  String get todoCalendarAllDaily;

  /// No description provided for @todoCalendarAllDone.
  ///
  /// In en, this message translates to:
  /// **'All done'**
  String get todoCalendarAllDone;

  /// No description provided for @todoCalendarScheduledTodo.
  ///
  /// In en, this message translates to:
  /// **'Scheduled todo'**
  String get todoCalendarScheduledTodo;

  /// No description provided for @todoDailyScore.
  ///
  /// In en, this message translates to:
  /// **'Daily Score'**
  String get todoDailyScore;

  /// No description provided for @todoDailyScoreHint.
  ///
  /// In en, this message translates to:
  /// **'Rate the day as a whole from -5 to 5. Default is 0.'**
  String get todoDailyScoreHint;

  /// No description provided for @todoScoreTrend.
  ///
  /// In en, this message translates to:
  /// **'Daily Score Trend'**
  String get todoScoreTrend;

  /// No description provided for @todoJoyfulDays.
  ///
  /// In en, this message translates to:
  /// **'Joyful Days'**
  String get todoJoyfulDays;

  /// No description provided for @todoSufferingDays.
  ///
  /// In en, this message translates to:
  /// **'Suffering Days'**
  String get todoSufferingDays;

  /// No description provided for @todoNoJoyfulDays.
  ///
  /// In en, this message translates to:
  /// **'No joyful days this month.'**
  String get todoNoJoyfulDays;

  /// No description provided for @todoNoSufferingDays.
  ///
  /// In en, this message translates to:
  /// **'No suffering days this month.'**
  String get todoNoSufferingDays;

  /// No description provided for @todoWhatNeedsDone.
  ///
  /// In en, this message translates to:
  /// **'What needs to be done?'**
  String get todoWhatNeedsDone;

  /// No description provided for @todoReminderAt.
  ///
  /// In en, this message translates to:
  /// **'Reminder: {time}'**
  String todoReminderAt(String time);

  /// No description provided for @todoAddReminder.
  ///
  /// In en, this message translates to:
  /// **'Add reminder (optional)'**
  String get todoAddReminder;

  /// No description provided for @todoScheduledAt.
  ///
  /// In en, this message translates to:
  /// **'Scheduled: {date}'**
  String todoScheduledAt(String date);

  /// No description provided for @todoSetScheduledDate.
  ///
  /// In en, this message translates to:
  /// **'Set scheduled date'**
  String get todoSetScheduledDate;

  /// No description provided for @todoSetStartDate.
  ///
  /// In en, this message translates to:
  /// **'Set start date'**
  String get todoSetStartDate;

  /// No description provided for @todoCompletedAt.
  ///
  /// In en, this message translates to:
  /// **'Completed: {date}'**
  String todoCompletedAt(String date);

  /// No description provided for @todoSetCompletedDate.
  ///
  /// In en, this message translates to:
  /// **'Set completed date'**
  String get todoSetCompletedDate;

  /// No description provided for @todoSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get todoSortBy;

  /// No description provided for @todoSortByAdded.
  ///
  /// In en, this message translates to:
  /// **'By Added Time'**
  String get todoSortByAdded;

  /// No description provided for @todoSortByDueDate.
  ///
  /// In en, this message translates to:
  /// **'By Due Date'**
  String get todoSortByDueDate;

  /// No description provided for @todoSortByName.
  ///
  /// In en, this message translates to:
  /// **'By Name'**
  String get todoSortByName;

  /// No description provided for @todoSortCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get todoSortCustom;

  /// No description provided for @weightUnitKg.
  ///
  /// In en, this message translates to:
  /// **'kg'**
  String get weightUnitKg;

  /// No description provided for @weightValueKg.
  ///
  /// In en, this message translates to:
  /// **'{value} kg'**
  String weightValueKg(String value);

  /// No description provided for @positionMissionary.
  ///
  /// In en, this message translates to:
  /// **'Missionary'**
  String get positionMissionary;

  /// No description provided for @positionCowgirl.
  ///
  /// In en, this message translates to:
  /// **'Cowgirl'**
  String get positionCowgirl;

  /// No description provided for @positionDoggyStyle.
  ///
  /// In en, this message translates to:
  /// **'Doggy Style'**
  String get positionDoggyStyle;

  /// No description provided for @positionReverseCowgirl.
  ///
  /// In en, this message translates to:
  /// **'Reverse Cowgirl'**
  String get positionReverseCowgirl;

  /// No description provided for @positionSpooning.
  ///
  /// In en, this message translates to:
  /// **'Spooning'**
  String get positionSpooning;

  /// No description provided for @positionStanding.
  ///
  /// In en, this message translates to:
  /// **'Standing'**
  String get positionStanding;

  /// No description provided for @position69.
  ///
  /// In en, this message translates to:
  /// **'69'**
  String get position69;

  /// No description provided for @positionLotus.
  ///
  /// In en, this message translates to:
  /// **'Lotus'**
  String get positionLotus;

  /// No description provided for @positionProneBone.
  ///
  /// In en, this message translates to:
  /// **'Prone Bone'**
  String get positionProneBone;

  /// No description provided for @notifTodoMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning! Time to review and update your Todo list 📝'**
  String get notifTodoMorning;

  /// No description provided for @notifTodoCompletion.
  ///
  /// In en, this message translates to:
  /// **'Don\'t forget to complete your remaining tasks today!'**
  String get notifTodoCompletion;

  /// No description provided for @notifTodoUncompleted.
  ///
  /// In en, this message translates to:
  /// **'You still have {count} uncompleted tasks today!'**
  String notifTodoUncompleted(int count);

  /// No description provided for @notifWeightReminder.
  ///
  /// In en, this message translates to:
  /// **'Time to log your weight! ⚖️'**
  String get notifWeightReminder;

  /// No description provided for @notifUpcomingRenewals.
  ///
  /// In en, this message translates to:
  /// **'Upcoming renewals: {list}'**
  String notifUpcomingRenewals(String list);

  /// No description provided for @notifSubscriptionToday.
  ///
  /// In en, this message translates to:
  /// **'{name}(today)'**
  String notifSubscriptionToday(String name);

  /// No description provided for @notifSubscriptionDays.
  ///
  /// In en, this message translates to:
  /// **'{name}({days}d)'**
  String notifSubscriptionDays(String name, int days);

  /// No description provided for @trayShow.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get trayShow;

  /// No description provided for @trayQuit.
  ///
  /// In en, this message translates to:
  /// **'Quit'**
  String get trayQuit;

  /// No description provided for @filePickerExportLocation.
  ///
  /// In en, this message translates to:
  /// **'Choose export location'**
  String get filePickerExportLocation;

  /// No description provided for @filePickerBackupFile.
  ///
  /// In en, this message translates to:
  /// **'Choose backup file'**
  String get filePickerBackupFile;

  /// No description provided for @filePickerCsvFile.
  ///
  /// In en, this message translates to:
  /// **'Choose CSV file'**
  String get filePickerCsvFile;

  /// No description provided for @filePickerSaveTemplate.
  ///
  /// In en, this message translates to:
  /// **'Save template to'**
  String get filePickerSaveTemplate;

  /// No description provided for @financeBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get financeBalance;

  /// No description provided for @financeEditAccount.
  ///
  /// In en, this message translates to:
  /// **'Edit Account'**
  String get financeEditAccount;

  /// No description provided for @financeNewAccount.
  ///
  /// In en, this message translates to:
  /// **'New Account'**
  String get financeNewAccount;

  /// No description provided for @financeAccountTypeFund.
  ///
  /// In en, this message translates to:
  /// **'Fund'**
  String get financeAccountTypeFund;

  /// No description provided for @financeAccountTypeCredit.
  ///
  /// In en, this message translates to:
  /// **'Credit'**
  String get financeAccountTypeCredit;

  /// No description provided for @financeAccountTypeRecharge.
  ///
  /// In en, this message translates to:
  /// **'Recharge'**
  String get financeAccountTypeRecharge;

  /// No description provided for @financeAccountTypeFinancial.
  ///
  /// In en, this message translates to:
  /// **'Financial'**
  String get financeAccountTypeFinancial;

  /// No description provided for @financeAccountName.
  ///
  /// In en, this message translates to:
  /// **'Account Name'**
  String get financeAccountName;

  /// No description provided for @financeBankApp.
  ///
  /// In en, this message translates to:
  /// **'Bank / App'**
  String get financeBankApp;

  /// No description provided for @financeBankAppHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. ICBC, Alipay'**
  String get financeBankAppHint;

  /// No description provided for @financeCardNumber.
  ///
  /// In en, this message translates to:
  /// **'Card Number (optional)'**
  String get financeCardNumber;

  /// No description provided for @financeCardNumberHint.
  ///
  /// In en, this message translates to:
  /// **'Last 4 digits'**
  String get financeCardNumberHint;

  /// No description provided for @financeFeeWaiverConditions.
  ///
  /// In en, this message translates to:
  /// **'Monthly fee waiver'**
  String get financeFeeWaiverConditions;

  /// No description provided for @financeFeeWaiverConditionsHint.
  ///
  /// In en, this message translates to:
  /// **'Optional criteria for avoiding monthly maintenance fees.'**
  String get financeFeeWaiverConditionsHint;

  /// No description provided for @financeFeeWaiverMinimumBalance.
  ///
  /// In en, this message translates to:
  /// **'Minimum balance'**
  String get financeFeeWaiverMinimumBalance;

  /// No description provided for @financeFeeWaiverMinimumBalanceHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 1500'**
  String get financeFeeWaiverMinimumBalanceHint;

  /// No description provided for @financeFeeWaiverMonthlyDeposit.
  ///
  /// In en, this message translates to:
  /// **'Monthly incoming transfer'**
  String get financeFeeWaiverMonthlyDeposit;

  /// No description provided for @financeFeeWaiverMonthlyDepositHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 500'**
  String get financeFeeWaiverMonthlyDepositHint;

  /// No description provided for @financeFeeWaiverSeparator.
  ///
  /// In en, this message translates to:
  /// **' or '**
  String get financeFeeWaiverSeparator;

  /// No description provided for @financeIcon.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get financeIcon;

  /// No description provided for @financeForceBalance.
  ///
  /// In en, this message translates to:
  /// **'Force Balance'**
  String get financeForceBalance;

  /// No description provided for @financeCurrentBalance.
  ///
  /// In en, this message translates to:
  /// **'Current Balance'**
  String get financeCurrentBalance;

  /// No description provided for @financeCurrentBalanceHint.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to calculate from transactions'**
  String get financeCurrentBalanceHint;

  /// No description provided for @financeAsOfToday.
  ///
  /// In en, this message translates to:
  /// **'As of today'**
  String get financeAsOfToday;

  /// No description provided for @financeBalanceEffectiveDate.
  ///
  /// In en, this message translates to:
  /// **'Balance effective date'**
  String get financeBalanceEffectiveDate;

  /// No description provided for @financeFetchIcon.
  ///
  /// In en, this message translates to:
  /// **'Fetch Icon'**
  String get financeFetchIcon;

  /// No description provided for @financeAccountsCategories.
  ///
  /// In en, this message translates to:
  /// **'Accounts & Categories'**
  String get financeAccountsCategories;

  /// No description provided for @financeEditRate.
  ///
  /// In en, this message translates to:
  /// **'Edit Rate'**
  String get financeEditRate;

  /// No description provided for @financeNewRate.
  ///
  /// In en, this message translates to:
  /// **'New Exchange Rate'**
  String get financeNewRate;

  /// No description provided for @financeFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get financeFrom;

  /// No description provided for @financeTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get financeTo;

  /// No description provided for @financeRate.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get financeRate;

  /// No description provided for @financeRateHint.
  ///
  /// In en, this message translates to:
  /// **'1 {from} = ? {to}'**
  String financeRateHint(String from, String to);

  /// No description provided for @financeNoRates.
  ///
  /// In en, this message translates to:
  /// **'No exchange rates configured'**
  String get financeNoRates;

  /// No description provided for @financeNoExpenseData.
  ///
  /// In en, this message translates to:
  /// **'No expense data for this period'**
  String get financeNoExpenseData;

  /// No description provided for @financeUncategorized.
  ///
  /// In en, this message translates to:
  /// **'Uncategorized'**
  String get financeUncategorized;

  /// No description provided for @financeTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get financeTotal;

  /// No description provided for @financeSelectDateRange.
  ///
  /// In en, this message translates to:
  /// **'Select a date range'**
  String get financeSelectDateRange;

  /// No description provided for @financeNoTransactionData.
  ///
  /// In en, this message translates to:
  /// **'No transaction data for this period'**
  String get financeNoTransactionData;

  /// No description provided for @financeReceivedAmount.
  ///
  /// In en, this message translates to:
  /// **'Received Amount ({currency})'**
  String financeReceivedAmount(String currency);

  /// No description provided for @financeReceivedAmountHelper.
  ///
  /// In en, this message translates to:
  /// **'Amount received in target account currency'**
  String get financeReceivedAmountHelper;

  /// No description provided for @financeNoteHint.
  ///
  /// In en, this message translates to:
  /// **'What was this for?'**
  String get financeNoteHint;

  /// No description provided for @financeFromAccount.
  ///
  /// In en, this message translates to:
  /// **'From Account'**
  String get financeFromAccount;

  /// No description provided for @financeToAccount.
  ///
  /// In en, this message translates to:
  /// **'To Account'**
  String get financeToAccount;

  /// No description provided for @financeThisAccount.
  ///
  /// In en, this message translates to:
  /// **'this account'**
  String get financeThisAccount;

  /// No description provided for @commonThisRecord.
  ///
  /// In en, this message translates to:
  /// **'this record'**
  String get commonThisRecord;

  /// No description provided for @financeBalanceAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Balance Adjustment'**
  String get financeBalanceAdjustment;

  /// No description provided for @financeCatCreditCardPayment.
  ///
  /// In en, this message translates to:
  /// **'Credit Card Payment'**
  String get financeCatCreditCardPayment;

  /// No description provided for @financeCatFixedDeposit.
  ///
  /// In en, this message translates to:
  /// **'Fixed Deposit Maturity'**
  String get financeCatFixedDeposit;

  /// No description provided for @financeCatInternalTransfer.
  ///
  /// In en, this message translates to:
  /// **'Internal Transfer'**
  String get financeCatInternalTransfer;

  /// No description provided for @financeCatLoanRepayment.
  ///
  /// In en, this message translates to:
  /// **'Loan Repayment'**
  String get financeCatLoanRepayment;

  /// No description provided for @financeCatInvestmentTransfer.
  ///
  /// In en, this message translates to:
  /// **'Investment Transfer'**
  String get financeCatInvestmentTransfer;

  /// No description provided for @financeCatReimburse.
  ///
  /// In en, this message translates to:
  /// **'Reimbursement'**
  String get financeCatReimburse;

  /// No description provided for @settingsAutoStart.
  ///
  /// In en, this message translates to:
  /// **'Launch at Startup'**
  String get settingsAutoStart;

  /// No description provided for @settingsApiEnabled.
  ///
  /// In en, this message translates to:
  /// **'Local API Server'**
  String get settingsApiEnabled;

  /// No description provided for @settingsApiServer.
  ///
  /// In en, this message translates to:
  /// **'API Server Settings'**
  String get settingsApiServer;

  /// No description provided for @settingsApiRunning.
  ///
  /// In en, this message translates to:
  /// **'Running on port {port}'**
  String settingsApiRunning(int port);

  /// No description provided for @settingsApiStopped.
  ///
  /// In en, this message translates to:
  /// **'Stopped'**
  String get settingsApiStopped;

  /// No description provided for @settingsApiNeedCredentials.
  ///
  /// In en, this message translates to:
  /// **'Set username and password before listening on non-localhost'**
  String get settingsApiNeedCredentials;

  /// No description provided for @settingsApiRestarted.
  ///
  /// In en, this message translates to:
  /// **'API server restarted on port {port}'**
  String settingsApiRestarted(int port);

  /// No description provided for @settingsApiListenAddress.
  ///
  /// In en, this message translates to:
  /// **'Listen Address'**
  String get settingsApiListenAddress;

  /// No description provided for @settingsApiPort.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get settingsApiPort;

  /// No description provided for @settingsApiUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get settingsApiUsername;

  /// No description provided for @settingsApiPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get settingsApiPassword;

  /// No description provided for @todoRecurrence.
  ///
  /// In en, this message translates to:
  /// **'Recurrence'**
  String get todoRecurrence;

  /// No description provided for @todoRecurrenceNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get todoRecurrenceNone;

  /// No description provided for @todoRecurrenceEveryNDays.
  ///
  /// In en, this message translates to:
  /// **'Every {n} days'**
  String todoRecurrenceEveryNDays(int n);

  /// No description provided for @todoRecurrenceMonthlyOnDay.
  ///
  /// In en, this message translates to:
  /// **'Every month on the {n}th'**
  String todoRecurrenceMonthlyOnDay(int n);

  /// No description provided for @todoRecurrenceYearlyOnDate.
  ///
  /// In en, this message translates to:
  /// **'Every year on {month}/{day}'**
  String todoRecurrenceYearlyOnDate(int month, int day);

  /// No description provided for @todoNextOccurrence.
  ///
  /// In en, this message translates to:
  /// **'Schedule Next Occurrence'**
  String get todoNextOccurrence;

  /// No description provided for @intimacyActivePartners.
  ///
  /// In en, this message translates to:
  /// **'Active Partners'**
  String get intimacyActivePartners;

  /// No description provided for @intimacyPastPartners.
  ///
  /// In en, this message translates to:
  /// **'Past Partners'**
  String get intimacyPastPartners;

  /// No description provided for @intimacyActiveToys.
  ///
  /// In en, this message translates to:
  /// **'Active Toys'**
  String get intimacyActiveToys;

  /// No description provided for @intimacyRetiredToys.
  ///
  /// In en, this message translates to:
  /// **'Retired Toys'**
  String get intimacyRetiredToys;

  /// No description provided for @intimacySortByRelationshipDate.
  ///
  /// In en, this message translates to:
  /// **'By Relationship Date'**
  String get intimacySortByRelationshipDate;

  /// No description provided for @intimacySortByPurchaseDate.
  ///
  /// In en, this message translates to:
  /// **'By Purchase Date'**
  String get intimacySortByPurchaseDate;

  /// No description provided for @intimacySortByUseCount.
  ///
  /// In en, this message translates to:
  /// **'By Use Count'**
  String get intimacySortByUseCount;

  /// No description provided for @listColumns.
  ///
  /// In en, this message translates to:
  /// **'Columns'**
  String get listColumns;

  /// No description provided for @listColumnsAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get listColumnsAuto;

  /// No description provided for @listColumnsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} columns'**
  String listColumnsCount(int count);

  /// No description provided for @settingsSelectItem.
  ///
  /// In en, this message translates to:
  /// **'Select an item from the list'**
  String get settingsSelectItem;

  /// No description provided for @aiSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'On-device AI'**
  String get aiSectionTitle;

  /// No description provided for @aiUseOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Use on-device AI'**
  String get aiUseOnDevice;

  /// No description provided for @aiUseOnDeviceDesc.
  ///
  /// In en, this message translates to:
  /// **'Off by default. Writes short summaries and suggestions on the Todo, Finance, Weight and Intimacy pages with the model built into this device. Nothing leaves the device, and the results are kept only on this device.'**
  String get aiUseOnDeviceDesc;

  /// No description provided for @aiNotSupportedHere.
  ///
  /// In en, this message translates to:
  /// **'On-device AI is not available on this platform.'**
  String get aiNotSupportedHere;

  /// No description provided for @aiStatusAvailable.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get aiStatusAvailable;

  /// No description provided for @aiStatusUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Not available on this device'**
  String get aiStatusUnavailable;

  /// No description provided for @aiStatusUnreachable.
  ///
  /// In en, this message translates to:
  /// **'The on-device model could not be reached'**
  String get aiStatusUnreachable;

  /// No description provided for @aiStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'The device reported a status this version does not recognise'**
  String get aiStatusUnknown;

  /// No description provided for @aiStatusDownloadable.
  ///
  /// In en, this message translates to:
  /// **'Needs a one-time download'**
  String get aiStatusDownloadable;

  /// No description provided for @aiStatusDownloading.
  ///
  /// In en, this message translates to:
  /// **'Preparing the model…'**
  String get aiStatusDownloading;

  /// No description provided for @aiStatusNotEnabled.
  ///
  /// In en, this message translates to:
  /// **'Apple Intelligence is turned off'**
  String get aiStatusNotEnabled;

  /// No description provided for @aiStatusUnsupportedApple.
  ///
  /// In en, this message translates to:
  /// **'Needs iOS 26 or macOS 26 with Apple Intelligence'**
  String get aiStatusUnsupportedApple;

  /// No description provided for @aiTurnOnAppleIntelligence.
  ///
  /// In en, this message translates to:
  /// **'Turn on Apple Intelligence in the Settings app, then check again.'**
  String get aiTurnOnAppleIntelligence;

  /// No description provided for @aiCheckAgain.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get aiCheckAgain;

  /// No description provided for @aiDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get aiDownload;

  /// No description provided for @aiDownloadedBytes.
  ///
  /// In en, this message translates to:
  /// **'{megabytes} MB so far'**
  String aiDownloadedBytes(String megabytes);

  /// No description provided for @aiDownloadNote.
  ///
  /// In en, this message translates to:
  /// **'Android downloads the model, not this app, and only when you tap Download.'**
  String get aiDownloadNote;

  /// No description provided for @aiPreferFast.
  ///
  /// In en, this message translates to:
  /// **'Use the faster model'**
  String get aiPreferFast;

  /// No description provided for @aiPreferFastBody.
  ///
  /// In en, this message translates to:
  /// **'Answers come sooner, and are usually shorter.'**
  String get aiPreferFastBody;

  /// No description provided for @aiModelStorageNote.
  ///
  /// In en, this message translates to:
  /// **'The model belongs to Android and is shared with other apps that use it, so it cannot be removed from here.'**
  String get aiModelStorageNote;

  /// No description provided for @aiModelAppleNote.
  ///
  /// In en, this message translates to:
  /// **'The model is part of Apple Intelligence and is managed by the system.'**
  String get aiModelAppleNote;

  /// No description provided for @aiTechnicalDetails.
  ///
  /// In en, this message translates to:
  /// **'Technical details'**
  String get aiTechnicalDetails;

  /// No description provided for @aiCoreVersion.
  ///
  /// In en, this message translates to:
  /// **'AICore {version}'**
  String aiCoreVersion(String version);

  /// No description provided for @aiCoreMissing.
  ///
  /// In en, this message translates to:
  /// **'AICore is not installed on this device.'**
  String get aiCoreMissing;

  /// No description provided for @aiGeneratedLabel.
  ///
  /// In en, this message translates to:
  /// **'Generated on this device — may be wrong'**
  String get aiGeneratedLabel;

  /// No description provided for @aiClearInsights.
  ///
  /// In en, this message translates to:
  /// **'Clear generated insights'**
  String get aiClearInsights;

  /// No description provided for @aiClearInsightsBody.
  ///
  /// In en, this message translates to:
  /// **'They are kept only on this device and are written again the next time a page opens.'**
  String get aiClearInsightsBody;

  /// No description provided for @aiClearInsightsDone.
  ///
  /// In en, this message translates to:
  /// **'Generated insights cleared'**
  String get aiClearInsightsDone;

  /// No description provided for @aiInsightTitle.
  ///
  /// In en, this message translates to:
  /// **'AI insight'**
  String get aiInsightTitle;

  /// No description provided for @aiRegenerate.
  ///
  /// In en, this message translates to:
  /// **'Regenerate'**
  String get aiRegenerate;

  /// No description provided for @aiGenerating.
  ///
  /// In en, this message translates to:
  /// **'Thinking…'**
  String get aiGenerating;

  /// No description provided for @aiGeneratedAt.
  ///
  /// In en, this message translates to:
  /// **'Generated at {time}'**
  String aiGeneratedAt(String time);

  /// No description provided for @aiInsightFailed.
  ///
  /// In en, this message translates to:
  /// **'The model could not answer this time.'**
  String get aiInsightFailed;

  /// No description provided for @aiInsightSkipped.
  ///
  /// In en, this message translates to:
  /// **'The model declined to comment on this data.'**
  String get aiInsightSkipped;

  /// No description provided for @aiQuotaHint.
  ///
  /// In en, this message translates to:
  /// **'This device\'s daily limit for the model has been reached. Try again tomorrow.'**
  String get aiQuotaHint;

  /// No description provided for @aiForegroundHint.
  ///
  /// In en, this message translates to:
  /// **'Keep the app open while the model is working.'**
  String get aiForegroundHint;

  /// No description provided for @aiLanguageUnsupported.
  ///
  /// In en, this message translates to:
  /// **'The on-device model cannot write in this language.'**
  String get aiLanguageUnsupported;

  /// No description provided for @aiOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get aiOpenSettings;

  /// No description provided for @aiFinanceFlow.
  ///
  /// In en, this message translates to:
  /// **'Income & spending'**
  String get aiFinanceFlow;

  /// No description provided for @aiFinanceSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get aiFinanceSubscriptions;

  /// No description provided for @aiTodoMorning.
  ///
  /// In en, this message translates to:
  /// **'Today\'s plan'**
  String get aiTodoMorning;

  /// No description provided for @aiTodoAfternoon.
  ///
  /// In en, this message translates to:
  /// **'How today is going'**
  String get aiTodoAfternoon;

  /// No description provided for @aiTodoEvening.
  ///
  /// In en, this message translates to:
  /// **'Today in review & tomorrow'**
  String get aiTodoEvening;

  /// No description provided for @aiIntimacyTrend.
  ///
  /// In en, this message translates to:
  /// **'Trend'**
  String get aiIntimacyTrend;

  /// No description provided for @aiIntimacyBody.
  ///
  /// In en, this message translates to:
  /// **'Body condition'**
  String get aiIntimacyBody;

  /// No description provided for @aiIntimacyPartners.
  ///
  /// In en, this message translates to:
  /// **'Partners & toys'**
  String get aiIntimacyPartners;

  /// No description provided for @aiWeightTrend.
  ///
  /// In en, this message translates to:
  /// **'Trend'**
  String get aiWeightTrend;

  /// No description provided for @aiWeightBody.
  ///
  /// In en, this message translates to:
  /// **'Body condition'**
  String get aiWeightBody;

  /// No description provided for @aiEstimateDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Cycle information is a statistical estimate, not medical advice.'**
  String get aiEstimateDisclaimer;

  /// No description provided for @settingsUiStyle.
  ///
  /// In en, this message translates to:
  /// **'Interface style'**
  String get settingsUiStyle;

  /// No description provided for @settingsUiStyleDesc.
  ///
  /// In en, this message translates to:
  /// **'Expressive uses rounder shapes, bolder titles and a floating navigation bar. Material 3 is the standard look with a full-width bar.'**
  String get settingsUiStyleDesc;

  /// No description provided for @settingsUiStyleMaterial3.
  ///
  /// In en, this message translates to:
  /// **'Material 3'**
  String get settingsUiStyleMaterial3;

  /// No description provided for @settingsUiStyleExpressive.
  ///
  /// In en, this message translates to:
  /// **'Expressive'**
  String get settingsUiStyleExpressive;

  /// No description provided for @settingsNavPlacement.
  ///
  /// In en, this message translates to:
  /// **'Navigation position'**
  String get settingsNavPlacement;

  /// No description provided for @settingsNavPlacementDesc.
  ///
  /// In en, this message translates to:
  /// **'Bottom everywhere, at the side on wide screens such as unfolded foldables, tablets and desktop, or at the side everywhere (not recommended on phones).'**
  String get settingsNavPlacementDesc;

  /// No description provided for @settingsNavPlacementBottom.
  ///
  /// In en, this message translates to:
  /// **'Bottom'**
  String get settingsNavPlacementBottom;

  /// No description provided for @settingsNavPlacementSideOnWide.
  ///
  /// In en, this message translates to:
  /// **'Side on wide'**
  String get settingsNavPlacementSideOnWide;

  /// No description provided for @settingsNavPlacementSide.
  ///
  /// In en, this message translates to:
  /// **'Side'**
  String get settingsNavPlacementSide;

  /// No description provided for @settingsRailSide.
  ///
  /// In en, this message translates to:
  /// **'Side navigation position'**
  String get settingsRailSide;

  /// No description provided for @settingsRailSideDesc.
  ///
  /// In en, this message translates to:
  /// **'Which side of the window the navigation rail sits on.'**
  String get settingsRailSideDesc;

  /// No description provided for @settingsRailSideLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get settingsRailSideLeft;

  /// No description provided for @settingsRailSideRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get settingsRailSideRight;

  /// No description provided for @backupModuleProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get backupModuleProfile;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get profileName;

  /// No description provided for @profileNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Set your name'**
  String get profileNamePlaceholder;

  /// No description provided for @profileEditHint.
  ///
  /// In en, this message translates to:
  /// **'Name and avatar sync across your devices'**
  String get profileEditHint;

  /// No description provided for @profileChangeAvatar.
  ///
  /// In en, this message translates to:
  /// **'Choose avatar'**
  String get profileChangeAvatar;

  /// No description provided for @profileRemoveAvatar.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get profileRemoveAvatar;

  /// No description provided for @profileAvatarError.
  ///
  /// In en, this message translates to:
  /// **'This image could not be used'**
  String get profileAvatarError;

  /// No description provided for @profileOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Profile and settings'**
  String get profileOpenSettings;

  /// No description provided for @profileAdjustAvatar.
  ///
  /// In en, this message translates to:
  /// **'Adjust avatar'**
  String get profileAdjustAvatar;

  /// No description provided for @profileAvatarRotate.
  ///
  /// In en, this message translates to:
  /// **'Rotate'**
  String get profileAvatarRotate;

  /// No description provided for @profileAvatarReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get profileAvatarReset;

  /// No description provided for @profileAvatarEditorHint.
  ///
  /// In en, this message translates to:
  /// **'Drag to move. Pinch or scroll to zoom.'**
  String get profileAvatarEditorHint;

  /// No description provided for @aiGpuTitle.
  ///
  /// In en, this message translates to:
  /// **'Use the GPU for local models'**
  String get aiGpuTitle;

  /// No description provided for @aiGpuDescription.
  ///
  /// In en, this message translates to:
  /// **'Faster where supported. If the GPU fails to load or run a model, the CPU takes over and the app remembers it.'**
  String get aiGpuDescription;

  /// No description provided for @aiGpuUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No verified GPU support on this device. Local models run on the CPU.'**
  String get aiGpuUnavailable;

  /// No description provided for @aiDiagnosticsCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get aiDiagnosticsCopy;

  /// No description provided for @aiDiagnosticsCopied.
  ///
  /// In en, this message translates to:
  /// **'Technical details copied'**
  String get aiDiagnosticsCopied;

  /// No description provided for @aiDiagnosticsNotIncluded.
  ///
  /// In en, this message translates to:
  /// **'Not included in this version'**
  String get aiDiagnosticsNotIncluded;

  /// No description provided for @aiCustomModelAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a custom model'**
  String get aiCustomModelAdd;

  /// No description provided for @aiCustomModelRepository.
  ///
  /// In en, this message translates to:
  /// **'Hugging Face repository'**
  String get aiCustomModelRepository;

  /// No description provided for @aiCustomModelRepositoryHint.
  ///
  /// In en, this message translates to:
  /// **'owner/name or a huggingface.co link'**
  String get aiCustomModelRepositoryHint;

  /// No description provided for @aiCustomModelList.
  ///
  /// In en, this message translates to:
  /// **'List files'**
  String get aiCustomModelList;

  /// No description provided for @aiCustomModelNoFiles.
  ///
  /// In en, this message translates to:
  /// **'This repository has no GGUF files.'**
  String get aiCustomModelNoFiles;

  /// No description provided for @aiCustomModelSplit.
  ///
  /// In en, this message translates to:
  /// **'Split into several files — not supported'**
  String get aiCustomModelSplit;

  /// No description provided for @aiCustomModelListFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not list the repository ({reason})'**
  String aiCustomModelListFailed(String reason);

  /// No description provided for @aiCustomModelWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Unverified model'**
  String get aiCustomModelWarningTitle;

  /// No description provided for @aiCustomModelWarningBody.
  ///
  /// In en, this message translates to:
  /// **'This model has not been tested with this app. It may not load, may be slow or run out of memory, and may give poor or wrong answers.'**
  String get aiCustomModelWarningBody;

  /// No description provided for @aiCustomModelArchSupported.
  ///
  /// In en, this message translates to:
  /// **'Architecture: {architecture} — supported by the built-in llama.cpp'**
  String aiCustomModelArchSupported(String architecture);

  /// No description provided for @aiCustomModelArchUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Architecture: {architecture} — not supported by the built-in llama.cpp; it will probably not load'**
  String aiCustomModelArchUnsupported(String architecture);

  /// No description provided for @aiCustomModelArchUnknown.
  ///
  /// In en, this message translates to:
  /// **'Architecture: unknown — the file header could not be read'**
  String get aiCustomModelArchUnknown;

  /// No description provided for @aiCustomModelStorage.
  ///
  /// In en, this message translates to:
  /// **'Needs about {size} of storage, and about as much free memory to run'**
  String aiCustomModelStorage(String size);

  /// No description provided for @aiCustomModelLicense.
  ///
  /// In en, this message translates to:
  /// **'License: {license}. Following it is your responsibility.'**
  String aiCustomModelLicense(String license);

  /// No description provided for @aiCustomModelLicenseUnknown.
  ///
  /// In en, this message translates to:
  /// **'License: not stated. Checking it is your responsibility.'**
  String get aiCustomModelLicenseUnknown;

  /// No description provided for @aiCustomModelAccept.
  ///
  /// In en, this message translates to:
  /// **'I understand this model is not supported'**
  String get aiCustomModelAccept;

  /// No description provided for @aiCustomModelBadge.
  ///
  /// In en, this message translates to:
  /// **'Unverified'**
  String get aiCustomModelBadge;

  /// No description provided for @aiCustomModelRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from list'**
  String get aiCustomModelRemove;

  /// No description provided for @aiModelRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get aiModelRename;

  /// No description provided for @aiModelAliasHint.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to use the generated name'**
  String get aiModelAliasHint;

  /// No description provided for @aiModelSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get aiModelSave;

  /// No description provided for @hwOpenToUpdate.
  ///
  /// In en, this message translates to:
  /// **'Open MyDay to update'**
  String get hwOpenToUpdate;

  /// No description provided for @hwNoRecords.
  ///
  /// In en, this message translates to:
  /// **'No records yet'**
  String get hwNoRecords;

  /// No description provided for @hwTodayAt.
  ///
  /// In en, this message translates to:
  /// **'Today {time}'**
  String hwTodayAt(String time);

  /// No description provided for @hwDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} days ago'**
  String hwDaysAgo(String count);

  /// No description provided for @hwTodoNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get hwTodoNew;

  /// No description provided for @hwTodoLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String hwTodoLeft(String count);

  /// No description provided for @hwTodoProgress.
  ///
  /// In en, this message translates to:
  /// **'{done}/{total} done'**
  String hwTodoProgress(String done, String total);

  /// No description provided for @hwTodoTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get hwTodoTomorrow;

  /// No description provided for @hwTodoOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get hwTodoOverdue;

  /// No description provided for @hwTodoAllDone.
  ///
  /// In en, this message translates to:
  /// **'All done'**
  String get hwTodoAllDone;

  /// No description provided for @hwTodoNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned'**
  String get hwTodoNothing;

  /// No description provided for @hwTodoScore.
  ///
  /// In en, this message translates to:
  /// **'Day score'**
  String get hwTodoScore;

  /// No description provided for @hwWeightTitle.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get hwWeightTitle;

  /// No description provided for @hwWeightLog.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get hwWeightLog;

  /// No description provided for @hwWeight30Days.
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get hwWeight30Days;

  /// No description provided for @hwWeightNotLogged.
  ///
  /// In en, this message translates to:
  /// **'Not logged today'**
  String get hwWeightNotLogged;

  /// No description provided for @hwFinanceAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get hwFinanceAdd;

  /// No description provided for @hwFinanceExpense.
  ///
  /// In en, this message translates to:
  /// **'Spent this month'**
  String get hwFinanceExpense;

  /// No description provided for @hwFinanceIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get hwFinanceIncome;

  /// No description provided for @hwFinanceNet.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get hwFinanceNet;

  /// No description provided for @hwFinanceTop.
  ///
  /// In en, this message translates to:
  /// **'Top spending'**
  String get hwFinanceTop;

  /// No description provided for @hwFinanceBillsSoon.
  ///
  /// In en, this message translates to:
  /// **'{count} billing soon'**
  String hwFinanceBillsSoon(String count);

  /// No description provided for @hwFinanceNoBills.
  ///
  /// In en, this message translates to:
  /// **'No bills this week'**
  String get hwFinanceNoBills;

  /// No description provided for @hwFinanceUncategorized.
  ///
  /// In en, this message translates to:
  /// **'Uncategorized'**
  String get hwFinanceUncategorized;

  /// No description provided for @hwPrivateTitle.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get hwPrivateTitle;

  /// No description provided for @hwPrivateAdd.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get hwPrivateAdd;

  /// No description provided for @hwPrivateDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'days ago'**
  String get hwPrivateDaysAgo;

  /// No description provided for @hwPrivateToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get hwPrivateToday;

  /// No description provided for @hwPrivateMonth.
  ///
  /// In en, this message translates to:
  /// **'{count} this month'**
  String hwPrivateMonth(String count);

  /// No description provided for @hwPrivateAvg.
  ///
  /// In en, this message translates to:
  /// **'avg {minutes} min'**
  String hwPrivateAvg(String minutes);

  /// No description provided for @hwPrivateCycleIn.
  ///
  /// In en, this message translates to:
  /// **'Period in {count} days'**
  String hwPrivateCycleIn(String count);

  /// No description provided for @hwPrivateCycleToday.
  ///
  /// In en, this message translates to:
  /// **'Period expected today'**
  String get hwPrivateCycleToday;

  /// No description provided for @hwTimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get hwTimerTitle;

  /// No description provided for @hwTimerRunning.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get hwTimerRunning;

  /// No description provided for @hwTimerPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get hwTimerPaused;

  /// No description provided for @hwTimerCount.
  ///
  /// In en, this message translates to:
  /// **'Count {count}'**
  String hwTimerCount(String count);

  /// No description provided for @hwTimerStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get hwTimerStart;

  /// No description provided for @hwTimerResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get hwTimerResume;

  /// No description provided for @hwTimerPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get hwTimerPause;

  /// No description provided for @hwTimerFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get hwTimerFinish;

  /// No description provided for @hwTimerLast.
  ///
  /// In en, this message translates to:
  /// **'Last {ago} · {minutes} min'**
  String hwTimerLast(String ago, String minutes);

  /// No description provided for @hwTimerLastToday.
  ///
  /// In en, this message translates to:
  /// **'Last today · {minutes} min'**
  String hwTimerLastToday(String minutes);

  /// No description provided for @hwTimerIdle.
  ///
  /// In en, this message translates to:
  /// **'Not running'**
  String get hwTimerIdle;

  /// No description provided for @homeWidgetsTitle.
  ///
  /// In en, this message translates to:
  /// **'Home-screen widgets'**
  String get homeWidgetsTitle;

  /// No description provided for @homeWidgetsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Text size and privacy of each widget'**
  String get homeWidgetsSubtitle;

  /// No description provided for @homeWidgetsHint.
  ///
  /// In en, this message translates to:
  /// **'Add widgets from your home screen\'s widget picker. Checkboxes and timer buttons work on Android and on iOS 17 or later; a tap is saved the next time MyDay runs.'**
  String get homeWidgetsHint;

  /// No description provided for @homeWidgetKindTodo.
  ///
  /// In en, this message translates to:
  /// **'Todo'**
  String get homeWidgetKindTodo;

  /// No description provided for @homeWidgetKindWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get homeWidgetKindWeight;

  /// No description provided for @homeWidgetKindFinance.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get homeWidgetKindFinance;

  /// No description provided for @homeWidgetKindPrivate.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get homeWidgetKindPrivate;

  /// No description provided for @homeWidgetKindTimer.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get homeWidgetKindTimer;

  /// No description provided for @homeWidgetTextSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get homeWidgetTextSize;

  /// No description provided for @homeWidgetPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get homeWidgetPrivacy;

  /// No description provided for @homeWidgetPrivacyShow.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get homeWidgetPrivacyShow;

  /// No description provided for @homeWidgetPrivacyMask.
  ///
  /// In en, this message translates to:
  /// **'Hide values'**
  String get homeWidgetPrivacyMask;

  /// No description provided for @homeWidgetPrivacyIcon.
  ///
  /// In en, this message translates to:
  /// **'Icon only'**
  String get homeWidgetPrivacyIcon;

  /// No description provided for @homeWidgetPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'On iOS, values are also hidden while the device is locked.'**
  String get homeWidgetPrivacyNote;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ja', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
