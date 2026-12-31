import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_no.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_vi.dart';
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
/// import 'generated/app_localizations.dart';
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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bg'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('fi'),
    Locale('fr'),
    Locale('hi'),
    Locale('hr'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nl'),
    Locale('no'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sk'),
    Locale('sv'),
    Locale('tr'),
    Locale('uk'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// The product name, never translated
  ///
  /// In en, this message translates to:
  /// **'Vaelo'**
  String get appName;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get commonClear;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get commonUndo;

  /// Button that brings back what was undone
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get commonRedo;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonAdd;

  /// Opens the editor with a new task that is a copy of this one
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get tasksDuplicate;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get commonNone;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get commonAll;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get commonMore;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get commonSearch;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get commonFilter;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get commonLoading;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get commonSeeAll;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get commonOff;

  /// Value of a setting that is switched on
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get commonOn;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Decrease'**
  String get commonDecrease;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Increase'**
  String get commonIncrease;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get commonRequired;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get commonDiscardTitle;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'What you changed here will not be saved.'**
  String get commonDiscardMessage;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get commonDiscard;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Nothing found'**
  String get commonNoResults;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Try a different word or fewer filters.'**
  String get commonNoResultsMessage;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'That did not work'**
  String get errorTitle;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Your data is safe on this device. Please try again.'**
  String get errorMessage;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get errorRetry;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Vaelo cannot open your data'**
  String get vaultTitle;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'The key that protects your data could not be read. Nothing has been deleted. Restarting your phone often helps.'**
  String get vaultMessage;

  /// Shown when the encrypted data cannot be opened because its key no longer exists
  ///
  /// In en, this message translates to:
  /// **'The key that protects your data is gone, so nobody can open this data any more. Only a backup can bring it back.'**
  String get vaultMessageKeyGone;

  /// Shown when there is no space left to open the database
  ///
  /// In en, this message translates to:
  /// **'There is no space left on this phone. Nothing has been deleted. Free some space, then try again.'**
  String get vaultMessageFull;

  /// Shown when the database of an older version could not be converted
  ///
  /// In en, this message translates to:
  /// **'Your data could not be prepared for this version of Vaelo. It is still there, just as it was. Restart your phone, then try again.'**
  String get vaultMessageUpgrade;

  /// Shown when the database does not open for an unknown reason
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while opening your data. Nothing has been deleted. Restarting your phone often helps.'**
  String get vaultMessageOther;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get vaultRetry;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'That could not be saved. Please try again.'**
  String get saveFailed;

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'Not saved yet. Vaelo keeps trying.'**
  String get saveRetrying;

  /// Message after texts that could not be saved before the app ended were kept as notes
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{A text that was not saved is now a note.} other{{count} texts that were not saved are now notes.}}'**
  String saveRecovered(int count);

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'The data that cannot be opened is deleted and replaced by the backup from {date} with {rows}.'**
  String vaultRestoreMessage(String date, String rows);

  /// Confirmation when the database could not be opened; rows comes from dataRows
  ///
  /// In en, this message translates to:
  /// **'The data that cannot be opened is put aside for {days} days and replaced by the backup from {date} with {rows}.'**
  String vaultRestoreAside(int days, String date, String rows);

  /// Shared words and actions
  ///
  /// In en, this message translates to:
  /// **'The data that cannot be opened is deleted for good, and Vaelo starts empty.'**
  String get vaultResetMessage;

  /// Confirmation when the database could not be opened; “Settings” and “Data” are names in the app
  ///
  /// In en, this message translates to:
  /// **'The data that cannot be opened is put aside for {days} days, and Vaelo starts empty. Under Settings and Data you can try to open it again.'**
  String vaultResetAside(int days);

  /// Dates and times
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get dayToday;

  /// Dates and times
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get dayTomorrow;

  /// Dates and times
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get dayYesterday;

  /// Dates and times
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get dayNextWeek;

  /// Dates and times
  ///
  /// In en, this message translates to:
  /// **'All day'**
  String get timeAllDay;

  /// Dates and times
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, other{{minutes} min}}'**
  String durationMinutes(int minutes);

  /// Short duration
  ///
  /// In en, this message translates to:
  /// **'{seconds, plural, other{{seconds} s}}'**
  String durationSeconds(int seconds);

  /// Dates and times
  ///
  /// In en, this message translates to:
  /// **'{hours, plural, other{{hours} h}}'**
  String durationHours(int hours);

  /// Dates and times
  ///
  /// In en, this message translates to:
  /// **'{hours, plural, other{{hours} h}} {minutes, plural, other{{minutes} min}}'**
  String durationHoursMinutes(int hours, int minutes);

  /// Dates and times
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get pickerDate;

  /// Dates and times
  ///
  /// In en, this message translates to:
  /// **'Pick a time'**
  String get pickerTime;

  /// Dates and times
  ///
  /// In en, this message translates to:
  /// **'Hour'**
  String get pickerHour;

  /// Dates and times
  ///
  /// In en, this message translates to:
  /// **'Minute'**
  String get pickerMinute;

  /// Dates and times
  ///
  /// In en, this message translates to:
  /// **'Use {time}'**
  String pickerUseTime(String time);

  /// Dates and times
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get pickerPreviousMonth;

  /// Dates and times
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get pickerNextMonth;

  /// Dates and times
  ///
  /// In en, this message translates to:
  /// **'Icon {number, plural, other{{number}}}'**
  String pickerIconNumber(int number);

  /// Names of the item colors
  ///
  /// In en, this message translates to:
  /// **'Dawn orange'**
  String get hueDawn;

  /// Names of the item colors
  ///
  /// In en, this message translates to:
  /// **'Tide green'**
  String get hueTide;

  /// Names of the item colors
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get hueGold;

  /// Names of the item colors
  ///
  /// In en, this message translates to:
  /// **'Sky blue'**
  String get hueSky;

  /// Names of the item colors
  ///
  /// In en, this message translates to:
  /// **'Leaf green'**
  String get hueLeaf;

  /// Names of the item colors
  ///
  /// In en, this message translates to:
  /// **'Rose'**
  String get hueRose;

  /// Names of the item colors
  ///
  /// In en, this message translates to:
  /// **'Iris violet'**
  String get hueIris;

  /// Names of the item colors
  ///
  /// In en, this message translates to:
  /// **'Clay'**
  String get hueClay;

  /// Names of the app areas
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get navToday;

  /// Names of the app areas
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get navTasks;

  /// Names of the app areas
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get navHabits;

  /// Names of the app areas
  ///
  /// In en, this message translates to:
  /// **'Spaces'**
  String get navSpaces;

  /// Names of the app areas
  ///
  /// In en, this message translates to:
  /// **'Create something new'**
  String get navCreate;

  /// Names of the app areas
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get moduleCalendar;

  /// Names of the app areas
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get moduleGoals;

  /// Names of the app areas
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get moduleNotes;

  /// Names of the app areas
  ///
  /// In en, this message translates to:
  /// **'Money'**
  String get moduleFinance;

  /// Names of the app areas
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get moduleFocus;

  /// Names of the app areas
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get moduleJournal;

  /// Names of the app areas
  ///
  /// In en, this message translates to:
  /// **'Weekly review'**
  String get moduleReview;

  /// Names of the app areas
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get moduleAchievements;

  /// Names of the app areas
  ///
  /// In en, this message translates to:
  /// **'Life timeline'**
  String get moduleTimeline;

  /// Names of the app areas
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get moduleStatistics;

  /// Names of the app areas
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get moduleSettings;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get categoryPersonal;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get categoryWork;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get categoryHome;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Errands'**
  String get categoryErrands;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Study'**
  String get categoryStudy;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get categoryHealth;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Mind'**
  String get categoryMind;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Movement'**
  String get categoryMovement;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Growth'**
  String get categoryGrowth;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Career'**
  String get categoryCareer;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Wellbeing'**
  String get categoryWellbeing;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Learning'**
  String get categoryLearning;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Finances'**
  String get categoryFinances;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Relationships'**
  String get categoryRelationships;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Ideas'**
  String get categoryIdeas;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get categoryReference;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Groceries'**
  String get categoryGroceries;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Housing'**
  String get categoryHousing;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get categoryTransport;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Eating out'**
  String get categoryDining;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Leisure'**
  String get categoryLeisure;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get categoryShopping;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get categorySubscriptions;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Salary'**
  String get categorySalary;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Freelance'**
  String get categoryFreelance;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Gifts'**
  String get categoryGifts;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Other income'**
  String get categoryOtherIncome;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'No category'**
  String get categoryNone;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryField;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'New category'**
  String get categoryNew;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Edit category'**
  String get categoryEdit;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get categoryName;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'For example Garden'**
  String get categoryNameHint;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get categoryColor;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get categoryIcon;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Delete this category?'**
  String get categoryDeleteTitle;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Items in it stay and simply lose their category. A budget for it is removed.'**
  String get categoryDeleteMessage;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categoriesTitle;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get categoriesTasks;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get categoriesHabits;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get categoriesGoals;

  /// Built-in category names
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get categoriesNotes;

  /// Reminder choices
  ///
  /// In en, this message translates to:
  /// **'Reminder'**
  String get reminderField;

  /// Adds one more time of the day at which to be reminded of a habit
  ///
  /// In en, this message translates to:
  /// **'Add a time'**
  String get reminderAdd;

  /// Reminder choices
  ///
  /// In en, this message translates to:
  /// **'No reminder'**
  String get reminderNone;

  /// Reminder choices
  ///
  /// In en, this message translates to:
  /// **'At the time'**
  String get reminderAtTime;

  /// Reminder choices
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, other{{minutes} minutes before}}'**
  String reminderMinutesBefore(int minutes);

  /// Reminder choices
  ///
  /// In en, this message translates to:
  /// **'{hours, plural, =1{1 hour before} other{{hours} hours before}}'**
  String reminderHoursBefore(int hours);

  /// Reminder choices
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day before} other{{days} days before}}'**
  String reminderDaysBefore(int days);

  /// Reminder choices
  ///
  /// In en, this message translates to:
  /// **'Allow notifications?'**
  String get reminderPermissionTitle;

  /// Reminder choices
  ///
  /// In en, this message translates to:
  /// **'Vaelo needs your permission to remind you. Reminders are created on this device only.'**
  String get reminderPermissionMessage;

  /// Reminder choices
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get reminderPermissionAllow;

  /// Reminder choices
  ///
  /// In en, this message translates to:
  /// **'Notifications are blocked for Vaelo in the Android settings.'**
  String get reminderBlocked;

  /// Reminder choices
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get reminderOpenSettings;

  /// Reminder choices
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get tagsField;

  /// Reminder choices
  ///
  /// In en, this message translates to:
  /// **'Add a tag'**
  String get tagsHint;

  /// Reminder choices
  ///
  /// In en, this message translates to:
  /// **'Remove tag {name}'**
  String tagsRemove(String name);

  /// Title of the page with all tags when there are none
  ///
  /// In en, this message translates to:
  /// **'No tags yet'**
  String get tagsEmptyTitle;

  /// Message of the page with all tags when there are none
  ///
  /// In en, this message translates to:
  /// **'Tags you give to tasks and notes gather here.'**
  String get tagsEmptyMessage;

  /// Detail of the row that opens the page with all tags
  ///
  /// In en, this message translates to:
  /// **'Rename, merge or remove them'**
  String get tagsPageDetail;

  /// Title of the sheet that renames a tag
  ///
  /// In en, this message translates to:
  /// **'Edit tag'**
  String get tagsEdit;

  /// Button when a tag gets the name of another one, so that both become one
  ///
  /// In en, this message translates to:
  /// **'Merge with #{name}'**
  String tagsMerge(String name);

  /// Explains what merging two tags does
  ///
  /// In en, this message translates to:
  /// **'Everything with #{tag} gets #{name} instead.'**
  String tagsMergeDetail(String tag, String name);

  /// Asks before a tag is deleted
  ///
  /// In en, this message translates to:
  /// **'Remove #{name} everywhere?'**
  String tagsRemoveTitle(String name);

  /// Explains that deleting a tag keeps what it was on
  ///
  /// In en, this message translates to:
  /// **'The tasks and notes themselves stay.'**
  String get tagsRemoveMessage;

  /// How many tasks have a tag
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 task} other{{count} tasks}}'**
  String tagsTasks(int count);

  /// Detail page of a deleted item
  ///
  /// In en, this message translates to:
  /// **'This is no longer here'**
  String get commonMissingTitle;

  /// Reminder choices
  ///
  /// In en, this message translates to:
  /// **'It may have been deleted. Go back to see everything else.'**
  String get commonMissingMessage;

  /// For example: Today at 14:00
  ///
  /// In en, this message translates to:
  /// **'{day} at {time}'**
  String dayAtTime(String day, String time);

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Due {when}'**
  String notifyTaskBody(String when);

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'A small step counts. Ready when you are.'**
  String get notifyHabitBody;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'{days, plural, other{Your {days}-day streak is waiting for today.}}'**
  String notifyHabitStreak(int days);

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'{name} renews soon'**
  String notifySubscriptionTitle(String name);

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'{amount}, {day}'**
  String notifySubscriptionBody(String amount, String day);

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Budget reached'**
  String get notifyBudgetTitle;

  /// Notification title. A budget has passed 85 percent of its limit
  ///
  /// In en, this message translates to:
  /// **'Budget almost used up'**
  String get notifyBudgetCloseTitle;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'{name}: {spent} of {budget} spent this month.'**
  String notifyBudgetBody(String name, String spent, String budget);

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Focus session complete'**
  String get notifyFocusDoneTitle;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Well done. Time for a break.'**
  String get notifyFocusDoneBody;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Break is over'**
  String get notifyBreakDoneTitle;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Ready for the next round?'**
  String get notifyBreakDoneBody;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Focusing'**
  String get notifyFocusRunning;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'On a break'**
  String get notifyBreakRunning;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Tap to return to Vaelo.'**
  String get notifyFocusLiveBody;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Task reminders'**
  String get channelTasks;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Habit reminders'**
  String get channelHabits;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Event reminders'**
  String get channelEvents;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Subscription renewals'**
  String get channelSubscriptions;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Focus and breaks'**
  String get channelFocus;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Running timer'**
  String get channelFocusLive;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Budget alerts'**
  String get channelBudgets;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Journal reminder'**
  String get channelJournal;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Weekly review reminder'**
  String get channelReview;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Backup reminder'**
  String get channelBackup;

  /// Name of the notification channel in the Android settings
  ///
  /// In en, this message translates to:
  /// **'Goal reminders'**
  String get channelGoals;

  /// Name of the notification channel in the Android settings
  ///
  /// In en, this message translates to:
  /// **'Overview of the day'**
  String get channelSummary;

  /// Notification texts: button that ticks off a task or habit
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get notifyActionDone;

  /// Notification texts: button that shows the reminder again in one hour
  ///
  /// In en, this message translates to:
  /// **'In {time}'**
  String notifyActionSnooze(String time);

  /// Notification texts: regular income
  ///
  /// In en, this message translates to:
  /// **'{name} is due soon'**
  String notifyIncomeTitle(String name);

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'How was your day?'**
  String get notifyJournalTitle;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'A few words in your journal are enough.'**
  String get notifyJournalBody;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Time to look back'**
  String get notifyReviewTitle;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Your week is ready for its review.'**
  String get notifyReviewBody;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Time for a backup'**
  String get notifyBackupTitle;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'You do not have a backup yet.'**
  String get notifyBackupNever;

  /// Notification texts
  ///
  /// In en, this message translates to:
  /// **'Your last backup is from {date}.'**
  String notifyBackupLast(String date);

  /// Notification title. The text below lists what is planned today
  ///
  /// In en, this message translates to:
  /// **'Your day'**
  String get notifySummaryTitle;

  /// The text of a reminder whose title is hidden, because the user wants to keep it private
  ///
  /// In en, this message translates to:
  /// **'Open Vaelo to see it.'**
  String get notifyHidden;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get tasksTitle;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get tasksViewToday;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get tasksViewUpcoming;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get tasksViewOverdue;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get tasksViewAll;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get tasksViewDone;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Search tasks, tags and steps'**
  String get tasksSearchHint;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Add a task for today'**
  String get tasksQuickAdd;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Add a task'**
  String get tasksQuickAddAny;

  /// Help under the quick field for tasks. “tomorrow” and “every Monday” must be written the way tasksQuickDays and tasksQuickRepeats of this language understand them
  ///
  /// In en, this message translates to:
  /// **'Write a day like “tomorrow”, a rhythm like “every Monday”, a time like {time}, #word for a tag, or !, !! and !!! for the priority'**
  String tasksQuickHelp(String time);

  /// Not shown. The words for days that the quick add field understands, in groups split by |. First the words before which, then those after which a day is part of the title, such as every Monday. Then today, tomorrow, the day after tomorrow and Monday to Sunday. Commas split other ways to write the same, also with a word like on. Leave out what more often means something else
  ///
  /// In en, this message translates to:
  /// **'every, each, last, next, the, black, good, cyber, palm, easter | school | today | tomorrow | day after tomorrow, the day after tomorrow | monday, on monday, this monday | tuesday, on tuesday, this tuesday | wednesday, on wednesday, this wednesday | thursday, on thursday, this thursday | friday, on friday, this friday | saturday, on saturday, this saturday | sunday, on sunday, this sunday'**
  String get tasksQuickDays;

  /// Words that make a task repeat when they are written in the quick field, never shown. Exactly 15 groups divided by |, with one or more spellings divided by commas: every day, week, month, year, working day, Monday to Sunday, every # days, every # weeks, every # months. # stands for the number
  ///
  /// In en, this message translates to:
  /// **'every day, daily | every week, weekly | every month, monthly | every year, yearly | every weekday, every workday | every monday, mondays | every tuesday, tuesdays | every wednesday, wednesdays | every thursday, thursdays | every friday, fridays | every saturday, saturdays | every sunday, sundays | every # days | every # weeks | every # months'**
  String get tasksQuickRepeats;

  /// Shown after a task was added for a day that is not in view
  ///
  /// In en, this message translates to:
  /// **'Task added: {day}'**
  String tasksQuickAdded(String day);

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'New task'**
  String get tasksNew;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Edit task'**
  String get tasksEdit;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get tasksFieldTitle;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'What needs to be done?'**
  String get tasksFieldTitleHint;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get tasksFieldDescription;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Details, links, context'**
  String get tasksFieldDescriptionHint;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get tasksFieldPriority;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Due date'**
  String get tasksFieldDue;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get tasksFieldTime;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get tasksFieldRepeat;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get tasksFieldGoal;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get tasksFieldSteps;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Not linked to a goal'**
  String get tasksNoGoal;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'No date'**
  String get tasksNoDate;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Any time'**
  String get tasksNoTime;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Add a step'**
  String get tasksStepHint;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Remove step'**
  String get tasksStepRemove;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get tasksPriorityNone;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get tasksPriorityLow;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get tasksPriorityMedium;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get tasksPriorityHigh;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'{level} priority'**
  String tasksPriorityLabel(String level);

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Does not repeat'**
  String get tasksRepeatNever;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get tasksRepeatDaily;

  /// Tasks: count is always 2 or more
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{Every {count} days}}'**
  String tasksRepeatDays(int count);

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Every week'**
  String get tasksRepeatWeekly;

  /// Tasks: count is always 2 or more
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{Every {count} weeks}}'**
  String tasksRepeatWeeks(int count);

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Every month'**
  String get tasksRepeatMonthly;

  /// Tasks: count is always 2 or more
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{Every {count} months}}'**
  String tasksRepeatMonths(int count);

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Every year'**
  String get tasksRepeatYearly;

  /// Tasks: count is always 2 or more
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{Every {count} years}}'**
  String tasksRepeatYears(int count);

  /// For example: Every week on Mon, Thu
  ///
  /// In en, this message translates to:
  /// **'{rule} on {days}'**
  String tasksRepeatOnDays(String rule, String days);

  /// A day of the month, for example: second Tuesday. Stands inside a sentence. nth is first, second, third, fourth or last; day is mon, tue, wed, thu, fri, sat or sun, for languages that bend the number; name is the name of the weekday
  ///
  /// In en, this message translates to:
  /// **'{nth, select, first{first {name}} second{second {name}} third{third {name}} fourth{fourth {name}} other{last {name}}}'**
  String tasksRepeatNth(String nth, String day, String name);

  /// The same day of every month, for example: Day 15
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String tasksRepeatMonthDay(String day);

  /// Behind a rule and a comma, for example: Every 3 days, after completion
  ///
  /// In en, this message translates to:
  /// **'after completion'**
  String get tasksRepeatFromDone;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get tasksRepeatUnitDay;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get tasksRepeatUnitWeek;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get tasksRepeatUnitMonth;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get tasksRepeatUnitYear;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Every'**
  String get tasksRepeatEvery;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'On these days'**
  String get tasksRepeatWeekdays;

  /// Tasks: repeating
  ///
  /// In en, this message translates to:
  /// **'Which day'**
  String get tasksRepeatWhichDay;

  /// Tasks: repeating
  ///
  /// In en, this message translates to:
  /// **'Count from completion'**
  String get tasksRepeatAfterDone;

  /// Tasks: repeating
  ///
  /// In en, this message translates to:
  /// **'The next date follows the day you finish it, not the planned one.'**
  String get tasksRepeatAfterDoneDetail;

  /// Tasks: repeating, a way to end it
  ///
  /// In en, this message translates to:
  /// **'Until a date'**
  String get tasksRepeatEndDate;

  /// Tasks: repeating, a way to end it
  ///
  /// In en, this message translates to:
  /// **'A number of times'**
  String get tasksRepeatEndTimes;

  /// Tasks: repeating, how often it is still due
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Once} other{{count} times}}'**
  String tasksRepeatTimes(int count);

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Do not repeat'**
  String get tasksRepeatStop;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Mark as done'**
  String get tasksComplete;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Mark as open'**
  String get tasksReopen;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Done. Nice work.'**
  String get tasksCompletedToast;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Done. Next one: {day}'**
  String tasksCompletedNext(String day);

  /// Shown after a task was swiped to the next day
  ///
  /// In en, this message translates to:
  /// **'Moved to tomorrow'**
  String get tasksPostponedToast;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Delete this task?'**
  String get tasksDeleteTitle;

  /// Tasks. Deleting one date of a repeating task moves it on to its next date
  ///
  /// In en, this message translates to:
  /// **'Skipped. Next one: {day}'**
  String tasksSkippedToast(String day);

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Nothing left for today'**
  String get tasksEmptyTodayTitle;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Enjoy the space, or plan something small.'**
  String get tasksEmptyTodayMessage;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'The road ahead is clear'**
  String get tasksEmptyUpcomingTitle;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Tasks with a later date will wait here.'**
  String get tasksEmptyUpcomingMessage;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'All caught up'**
  String get tasksEmptyOverdueTitle;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'No task is past its date.'**
  String get tasksEmptyOverdueMessage;

  /// Title of the empty list of tasks without a date
  ///
  /// In en, this message translates to:
  /// **'Every task has a date'**
  String get tasksEmptyUndatedTitle;

  /// Message of the empty list of tasks without a date
  ///
  /// In en, this message translates to:
  /// **'Ideas and someday tasks without a date will wait here.'**
  String get tasksEmptyUndatedMessage;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Start with one task'**
  String get tasksEmptyAllTitle;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Write down what is on your mind. You can add details later.'**
  String get tasksEmptyAllMessage;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Nothing finished yet'**
  String get tasksEmptyDoneTitle;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Completed tasks collect here.'**
  String get tasksEmptyDoneMessage;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} steps'**
  String tasksStepsProgress(String done, String total);

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Task'**
  String get tasksDetail;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Completed {day}'**
  String tasksCompletedOn(String day);

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Created {day}'**
  String tasksCreatedOn(String day);

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Focus on this'**
  String get tasksStartFocus;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Sort and filter'**
  String get tasksFilterTitle;

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Reset filters'**
  String get tasksFilterReset;

  /// Read out for the button that takes one filter away
  ///
  /// In en, this message translates to:
  /// **'Remove filter: {name}'**
  String filterRemove(String name);

  /// Label above the filters the user has saved under a name
  ///
  /// In en, this message translates to:
  /// **'Saved filters'**
  String get tasksSavedFilters;

  /// Hint of the field that gives the current filter a name
  ///
  /// In en, this message translates to:
  /// **'Save this filter as…'**
  String get tasksFilterName;

  /// Button that gives all picked tasks a priority, category or tag
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get tasksChange;

  /// Shown after several tasks got a priority, category or tag
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 task changed} other{{count} tasks changed}}'**
  String tasksChangedMany(int count);

  /// Label of how long a task will probably take
  ///
  /// In en, this message translates to:
  /// **'Estimated time'**
  String get tasksFieldPlanned;

  /// Value when a task has no estimated time
  ///
  /// In en, this message translates to:
  /// **'No estimate'**
  String get tasksNoPlanned;

  /// A swipe over a task: moves it to the next good day
  ///
  /// In en, this message translates to:
  /// **'Postpone'**
  String get tasksSwipePostpone;

  /// A swipe over a task: asks for the new day
  ///
  /// In en, this message translates to:
  /// **'Pick another day'**
  String get tasksSwipeMove;

  /// Tasks. Ways to sort the list
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get tasksSort;

  /// Tasks. Ways to sort the list
  ///
  /// In en, this message translates to:
  /// **'My own order'**
  String get tasksSortOwn;

  /// Tasks. Ways to sort the list
  ///
  /// In en, this message translates to:
  /// **'Due date'**
  String get tasksSortDue;

  /// Tasks. Ways to sort the list
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get tasksSortPriority;

  /// Tasks. Ways to sort the list
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get tasksSortTitle;

  /// Tasks. Ways to sort the list
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get tasksSortNewest;

  /// Tasks. Ways to sort the list
  ///
  /// In en, this message translates to:
  /// **'Select tasks'**
  String get tasksSelect;

  /// Tasks. Ways to sort the list
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count} selected}}'**
  String tasksSelected(int count);

  /// Tasks. Ways to sort the list
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get tasksSelectAll;

  /// Tasks. Ways to sort the list
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get tasksMove;

  /// Tasks. Ways to sort the list
  ///
  /// In en, this message translates to:
  /// **'Moved to {day}'**
  String tasksMovedTo(String day);

  /// Tasks. Ways to sort the list
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 task done} other{{count} tasks done}}'**
  String tasksDoneMany(int count);

  /// Tasks. Ways to sort the list
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Delete 1 task?} other{Delete {count} tasks?}}'**
  String tasksDeleteMany(int count);

  /// Tasks
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get tasksOverdue;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get habitsTitle;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'New habit'**
  String get habitsNew;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Edit habit'**
  String get habitsEdit;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Habit'**
  String get habitsDetail;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done'**
  String habitsProgressToday(String done, String total);

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Every habit done. Beautiful.'**
  String get habitsAllDone;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'One small step at a time.'**
  String get habitsKeepGoing;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Nothing scheduled for this day.'**
  String get habitsNoneDue;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Grow your first habit'**
  String get habitsEmptyTitle;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Pick something small enough to do on your worst day.'**
  String get habitsEmptyMessage;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get habitsFieldName;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'For example Read 10 pages'**
  String get habitsFieldNameHint;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Why it matters'**
  String get habitsFieldDescription;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'A reason to come back to'**
  String get habitsFieldDescriptionHint;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'How often'**
  String get habitsFieldSchedule;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Times per day'**
  String get habitsFieldTarget;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get habitsFieldUnit;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'glasses, minutes, pages…'**
  String get habitsFieldUnitHint;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Fill up to the target'**
  String get habitsReachTarget;

  /// Setting of a habit: focused time is added in minutes
  ///
  /// In en, this message translates to:
  /// **'Focus counts in minutes'**
  String get habitsFocusMinutes;

  /// Explains how focus sessions count for a habit
  ///
  /// In en, this message translates to:
  /// **'A focus session adds its minutes. Otherwise it counts once.'**
  String get habitsFocusMinutesDetail;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get habitsFieldStart;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Daily reminder'**
  String get habitsFieldReminder;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get habitsFieldColor;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get habitsFieldIcon;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get habitsScheduleDaily;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get habitsScheduleWeekdays;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get habitsSchedulePerWeek;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get habitsScheduleInterval;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Times per week'**
  String get habitsScheduleTimesPerWeek;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Days between'**
  String get habitsScheduleEveryDays;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get habitsLabelDaily;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Once a week} other{{count} times a week}}'**
  String habitsLabelPerWeek(int count);

  /// Habits: count is always 2 or more
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{Every {count} days}}'**
  String habitsLabelInterval(int count);

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Weekends'**
  String get habitsLabelWeekend;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Weekdays'**
  String get habitsLabelWorkdays;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No streak yet} =1{1 day} other{{count} days}}'**
  String habitsStreakDays(int count);

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No streak yet} =1{1 week} other{{count} weeks}}'**
  String habitsStreakWeeks(int count);

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Current streak'**
  String get habitsStatCurrent;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Best streak'**
  String get habitsStatBest;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get habitsStatMonth;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get habitsStatWeek;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Check-ins'**
  String get habitsStatTotal;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Tap a past day to change it.'**
  String get habitsHistoryHint;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Success by week'**
  String get habitsWeeklyChart;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Success rate for each of the last weeks'**
  String get habitsWeeklyChartLabel;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Mark {name} as done'**
  String habitsMark(String name);

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'{name}: {done} of {total} today. Add one'**
  String habitsMarkCount(String name, String done, String total);

  /// Habits. Read out loud for a habit that opens a sheet to set the number, for example: Drink water: 3 of 8 today. Change the count
  ///
  /// In en, this message translates to:
  /// **'{name}: {done} of {total} today. Change the count'**
  String habitsOpenCount(String name, String done, String total);

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Clear {name} for this day'**
  String habitsUnmark(String name);

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get habitsArchive;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get habitsRestore;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Archived habits'**
  String get habitsArchived;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Habit archived'**
  String get habitsArchivedToast;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Habit restored'**
  String get habitsRestoredToast;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'No archived habits'**
  String get habitsArchivedEmpty;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Habits you archive rest here with their history.'**
  String get habitsArchivedEmptyMessage;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Delete this habit?'**
  String get habitsDeleteTitle;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Its whole history is deleted too. Archive it instead to keep the record.'**
  String get habitsDeleteMessage;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get habitsDone;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Not done'**
  String get habitsNotDone;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Week of {day}'**
  String habitsWeekOf(String day);

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Change order'**
  String get habitsReorder;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Paused until {day}'**
  String habitsPausedUntil(String day);

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'How long do you want to pause?'**
  String get habitsPauseTitle;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Until I resume it'**
  String get habitsPauseOpen;

  /// Habits
  ///
  /// In en, this message translates to:
  /// **'Your streak stays as it is'**
  String get habitsPauseDetail;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get goalsTitle;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'New goal'**
  String get goalsNew;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Edit goal'**
  String get goalsEdit;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get goalsDetail;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get goalsActive;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get goalsCompleted;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Short term'**
  String get goalsShortTerm;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Long term'**
  String get goalsLongTerm;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Name your next summit'**
  String get goalsEmptyTitle;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Set a goal, split it into milestones and watch it move.'**
  String get goalsEmptyMessage;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Your archive is waiting'**
  String get goalsEmptyCompletedTitle;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Goals you complete are kept here.'**
  String get goalsEmptyCompletedMessage;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get goalsFieldTitle;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'For example Run a half marathon'**
  String get goalsFieldTitleHint;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get goalsFieldDescription;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'What will be different when you get there?'**
  String get goalsFieldDescriptionHint;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Horizon'**
  String get goalsFieldHorizon;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get goalsFieldStart;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Target date'**
  String get goalsFieldEnd;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Open end'**
  String get goalsFieldNoEnd;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Track progress by'**
  String get goalsFieldTracking;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Target value'**
  String get goalsFieldTarget;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get goalsFieldUnit;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'km, pages, …'**
  String get goalsFieldUnitHint;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get goalsFieldMilestones;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get goalsTrackMilestones;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get goalsTrackTasks;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'A number'**
  String get goalsTrackValue;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Add a milestone'**
  String get goalsMilestoneHint;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Remove milestone'**
  String get goalsMilestoneRemove;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} milestones'**
  String goalsMilestonesProgress(String done, String total);

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} tasks'**
  String goalsTasksProgress(String done, String total);

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'{value} of {target}'**
  String goalsValueProgress(String value, String target);

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Enter a number above zero'**
  String get goalsTargetInvalid;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'The target date is before the start'**
  String get goalsEndBeforeStart;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Due today} =1{1 day left} other{{days} days left}}'**
  String goalsDaysLeft(int days);

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day over} other{{days} days over}}'**
  String goalsDaysOver(int days);

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Update value'**
  String get goalsUpdateValue;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Current value'**
  String get goalsCurrentValue;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Complete goal'**
  String get goalsComplete;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Reopen goal'**
  String get goalsReopen;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Completed {day}'**
  String goalsCompletedOn(String day);

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'You made it'**
  String get goalsReadyTitle;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Everything is done. Complete the goal to keep it in your archive.'**
  String get goalsReadyMessage;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Linked tasks'**
  String get goalsLinkedTasks;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Add task'**
  String get goalsAddTask;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'No tasks yet. Add the next step.'**
  String get goalsNoTasks;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'No milestones yet. Edit the goal to add some.'**
  String get goalsNoMilestones;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Progress over time'**
  String get goalsChart;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Delete this goal?'**
  String get goalsDeleteTitle;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Its milestones are deleted. Linked tasks stay.'**
  String get goalsDeleteMessage;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Goal reached. That took character.'**
  String get goalsCelebrate;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Linked habits'**
  String get goalsLinkedHabits;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Link habits from their edit screen and every completed day counts here.'**
  String get goalsNoHabits;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Start and target cannot be the same'**
  String get goalsTargetSame;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Completed days to reach'**
  String get goalsFieldTimes;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Every day you complete a linked habit counts as one.'**
  String get goalsHabitsHint;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'Starting value'**
  String get goalsFieldStartValue;

  /// Goals
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} days'**
  String goalsHabitsProgress(String done, String total);

  /// Goals: a value that should fall, for example 95, down to 80
  ///
  /// In en, this message translates to:
  /// **'{value}, down to {target}'**
  String goalsValueFalling(String value, String target);

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notesTitle;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'New note'**
  String get notesNew;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'New checklist'**
  String get notesNewChecklist;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notesActive;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get notesFavorites;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get notesArchived;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Search notes and tags'**
  String get notesSearchHint;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get notesPinned;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Everything else'**
  String get notesOthers;

  /// Notes: sorted by when they were last edited
  ///
  /// In en, this message translates to:
  /// **'Last edited'**
  String get notesSortEdited;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'A quiet page'**
  String get notesEmptyTitle;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Ideas, lists and things worth keeping. Vaelo saves while you type.'**
  String get notesEmptyMessage;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'No favorites yet'**
  String get notesEmptyFavorites;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Tap the star in a note to keep it close.'**
  String get notesEmptyFavoritesMessage;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'The archive is empty'**
  String get notesEmptyArchive;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Notes you put away stay searchable here.'**
  String get notesEmptyArchiveMessage;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get notesTitleHint;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Start writing…'**
  String get notesBodyHint;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Add an item'**
  String get notesItemHint;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Remove item'**
  String get notesItemRemove;

  /// Button under a checklist that removes everything ticked off
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Remove 1 done item} other{Remove {count} done items}}'**
  String notesDoneClear(int count);

  /// Shown after done items were removed from a checklist
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item removed} other{{count} items removed}}'**
  String notesDoneCleared(int count);

  /// Setting of checklists: what is ticked off goes to the end of the list
  ///
  /// In en, this message translates to:
  /// **'Move done items down'**
  String get notesDoneLast;

  /// Menu of a note: every line becomes an item
  ///
  /// In en, this message translates to:
  /// **'Turn into a checklist'**
  String get notesToChecklist;

  /// Menu of a checklist: every item becomes a line
  ///
  /// In en, this message translates to:
  /// **'Turn into text'**
  String get notesToText;

  /// Shown after a note was turned into a checklist
  ///
  /// In en, this message translates to:
  /// **'The note is a checklist now'**
  String get notesNowChecklist;

  /// Shown after a checklist was turned into text
  ///
  /// In en, this message translates to:
  /// **'The checklist is a text now'**
  String get notesNowText;

  /// Menu of a note: opens a new task with the content of the note
  ///
  /// In en, this message translates to:
  /// **'Make a task of it'**
  String get notesMakeTask;

  /// Menu of a checklist: the picked items become tasks
  ///
  /// In en, this message translates to:
  /// **'Make tasks of items'**
  String get notesMakeTasks;

  /// Shown after items of a checklist became tasks
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 task added} other{{count} tasks added}}'**
  String notesTasksMade(int count);

  /// Shown when a checklist has nothing left to do
  ///
  /// In en, this message translates to:
  /// **'There is no open item'**
  String get notesNoOpenItems;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Untitled'**
  String get notesUntitled;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Edited {when}'**
  String notesEditedAt(String when);

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get notesSaving;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get notesPin;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get notesUnpin;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get notesFavorite;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get notesUnfavorite;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get notesArchive;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Restore from archive'**
  String get notesUnarchive;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Note archived'**
  String get notesArchivedToast;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Note restored'**
  String get notesRestoredToast;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get notesDetails;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get notesColor;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'No color'**
  String get notesNoColor;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Delete this note?'**
  String get notesDeleteTitle;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String notesChecklistProgress(String done, String total);

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get notesFormatBold;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Italic'**
  String get notesFormatItalic;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Underline'**
  String get notesFormatUnderline;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Strikethrough'**
  String get notesFormatStrike;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Highlight'**
  String get notesFormatHighlight;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Heading'**
  String get notesFormatHeading;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Bullet list'**
  String get notesFormatBullets;

  /// Notes: menu entry that saves the note as a PDF or text file
  ///
  /// In en, this message translates to:
  /// **'Save as file'**
  String get notesSaveAs;

  /// Button that lets the user choose photos for a note
  ///
  /// In en, this message translates to:
  /// **'Add photos'**
  String get notesPhotosAdd;

  /// Says which of the photos of a note is shown
  ///
  /// In en, this message translates to:
  /// **'Photo {number} of {count}'**
  String notesPhotoOf(String number, String count);

  /// Short message with an undo button
  ///
  /// In en, this message translates to:
  /// **'Photo deleted'**
  String get notesPhotoRemoved;

  /// Shown when a note or an entry already holds as many photos as it can
  ///
  /// In en, this message translates to:
  /// **'No more than {count} photos fit here'**
  String photosFull(String count);

  /// Short message after a problem
  ///
  /// In en, this message translates to:
  /// **'The photos could not be added'**
  String get notesPhotosFailed;

  /// Notes
  ///
  /// In en, this message translates to:
  /// **'Quote'**
  String get notesFormatQuote;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Money'**
  String get financeTitle;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'New entry'**
  String get financeAdd;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Edit entry'**
  String get financeEdit;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Left this month'**
  String get financeNet;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Left over'**
  String get financeNetPast;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get financeIncome;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get financeExpense;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get financeExpenses;

  /// Money: income in general, beside the expenses
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get financeIncomes;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Whole month'**
  String get financeOverallBudget;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'{spent} of {budget} spent'**
  String financeBudgetSpent(String spent, String budget);

  /// Money
  ///
  /// In en, this message translates to:
  /// **'{amount} left'**
  String financeBudgetLeft(String amount);

  /// Below a budget: how much of it was left last month
  ///
  /// In en, this message translates to:
  /// **'Includes {amount} left from last month'**
  String financeBudgetCarried(String amount);

  /// Below a budget whose rest adds up every month
  ///
  /// In en, this message translates to:
  /// **'Includes {amount} left from earlier months'**
  String financeBudgetSaved(String amount);

  /// Money
  ///
  /// In en, this message translates to:
  /// **'{amount} over budget'**
  String financeBudgetOver(String amount);

  /// Money
  ///
  /// In en, this message translates to:
  /// **'{name} is {amount} over its monthly budget.'**
  String financeBudgetWarning(String name, String amount);

  /// Money
  ///
  /// In en, this message translates to:
  /// **'{name} is almost used up. {amount} left.'**
  String financeBudgetClose(String name, String amount);

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Budgets'**
  String get financeBudgets;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get financeBudgetsEdit;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Set a monthly limit and Vaelo tells you when it gets tight.'**
  String get financeBudgetsEmpty;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Set budgets'**
  String get financeBudgetsSet;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Limits apply to every month. Leave a field empty for no limit.'**
  String get financeBudgetsIntro;

  /// Budgets: the day on which the month for money begins
  ///
  /// In en, this message translates to:
  /// **'Month begins on'**
  String get financeMonthStart;

  /// Budgets
  ///
  /// In en, this message translates to:
  /// **'On payday, for example. Every money figure of a month follows it.'**
  String get financeMonthStartDetail;

  /// Budgets
  ///
  /// In en, this message translates to:
  /// **'Carry over what is left'**
  String get financeCarryOver;

  /// Budgets
  ///
  /// In en, this message translates to:
  /// **'What was left of a budget last month is added to this month.'**
  String get financeCarryOverDetail;

  /// Choice: only what was left last month is added to the budget
  ///
  /// In en, this message translates to:
  /// **'From last month only'**
  String get financeCarryLast;

  /// Choice: what is left of a budget keeps adding up month after month
  ///
  /// In en, this message translates to:
  /// **'Adds up every month'**
  String get financeCarryAll;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Monthly limit for {name}'**
  String financeBudgetField(String name);

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Remove limit'**
  String get financeBudgetRemove;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get financeNoLimit;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Where it went'**
  String get financeCategories;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get financeOther;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Spending by month'**
  String get financeTrend;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Recent entries'**
  String get financeRecent;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get financeHistory;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Search descriptions'**
  String get financeHistorySearch;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'A clear start'**
  String get financeEmptyTitle;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Add what comes in and goes out. The month adds itself up.'**
  String get financeEmptyMessage;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get financeFieldAmount;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Enter an amount above zero'**
  String get financeAmountInvalid;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get financeFieldDescription;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'What was it for?'**
  String get financeFieldDescriptionHint;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get financeFieldDay;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Important'**
  String get financeFieldStarred;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Also shown on your Life timeline'**
  String get financeFieldStarredDetail;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Booked from a subscription'**
  String get financeFromSubscription;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'Delete this entry?'**
  String get financeDeleteTitle;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'It disappears from every total.'**
  String get financeDeleteMessage;

  /// Money
  ///
  /// In en, this message translates to:
  /// **'{amount} in renewals still to come this month'**
  String financeUpcomingRenewals(String amount);

  /// Button that puts a part of an amount into another category
  ///
  /// In en, this message translates to:
  /// **'Split off a part'**
  String get entryPartAdd;

  /// Example below the button that splits an amount over categories
  ///
  /// In en, this message translates to:
  /// **'For example the soap among the groceries'**
  String get entryPartAddDetail;

  /// Error when the split parts add up to more than the amount
  ///
  /// In en, this message translates to:
  /// **'The parts are more than the amount'**
  String get entryPartsTooMuch;

  /// Row for photos of a receipt that belong to a money entry
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get entryReceipt;

  /// Title of the rules that sort payments from the bank into categories
  ///
  /// In en, this message translates to:
  /// **'Category rules'**
  String get rulesTitle;

  /// Explains the category rules
  ///
  /// In en, this message translates to:
  /// **'Payments from your bank with these words get their category by themselves.'**
  String get rulesIntro;

  /// Button for a new category rule
  ///
  /// In en, this message translates to:
  /// **'New rule'**
  String get rulesNew;

  /// Label of the words a category rule looks for
  ///
  /// In en, this message translates to:
  /// **'Words in the payment'**
  String get rulesWords;

  /// Hint for the words of a category rule
  ///
  /// In en, this message translates to:
  /// **'For example the name of a shop'**
  String get rulesWordsHint;

  /// Filter by date: no limit
  ///
  /// In en, this message translates to:
  /// **'Any time'**
  String get rangeAny;

  /// Filter by date: the user picks the first and the last day
  ///
  /// In en, this message translates to:
  /// **'Choose days'**
  String get rangeOwn;

  /// Title when picking where a span of days begins
  ///
  /// In en, this message translates to:
  /// **'First day'**
  String get rangeFirst;

  /// Title when picking where a span of days ends
  ///
  /// In en, this message translates to:
  /// **'Last day'**
  String get rangeLast;

  /// Title of the list of accounts where money lies: bank, card, wallet
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get accountsTitle;

  /// Label of the field that says which account an entry belongs to, and a column title
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountsField;

  /// Chosen when an entry belongs to no account
  ///
  /// In en, this message translates to:
  /// **'No account'**
  String get accountsNone;

  /// Button and title of the editor
  ///
  /// In en, this message translates to:
  /// **'New account'**
  String get accountsNew;

  /// Title of the editor
  ///
  /// In en, this message translates to:
  /// **'Edit account'**
  String get accountsEdit;

  /// Above the sum of all balances
  ///
  /// In en, this message translates to:
  /// **'All accounts together'**
  String get accountsTotal;

  /// What lies on an account right now
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get accountsBalance;

  /// Shown while there are no accounts
  ///
  /// In en, this message translates to:
  /// **'Where your money lies'**
  String get accountsEmptyTitle;

  /// Shown while there are no accounts
  ///
  /// In en, this message translates to:
  /// **'Add your bank accounts, cards and cash to see what is on them.'**
  String get accountsEmptyMessage;

  /// Hint in the name field of an account
  ///
  /// In en, this message translates to:
  /// **'For example Checking account'**
  String get accountsNameHint;

  /// Label of the opening balance
  ///
  /// In en, this message translates to:
  /// **'What was on it at the start'**
  String get accountsOpening;

  /// Explains the opening balance
  ///
  /// In en, this message translates to:
  /// **'Before the first entry you add in Vaelo.'**
  String get accountsOpeningDetail;

  /// The opening balance is money that is there, opposite of accountsOwes
  ///
  /// In en, this message translates to:
  /// **'Money'**
  String get accountsHas;

  /// The opening balance is money that is owed, opposite of accountsHas
  ///
  /// In en, this message translates to:
  /// **'Debt'**
  String get accountsOwes;

  /// Stands in for the name of an account that no longer exists
  ///
  /// In en, this message translates to:
  /// **'Deleted account'**
  String get accountsGone;

  /// Shown on an account without entries
  ///
  /// In en, this message translates to:
  /// **'What is paid from or into this account shows up here.'**
  String get accountsNoMoves;

  /// Question before deleting
  ///
  /// In en, this message translates to:
  /// **'Delete this account?'**
  String get accountsDeleteTitle;

  /// Explains what deleting an account does
  ///
  /// In en, this message translates to:
  /// **'Its entries stay, but belong to no account any more.'**
  String get accountsDeleteMessage;

  /// Title of the list of money moved between accounts
  ///
  /// In en, this message translates to:
  /// **'Transfers'**
  String get transfersTitle;

  /// Button and title of the editor for moving money between accounts
  ///
  /// In en, this message translates to:
  /// **'Transfer money'**
  String get transferNew;

  /// Title of the editor
  ///
  /// In en, this message translates to:
  /// **'Edit transfer'**
  String get transferEdit;

  /// Label of the account that money comes from
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get transferFrom;

  /// Label of the account that money goes to
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get transferTo;

  /// A transfer in a list, with the names of both accounts
  ///
  /// In en, this message translates to:
  /// **'{from} to {to}'**
  String transferWay(String from, String to);

  /// A transfer that arrived, with the name of the other account
  ///
  /// In en, this message translates to:
  /// **'From {name}'**
  String transferFromName(String name);

  /// A transfer that left, with the name of the other account
  ///
  /// In en, this message translates to:
  /// **'To {name}'**
  String transferToName(String name);

  /// Shown when both accounts are the same
  ///
  /// In en, this message translates to:
  /// **'Choose two different accounts'**
  String get transferSame;

  /// Explains transfers in their editor
  ///
  /// In en, this message translates to:
  /// **'A transfer counts neither as income nor as an expense.'**
  String get transferNote;

  /// Question before deleting
  ///
  /// In en, this message translates to:
  /// **'Delete this transfer?'**
  String get transferDeleteTitle;

  /// Title of the sheet that reads a file from a bank
  ///
  /// In en, this message translates to:
  /// **'Bank statement'**
  String get statementTitle;

  /// Button that lets the user choose a file from a bank
  ///
  /// In en, this message translates to:
  /// **'Import bank statement'**
  String get statementImport;

  /// Detail of importing a bank statement. The names of the formats stay as they are
  ///
  /// In en, this message translates to:
  /// **'Adds the payments in a file from your bank: CSV, OFX, QIF, CAMT or MT940'**
  String get statementImportDetail;

  /// Shown when a chosen file has no payments in it
  ///
  /// In en, this message translates to:
  /// **'No payments found. Choose a CSV, OFX, QIF, CAMT or MT940 file from your bank.'**
  String get statementEmpty;

  /// Shown when the chosen columns make no sense
  ///
  /// In en, this message translates to:
  /// **'No payments with these columns'**
  String get statementNothing;

  /// How many payments the file brings
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No new payments} =1{1 new payment} other{{count} new payments}}'**
  String statementNew(int count);

  /// How many payments of the file are known
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 payment is already in Vaelo and is left out.} other{{count} payments are already in Vaelo and are left out.}}'**
  String statementKnown(int count);

  /// Short message with an undo button
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 payment added} other{{count} payments added}}'**
  String statementAdded(int count);

  /// Title above the choices of what each column means
  ///
  /// In en, this message translates to:
  /// **'Columns in the file'**
  String get statementColumns;

  /// Name of a column without a title
  ///
  /// In en, this message translates to:
  /// **'Column {number}'**
  String statementColumn(String number);

  /// Whether the day or the month comes first
  ///
  /// In en, this message translates to:
  /// **'Order in the date'**
  String get statementOrder;

  /// Answer to statementOrder
  ///
  /// In en, this message translates to:
  /// **'Day, then month'**
  String get statementDayFirst;

  /// Answer to statementOrder
  ///
  /// In en, this message translates to:
  /// **'Month, then day'**
  String get statementMonthFirst;

  /// Some banks have two columns with amounts
  ///
  /// In en, this message translates to:
  /// **'Separate column for income'**
  String get statementIncome;

  /// Whether these are expenses or income
  ///
  /// In en, this message translates to:
  /// **'Amounts without a minus'**
  String get statementPlus;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get subsTitle;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'New subscription'**
  String get subsNew;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Edit subscription'**
  String get subsEdit;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Per month'**
  String get subsPerMonth;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Per year'**
  String get subsPerYear;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No active subscriptions} =1{1 active subscription} other{{count} active subscriptions}}'**
  String subsActiveCount(int count);

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Next: {name}, {day}'**
  String subsNext(String name, String day);

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Coming up'**
  String get subsUpcoming;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get subsPaused;

  /// Header and state of subscriptions and instalments that have ended
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get subsOver;

  /// Which of a fixed number of payments comes next, such as 3 of 12
  ///
  /// In en, this message translates to:
  /// **'{number} of {total}'**
  String subsInstalment(String number, String total);

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Nothing renews yet'**
  String get subsEmptyTitle;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Add what you pay for regularly. Each renewal is booked as one expense on its due day.'**
  String get subsEmptyMessage;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get subsFieldName;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'For example Music streaming'**
  String get subsFieldNameHint;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Billing cycle'**
  String get subsFieldCycle;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get subsWeekly;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get subsMonthly;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Quarterly'**
  String get subsQuarterly;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get subsYearly;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'/ week'**
  String get subsPerWeekShort;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'/ month'**
  String get subsPerMonthShort;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'/ quarter'**
  String get subsPerQuarterShort;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'/ year'**
  String get subsPerYearShort;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'First payment'**
  String get subsFieldStart;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Renewals before today are not booked'**
  String get subsFieldStartDetail;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get subsFieldNote;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Plan, account or how to cancel'**
  String get subsFieldNoteHint;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'On the day'**
  String get subsReminderDay;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get subsPause;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get subsResume;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Paused. No renewals until you resume it.'**
  String get subsPausedToast;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Resumed'**
  String get subsResumedToast;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Delete this subscription?'**
  String get subsDeleteTitle;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Payments already booked stay in your history.'**
  String get subsDeleteMessage;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Renews {day}'**
  String subsRenews(String day);

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Renewals are added to your expenses automatically, exactly once.'**
  String get subsBookedOnce;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Regular income'**
  String get subsIncome;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'New regular income'**
  String get subsIncomeNew;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Edit regular income'**
  String get subsIncomeEdit;

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Next payment {day}'**
  String subsIncomeNext(String day);

  /// Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Delete this regular income?'**
  String get subsIncomeDeleteTitle;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendarTitle;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get calendarMonth;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get calendarWeek;

  /// Shows a single day with its hours, next to Month and Week
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get calendarDay;

  /// Button in the calendar
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get calendarPreviousDay;

  /// Button in the calendar
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get calendarNextDay;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'New event'**
  String get calendarNewEvent;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Edit event'**
  String get calendarEditEvent;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Go to today'**
  String get calendarToday;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get calendarEvents;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get calendarFilterTasks;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get calendarFilterHabits;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get calendarFilterGoals;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Renewals'**
  String get calendarFilterMoney;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Nothing planned'**
  String get calendarNothing;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'A free day. Enjoy it or fill it.'**
  String get calendarNothingMessage;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Upcoming events'**
  String get calendarUpcoming;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'No events in the next 60 days.'**
  String get calendarNoUpcoming;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get calendarFieldTitle;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'What is happening?'**
  String get calendarFieldTitleHint;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'All day'**
  String get calendarFieldAllDay;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Starts'**
  String get calendarFieldStarts;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Ends'**
  String get calendarFieldEnds;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get calendarFieldLocation;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Where?'**
  String get calendarFieldLocationHint;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get calendarFieldNotes;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Anything to remember'**
  String get calendarFieldNotesHint;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'The end is before the start'**
  String get calendarEndInvalid;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Delete this event?'**
  String get calendarDeleteTitle;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'The event and its reminder are removed.'**
  String get calendarDeleteMessage;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Goal target date'**
  String get calendarGoalDue;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Milestone of {goal}'**
  String calendarMilestoneDue(String goal);

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get calendarHabitDone;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Subscription renewal'**
  String get calendarRenewal;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Previous week'**
  String get calendarPreviousWeek;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get calendarNextWeek;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{nothing planned} =1{1 item} other{{count} items}}'**
  String calendarItems(int count);

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'until {day}'**
  String calendarUntil(String day);

  /// Calendar: removes one date of a repeating event
  ///
  /// In en, this message translates to:
  /// **'Only {day}'**
  String calendarDeleteOne(String day);

  /// Which dates of a series are changed or deleted: this one and all after it
  ///
  /// In en, this message translates to:
  /// **'{day} and later'**
  String calendarDeleteFollowing(String day);

  /// Calendar: removes all dates of a repeating event
  ///
  /// In en, this message translates to:
  /// **'Every date'**
  String get calendarDeleteAll;

  /// Calendar
  ///
  /// In en, this message translates to:
  /// **'Repeat until'**
  String get calendarFieldUntil;

  /// Calendar. Asked when a repeating event was changed; the answers are one date or every date
  ///
  /// In en, this message translates to:
  /// **'What should change?'**
  String get calendarSaveTitle;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get focusTitle;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Focused today'**
  String get focusToday;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'of {goal} goal'**
  String focusGoalOf(String goal);

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Start focusing'**
  String get focusStart;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get focusPhaseFocus;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Short break'**
  String get focusPhaseShortBreak;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Long break'**
  String get focusPhaseLongBreak;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Round {round} of {rounds}'**
  String focusRoundOf(String round, String rounds);

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get focusPause;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get focusResume;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Finish now'**
  String get focusFinish;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Skip break'**
  String get focusSkipBreak;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Finish this session?'**
  String get focusFinishTitle;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'The {minutes} you focused so far are kept.'**
  String focusFinishMessage(String minutes);

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Less than a minute has passed, so nothing is recorded.'**
  String get focusFinishShortMessage;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get focusPausedState;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Open session'**
  String get focusReturn;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Ends at {time}'**
  String focusEndsAt(String time);

  /// Below a focus timer that counts up: when it was started
  ///
  /// In en, this message translates to:
  /// **'Since {time}'**
  String focusSince(String time);

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Rhythm'**
  String get focusPlanTitle;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Adjust rhythm'**
  String get focusPlanEdit;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get focusFieldLength;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Short break'**
  String get focusFieldShortBreak;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Long break'**
  String get focusFieldLongBreak;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Rounds before a long break'**
  String get focusFieldRounds;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Daily goal'**
  String get focusFieldGoal;

  /// Name of a focus timer that counts up until the user ends it
  ///
  /// In en, this message translates to:
  /// **'Stopwatch'**
  String get focusOpenEnded;

  /// Detail of the stopwatch switch in the focus settings
  ///
  /// In en, this message translates to:
  /// **'Counts up until you finish'**
  String get focusOpenEndedDetail;

  /// Header of the focus rhythms the user has saved under a name
  ///
  /// In en, this message translates to:
  /// **'Your rhythms'**
  String get focusPresets;

  /// Hint of the field that saves the current focus rhythm under a name
  ///
  /// In en, this message translates to:
  /// **'Save this rhythm as …'**
  String get focusPresetName;

  /// Focus settings
  ///
  /// In en, this message translates to:
  /// **'Go on by itself'**
  String get focusAutoStart;

  /// Focus settings
  ///
  /// In en, this message translates to:
  /// **'Breaks and rounds follow without a tap while Vaelo is open'**
  String get focusAutoStartDetail;

  /// Focus settings
  ///
  /// In en, this message translates to:
  /// **'Keep the screen on'**
  String get focusKeepAwake;

  /// Focus settings
  ///
  /// In en, this message translates to:
  /// **'While the timer is running in front'**
  String get focusKeepAwakeDetail;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Working on'**
  String get focusTask;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Nothing specific'**
  String get focusTaskNone;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'What will you work on?'**
  String get focusTaskPick;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Well done'**
  String get focusDoneTitle;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'{time} of undivided attention.'**
  String focusDoneMessage(String time);

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Refreshed?'**
  String get focusBreakDoneTitle;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Your break is over. Ready when you are.'**
  String get focusBreakDoneMessage;

  /// Button after a finished focus round
  ///
  /// In en, this message translates to:
  /// **'Start short break'**
  String get focusStartShortBreak;

  /// Button after the last focus round, before the long break
  ///
  /// In en, this message translates to:
  /// **'Start long break'**
  String get focusStartLongBreak;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Start next round'**
  String get focusStartNext;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Done for now'**
  String get focusLeave;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'+{xp} XP'**
  String focusXp(String xp);

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get focusWeek;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get focusGoalLine;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Session history'**
  String get focusHistory;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No sessions} =1{1 session} other{{count} sessions}}'**
  String focusSessions(int count);

  /// Button and title for writing down a focus session that was not timed
  ///
  /// In en, this message translates to:
  /// **'Add a session'**
  String get focusSessionAdd;

  /// Title when correcting a focus session
  ///
  /// In en, this message translates to:
  /// **'Edit session'**
  String get focusSessionEdit;

  /// How long a focus session took
  ///
  /// In en, this message translates to:
  /// **'Focused for'**
  String get focusSessionLength;

  /// Error when a focus session that is added by hand is not over yet
  ///
  /// In en, this message translates to:
  /// **'This session would end in the future'**
  String get focusSessionAhead;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Average per active day'**
  String get focusAverage;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Best day'**
  String get focusBestDay;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get focusSessionFull;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Ended early'**
  String get focusSessionPart;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Delete this session?'**
  String get focusDeleteTitle;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Its time and XP are removed.'**
  String get focusDeleteMessage;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Room to think'**
  String get focusEmptyTitle;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Pick one thing, start the timer, and let the rest wait.'**
  String get focusEmptyMessage;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Let the timer ring on time'**
  String get focusExactTitle;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Android may delay the end signal unless Vaelo is allowed to set exact alarms.'**
  String get focusExactMessage;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get focusExactAllow;

  /// Focus
  ///
  /// In en, this message translates to:
  /// **'Minimize'**
  String get focusMinimize;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get journalTitle;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'How was today?'**
  String get journalToday;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Write today\'s entry'**
  String get journalWrite;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Continue today\'s entry'**
  String get journalContinue;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Search your entries'**
  String get journalSearch;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'How do you feel?'**
  String get journalMoodQuestion;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Rough'**
  String get journalMoodRough;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get journalMoodLow;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Steady'**
  String get journalMoodSteady;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get journalMoodGood;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Radiant'**
  String get journalMoodRadiant;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Best moment of the day'**
  String get journalHighlight;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Something small counts too'**
  String get journalHighlightHint;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'How did the day go overall?'**
  String get journalRating;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'{rating} of 10'**
  String journalRatingValue(String rating);

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Three questions'**
  String get journalQuestions;

  /// Title of the questions the user has written for the journal
  ///
  /// In en, this message translates to:
  /// **'Your own questions'**
  String get journalOwnQuestions;

  /// Explains the own questions of the journal
  ///
  /// In en, this message translates to:
  /// **'The journal asks these every day.'**
  String get journalOwnIntro;

  /// Button and title for a new question of the journal
  ///
  /// In en, this message translates to:
  /// **'New question'**
  String get journalQuestionNew;

  /// Title when changing an own question of the journal
  ///
  /// In en, this message translates to:
  /// **'Edit question'**
  String get journalQuestionEdit;

  /// Hint for an own question of the journal
  ///
  /// In en, this message translates to:
  /// **'For example What made me laugh?'**
  String get journalQuestionHint;

  /// Button that no longer asks an own question. Earlier answers stay
  ///
  /// In en, this message translates to:
  /// **'Stop asking'**
  String get journalQuestionDrop;

  /// Header of own questions that were put aside
  ///
  /// In en, this message translates to:
  /// **'No longer asked'**
  String get journalQuestionsAside;

  /// Brings back a question that was put aside
  ///
  /// In en, this message translates to:
  /// **'Ask again'**
  String get journalQuestionAgain;

  /// Switch for the questions Vaelo asks by itself
  ///
  /// In en, this message translates to:
  /// **'Questions from Vaelo'**
  String get journalVaeloQuestions;

  /// Detail of the switch for the questions from Vaelo
  ///
  /// In en, this message translates to:
  /// **'Three every day, always different ones'**
  String get journalVaeloQuestionsDetail;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Your answer'**
  String get journalAnswerHint;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Anything else on your mind?'**
  String get journalReflection;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Write freely. This stays on your device.'**
  String get journalReflectionHint;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'What are you grateful for today?'**
  String get journalPromptGrateful;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'What did you learn today?'**
  String get journalPromptLearned;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'What are you proud of today?'**
  String get journalPromptProud;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'What was difficult, and how did you handle it?'**
  String get journalPromptChallenge;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'What gave you energy, and what took it?'**
  String get journalPromptEnergy;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Who was kind to you, or whom did you help?'**
  String get journalPromptKindness;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'What would you do differently?'**
  String get journalPromptDifferently;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'What are you looking forward to?'**
  String get journalPromptLookingForward;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'What can you let go of tonight?'**
  String get journalPromptLetGo;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Your story starts here'**
  String get journalEmptyTitle;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'A few honest lines a day. Encrypted, and only on this device.'**
  String get journalEmptyMessage;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Entries'**
  String get journalEntries;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'No entries in this month.'**
  String get journalMonthEmpty;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day in a row} other{{days} days in a row}}'**
  String journalStreak(int days);

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Delete this entry?'**
  String get journalDeleteTitle;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Mood only'**
  String get journalNoWords;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'Private. Never leaves this device.'**
  String get journalPrivate;

  /// Journal
  ///
  /// In en, this message translates to:
  /// **'This day has not come yet.'**
  String get journalFuture;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'Weekly review'**
  String get reviewTitle;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'Week score'**
  String get reviewScore;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'{points} points up from the week before'**
  String reviewScoreUp(String points);

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'{points} points down from the week before'**
  String reviewScoreDown(String points);

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'Same as the week before'**
  String get reviewScoreSame;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'Not enough data yet. The score appears once you plan, track or focus.'**
  String get reviewScoreNone;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get reviewCompleted;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'Postponed'**
  String get reviewPostponed;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'Habits kept'**
  String get reviewHabitRate;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'Focus time'**
  String get reviewFocusTime;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'What you got done'**
  String get reviewCompletedTasks;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'What moved on'**
  String get reviewPostponedTasks;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'No tasks finished this week.'**
  String get reviewNoCompleted;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{and {count} more}}'**
  String reviewMore(int count);

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get reviewHabits;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'{done} of {expected}'**
  String reviewHabitCount(String done, String expected);

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'Goals in motion'**
  String get reviewGoals;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'{before} to {after}'**
  String reviewGoalChange(String before, String after);

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'No goal moved this week.'**
  String get reviewNoGoals;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'Money'**
  String get reviewMoney;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'Left over'**
  String get reviewMoneyNet;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'Average mood'**
  String get reviewMood;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'Your notes'**
  String get reviewNotes;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'What went well?'**
  String get reviewWins;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'Wins, big and small'**
  String get reviewWinsHint;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'What do you take with you?'**
  String get reviewLessons;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'Something to keep, change or stop'**
  String get reviewLessonsHint;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'Intentions for this week'**
  String get reviewIntentions;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'Set for next week'**
  String get reviewNextIntentions;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'One thing that matters'**
  String get reviewIntentionHint;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'Remove intention'**
  String get reviewIntentionRemove;

  /// Weekly review. Kind of a deleted item in the trash: something the user meant to do in a week
  ///
  /// In en, this message translates to:
  /// **'Intention'**
  String get reviewIntention;

  /// Weekly review
  ///
  /// In en, this message translates to:
  /// **'Nothing set for this week.'**
  String get reviewNoIntentions;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get achTitle;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String achLevel(String level);

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'{xp} XP'**
  String achXpTotal(String xp);

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'{xp} XP to level {level}'**
  String achToNext(String xp, String level);

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Badges'**
  String get achBadges;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'{unlocked} of {total}'**
  String achUnlockedCount(String unlocked, String total);

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Getting things done'**
  String get achGroupTasks;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get achGroupHabits;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get achGroupFocus;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get achGroupGoals;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Reflection'**
  String get achGroupReflection;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Consistency'**
  String get achGroupConsistency;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'{value} of {target}'**
  String achProgress(String value, String target);

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Earned {day}'**
  String achUnlockedOn(String day);

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Not earned yet'**
  String get achLocked;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'+{xp} XP'**
  String achReward(String xp);

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Color worlds'**
  String get achRewards;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'New levels unlock new colors for the whole app.'**
  String get achRewardsMessage;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Unlocks at level {level}'**
  String achRewardLocked(String level);

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Applied'**
  String get achRewardApplied;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'XP history'**
  String get achHistory;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'XP appears here as soon as you finish something.'**
  String get achHistoryEmpty;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'XP in the last 7 days'**
  String get achXpWeek;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Task completed'**
  String get achSourceTask;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Habit kept'**
  String get achSourceHabit;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Focus session'**
  String get achSourceFocus;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Goal reached'**
  String get achSourceGoal;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Milestone reached'**
  String get achSourceMilestone;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Journal entry'**
  String get achSourceJournal;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Weekly review'**
  String get achSourceReview;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Badge earned'**
  String get achSourceAchievement;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Badge earned'**
  String get achUnlockedTitle;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String achLevelUpTitle(String level);

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Your steady work is showing.'**
  String get achLevelUpMessage;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'{name} is now available in Color worlds.'**
  String achLevelUpReward(String name);

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count} badges earned}}'**
  String achManyTitle(int count);

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'You have been busy. Find them all under Achievements.'**
  String get achManyMessage;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get achContinue;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get achView;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Dawn'**
  String get auraDawn;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Tide'**
  String get auraTide;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Polar'**
  String get auraPolar;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Rosewood'**
  String get auraRosewood;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Meadow'**
  String get auraMeadow;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Twilight'**
  String get auraTwilight;

  /// Achievements
  ///
  /// In en, this message translates to:
  /// **'Solar'**
  String get auraSolar;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'First step'**
  String get badgeFirstStep;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Complete your first task'**
  String get badgeFirstStepInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Steady hands'**
  String get badgeSteadyHands;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Complete 25 tasks'**
  String get badgeSteadyHandsInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Century'**
  String get badgeCentury;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Complete 100 tasks'**
  String get badgeCenturyInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Unstoppable'**
  String get badgeUnstoppable;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Complete 500 tasks'**
  String get badgeUnstoppableInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Eye on the ball'**
  String get badgeEyeOnTheBall;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Complete 20 high priority tasks'**
  String get badgeEyeOnTheBallInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Three in a row'**
  String get badgeThreeInARow;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Complete a task on 3 days in a row'**
  String get badgeThreeInARowInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Week of wins'**
  String get badgeWeekOfWins;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Complete a task on 7 days in a row'**
  String get badgeWeekOfWinsInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Month of wins'**
  String get badgeMonthOfWins;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Complete a task on 30 days in a row'**
  String get badgeMonthOfWinsInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Seed planted'**
  String get badgeSeedPlanted;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Check off a habit for the first time'**
  String get badgeSeedPlantedInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Rhythm'**
  String get badgeWeekStreak;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Reach a habit streak of 7'**
  String get badgeWeekStreakInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Taking root'**
  String get badgeTakingRoot;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Reach a habit streak of 21'**
  String get badgeTakingRootInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Second nature'**
  String get badgeSecondNature;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Reach a habit streak of 66'**
  String get badgeSecondNatureInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'One hundred times'**
  String get badgeHundredCheckIns;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Check off habits 100 times'**
  String get badgeHundredCheckInsInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Deep breath'**
  String get badgeDeepBreath;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Finish your first focus session'**
  String get badgeDeepBreathInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'In the zone'**
  String get badgeInTheZone;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Focus for 2 hours in one day'**
  String get badgeInTheZoneInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Ten hours deep'**
  String get badgeTenHours;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Focus for 10 hours in total'**
  String get badgeTenHoursInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Master of quiet'**
  String get badgeFiftyHours;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Focus for 50 hours in total'**
  String get badgeFiftyHoursInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'On the map'**
  String get badgeFirstMilestone;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Reach your first milestone'**
  String get badgeFirstMilestoneInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Summit'**
  String get badgeSummit;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Complete a goal'**
  String get badgeSummitInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Mountain range'**
  String get badgeMountainRange;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Complete 5 goals'**
  String get badgeMountainRangeInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Dear diary'**
  String get badgeDearDiary;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Write your first journal entry'**
  String get badgeDearDiaryInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Honest week'**
  String get badgeHonestWeek;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Write in your journal 7 days in a row'**
  String get badgeHonestWeekInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Pen in hand'**
  String get badgePenInHand;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Write 25 notes'**
  String get badgePenInHandInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Looking back'**
  String get badgeLookingBack;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Write your first weekly review'**
  String get badgeLookingBackInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Four Sundays'**
  String get badgeFourSundays;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Write 4 weekly reviews'**
  String get badgeFourSundaysInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Rising'**
  String get badgeLevelFive;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Reach level 5'**
  String get badgeLevelFiveInfo;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'High noon'**
  String get badgeLevelTen;

  /// Badge names and what they ask for
  ///
  /// In en, this message translates to:
  /// **'Reach level 10'**
  String get badgeLevelTenInfo;

  /// Badge name
  ///
  /// In en, this message translates to:
  /// **'Save the date'**
  String get badgeSaveTheDate;

  /// Badge requirement
  ///
  /// In en, this message translates to:
  /// **'Add your first event to the calendar'**
  String get badgeSaveTheDateInfo;

  /// Badge name
  ///
  /// In en, this message translates to:
  /// **'Well planned'**
  String get badgeWellPlanned;

  /// Badge requirement
  ///
  /// In en, this message translates to:
  /// **'Add 25 events to the calendar'**
  String get badgeWellPlannedInfo;

  /// Badge name
  ///
  /// In en, this message translates to:
  /// **'Every coin counts'**
  String get badgeEveryCoin;

  /// Badge requirement
  ///
  /// In en, this message translates to:
  /// **'Record your first income or expense'**
  String get badgeEveryCoinInfo;

  /// Badge name
  ///
  /// In en, this message translates to:
  /// **'Clear view'**
  String get badgeClearView;

  /// Badge requirement
  ///
  /// In en, this message translates to:
  /// **'Record income or expenses on 30 different days'**
  String get badgeClearViewInfo;

  /// Badge name
  ///
  /// In en, this message translates to:
  /// **'In the black'**
  String get badgeInThePlus;

  /// Badge requirement
  ///
  /// In en, this message translates to:
  /// **'Finish a month with more income than expenses'**
  String get badgeInThePlusInfo;

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'Life timeline'**
  String get timelineTitle;

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get timelineTasks;

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get timelineHabits;

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get timelineGoals;

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get timelineFocus;

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get timelineJournal;

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get timelineNotes;

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'Money'**
  String get timelineMoney;

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'Badges'**
  String get timelineBadges;

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'Completed a task'**
  String get timelineTaskDone;

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'{days, plural, other{Reached a streak of {days}}}'**
  String timelineHabitStreak(int days);

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'Reached a milestone'**
  String get timelineMilestone;

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'Completed a goal'**
  String get timelineGoal;

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'Focused for {time}'**
  String timelineFocused(String time);

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'Wrote in the journal'**
  String get timelineJournalWritten;

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'Wrote a note'**
  String get timelineNoteWritten;

  /// What a calendar event is called on the timeline
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get timelineEvent;

  /// A written weekly review on the timeline
  ///
  /// In en, this message translates to:
  /// **'Looked back on a week'**
  String get timelineReview;

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'Received {amount}'**
  String timelineMoneyIn(String amount);

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'Spent {amount}'**
  String timelineMoneyOut(String amount);

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'Earned a badge'**
  String get timelineBadge;

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'Your line begins today'**
  String get timelineEmptyTitle;

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'Finished tasks, streaks, notes and milestones gather here.'**
  String get timelineEmptyMessage;

  /// Life timeline
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get timelineAllTime;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statsTitle;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get statsDay;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get statsWeek;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get statsMonth;

  /// Statistics: the span shown
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get statsYear;

  /// Statistics: title of the summary of a year, for example: Your 2026
  ///
  /// In en, this message translates to:
  /// **'Your {year}'**
  String statsYearTitle(String year);

  /// Statistics: the month with the highest score
  ///
  /// In en, this message translates to:
  /// **'Strongest month'**
  String get statsYearBest;

  /// Statistics: the habit done on the most days
  ///
  /// In en, this message translates to:
  /// **'Most kept habit'**
  String get statsYearHabit;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Productivity score'**
  String get statsScore;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'How the score works'**
  String get statsScoreInfo;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'The score weighs completed tasks (40), kept habits (30), focus against your goal (20) and journal days (10). Areas you do not use are left out, so they never pull it down.'**
  String get statsScoreExplain;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Nothing recorded in this period'**
  String get statsNoData;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Plan a task, check off a habit or focus for a while.'**
  String get statsNoDataMessage;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Growth over time'**
  String get statsGrowth;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get statsTasks;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Completion rate'**
  String get statsTaskRate;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Completed per day'**
  String get statsTasksDone;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Completed per month'**
  String get statsTasksDoneMonth;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done'**
  String statsDoneOf(String done, String total);

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get statsHabits;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Success rate'**
  String get statsHabitRate;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'{done} of {expected} kept'**
  String statsHabitDone(String done, String expected);

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get statsFocus;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Focused per day'**
  String get statsFocusPerDay;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Focused per month'**
  String get statsFocusPerMonth;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Goal progress'**
  String get statsGoals;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Money'**
  String get statsMoney;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Spent per day'**
  String get statsMoneyPerDay;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Mood'**
  String get statsMood;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Previous period'**
  String get statsPrevious;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'Next period'**
  String get statsNext;

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'{points} pts'**
  String statsPoints(String points);

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'+{points} compared with the period before'**
  String statsVersusUp(String points);

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'−{points} compared with the period before'**
  String statsVersusDown(String points);

  /// Statistics
  ///
  /// In en, this message translates to:
  /// **'No change from the period before'**
  String get statsVersusSame;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get dashMorning;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get dashAfternoon;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get dashEvening;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Good night'**
  String get dashNight;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'{greeting}, {name}'**
  String dashGreetingName(String greeting, String name);

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'of today done'**
  String get dashDone;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Nothing planned yet'**
  String get dashNothingPlanned;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'All done for today'**
  String get dashClear;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Today\'s progress'**
  String get dashArcLabel;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Up next'**
  String get dashAgenda;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Your day is open. Add what matters most.'**
  String get dashAgendaEmpty;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 priority} other{{count} priorities}}'**
  String dashPriorities(int count);

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Coming up'**
  String get dashEventsSoon;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get dashOverdue;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Move all to today'**
  String get dashOverdueMove;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Moved to today'**
  String get dashOverdueMoved;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get dashHabits;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String dashHabitsCount(String done, String total);

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 habit was missed yesterday} other{{count} habits were missed yesterday}}'**
  String dashHabitsMissed(int count);

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Start with one small habit.'**
  String get dashHabitsEmpty;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get dashGoals;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'What would you like to reach?'**
  String get dashGoalsEmpty;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Focus today'**
  String get dashFocus;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get dashFocusStart;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Money this month'**
  String get dashMoney;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'spent in {month}'**
  String dashMoneySpent(String month);

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Track the first expense of {month}.'**
  String dashMoneyEmpty(String month);

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'How are you?'**
  String get dashMood;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Your weekly review is ready'**
  String get dashReviewReady;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'See how the week went and set the next one up.'**
  String get dashReviewReadyMessage;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'This week\'s intentions'**
  String get dashIntentions;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Choose what matters this week.'**
  String get dashIntentionsEmpty;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'A thought for today'**
  String get dashSpark;

  /// Today: what was written and reached on the same day in the past
  ///
  /// In en, this message translates to:
  /// **'On this day'**
  String get dashMemories;

  /// Today: count is 1 or 6
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 month ago} other{{count} months ago}}'**
  String dashMonthsAgo(int count);

  /// Today
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 year ago} other{{count} years ago}}'**
  String dashYearsAgo(int count);

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Customize Today'**
  String get dashCustomize;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder. Switch off what you do not need.'**
  String get dashCustomizeMessage;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Task'**
  String get dashQuickTask;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Habit'**
  String get dashQuickHabit;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get dashQuickGoal;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get dashQuickNote;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get dashQuickExpense;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get dashQuickIncome;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get dashQuickEvent;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get dashQuickFocus;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get dashQuickJournal;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'What is on your mind?'**
  String get dashCreateTitle;

  /// Shown after another app shared a text with Vaelo; the answers are a task or a note
  ///
  /// In en, this message translates to:
  /// **'What should it become?'**
  String get shareTitle;

  /// Shown when a file from another app is of a kind that Vaelo does not know
  ///
  /// In en, this message translates to:
  /// **'Vaelo cannot open this file.'**
  String get shareUnknown;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'One finished thing beats five started ones.'**
  String get spark1;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'Small steps, taken daily, turn into distance.'**
  String get spark2;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'Begin before you feel ready.'**
  String get spark3;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'Rest is part of the work, not a break from it.'**
  String get spark4;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'Do the hard thing while the day is young.'**
  String get spark5;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'What you repeat is what you become.'**
  String get spark6;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'Leave some room in the day for luck.'**
  String get spark7;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'Progress likes company. Pair a habit with something you already do.'**
  String get spark8;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'A clear plan is a kind of calm.'**
  String get spark9;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'You do not have to do it all. You have to do the next thing.'**
  String get spark10;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'Attention is the rarest gift. Give it to one thing.'**
  String get spark11;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'Yesterday is a lesson, not a sentence.'**
  String get spark12;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'Make it easy to start and hard to skip.'**
  String get spark13;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'Say no once, and you say yes to something better.'**
  String get spark14;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'Slow is smooth, and smooth gets there.'**
  String get spark15;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'Celebrate the ordinary days. They carry the rest.'**
  String get spark16;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'If it takes two minutes, let it take two minutes now.'**
  String get spark17;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'The sun rises quietly. So does good work.'**
  String get spark18;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'Finish the day and be done with it.'**
  String get spark19;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'Curiosity will take you further than pressure.'**
  String get spark20;

  /// Daily thoughts
  ///
  /// In en, this message translates to:
  /// **'Write it down, and your mind can let it go.'**
  String get spark21;

  /// Spaces
  ///
  /// In en, this message translates to:
  /// **'Spaces'**
  String get hubTitle;

  /// Spaces
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get hubPlan;

  /// Spaces
  ///
  /// In en, this message translates to:
  /// **'Reflect'**
  String get hubReflect;

  /// Spaces
  ///
  /// In en, this message translates to:
  /// **'Grow'**
  String get hubGrow;

  /// Spaces
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No events today} =1{1 event today} other{{count} events today}}'**
  String hubEvents(int count);

  /// Spaces
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No active goals} =1{1 active goal} other{{count} active goals}}'**
  String hubGoals(int count);

  /// Spaces
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No notes yet} =1{1 note} other{{count} notes}}'**
  String hubNotes(int count);

  /// Spaces
  ///
  /// In en, this message translates to:
  /// **'{amount} spent this month'**
  String hubMoney(String amount);

  /// Spaces
  ///
  /// In en, this message translates to:
  /// **'{time} today'**
  String hubFocus(String time);

  /// Spaces
  ///
  /// In en, this message translates to:
  /// **'Session running'**
  String get hubFocusRunning;

  /// Spaces
  ///
  /// In en, this message translates to:
  /// **'Written today'**
  String get hubJournalToday;

  /// Spaces
  ///
  /// In en, this message translates to:
  /// **'Nothing written today'**
  String get hubJournalOpen;

  /// Spaces
  ///
  /// In en, this message translates to:
  /// **'Week of {day}'**
  String hubReview(String day);

  /// Spaces
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String hubAchievements(String level);

  /// Since when there is something on the timeline
  ///
  /// In en, this message translates to:
  /// **'Since {date}'**
  String hubTimelineSince(String date);

  /// Spaces
  ///
  /// In en, this message translates to:
  /// **'Reports and growth'**
  String get hubStatistics;

  /// Spaces
  ///
  /// In en, this message translates to:
  /// **'Look, reminders, backup'**
  String get hubSettings;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get settingsName;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'How Vaelo greets you'**
  String get settingsNameHint;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get settingsNameNone;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// Setting: the dark theme uses real black
  ///
  /// In en, this message translates to:
  /// **'Pure black'**
  String get settingsPureBlack;

  /// Explains the pure black setting
  ///
  /// In en, this message translates to:
  /// **'Saves power on OLED screens'**
  String get settingsPureBlackDetail;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Reduce effects'**
  String get settingsReducedEffects;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Less blur and motion, smoother on older phones'**
  String get settingsReducedEffectsDetail;

  /// Settings: the message shown for a new level or badge
  ///
  /// In en, this message translates to:
  /// **'Celebrations'**
  String get settingsCelebrations;

  /// Settings: the message shown for a new level or badge
  ///
  /// In en, this message translates to:
  /// **'Shows a message for every new level and badge'**
  String get settingsCelebrationsDetail;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Language and region'**
  String get settingsRegion;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// The name of the language of this file, written in that language, such as English, Deutsch or Türkçe. Shown in the language picker.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settingsLanguageName;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Same as device'**
  String get settingsLanguageSystem;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get settingsCurrency;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Changes the symbol, amounts stay as they are'**
  String get settingsCurrencyDetail;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Organize'**
  String get settingsOrganize;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotifications;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get settingsNotificationsOn;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get settingsNotificationsOff;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Data and backup'**
  String get settingsData;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'About Vaelo'**
  String get settingsAbout;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get settingsMore;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Weeks begin on'**
  String get settingsFirstWeekday;

  /// Settings: when the day of the user begins and ends
  ///
  /// In en, this message translates to:
  /// **'My day'**
  String get settingsDayHours;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'The arc on Today runs from the first to the second time.'**
  String get settingsDayHoursDetail;

  /// Setting for what a swipe to the right over a task does
  ///
  /// In en, this message translates to:
  /// **'Swipe tasks right'**
  String get settingsSwipeRight;

  /// Setting for what a swipe to the left over a task does
  ///
  /// In en, this message translates to:
  /// **'Swipe tasks left'**
  String get settingsSwipeLeft;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'My day begins at'**
  String get settingsDayStart;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'My day ends at'**
  String get settingsDayEnd;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'App lock'**
  String get settingsLock;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Opens with your fingerprint, face or phone PIN'**
  String get settingsLockDetail;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Set up a screen lock for your phone first.'**
  String get settingsLockMissing;

  /// Settings: how long the app may be out of sight before it locks
  ///
  /// In en, this message translates to:
  /// **'Lock after'**
  String get settingsLockAfter;

  /// Setting: notifications come without the buttons that tick something off or put it off. Only shown while the app is locked
  ///
  /// In en, this message translates to:
  /// **'No buttons on reminders'**
  String get settingsHideButtons;

  /// Explains the setting that removes the buttons from notifications
  ///
  /// In en, this message translates to:
  /// **'Without opening the app, nobody can tick anything off or put it off.'**
  String get settingsHideButtonsDetail;

  /// Settings: how long the app may be out of sight before it locks
  ///
  /// In en, this message translates to:
  /// **'Immediately'**
  String get settingsLockAtOnce;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Hide in recent apps'**
  String get settingsHide;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Shows an empty card there. On Android 12 and older this also blocks screenshots.'**
  String get settingsHideDetail;

  /// Setting: notifications and widgets do not name the task, habit or event
  ///
  /// In en, this message translates to:
  /// **'Hide titles in reminders and widgets'**
  String get settingsHideTitles;

  /// Explains the setting that hides titles in notifications and widgets
  ///
  /// In en, this message translates to:
  /// **'They only say that something is due, not what.'**
  String get settingsHideTitlesDetail;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'How your data is protected'**
  String get settingsPromise;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifTitle;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Notifications are off'**
  String get notifBlockedTitle;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Android currently does not let Vaelo notify you.'**
  String get notifBlockedMessage;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get notifAllow;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Remind me about'**
  String get notifTopics;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get notifTopicTasks;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get notifTopicHabits;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get notifTopicEvents;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Subscription renewals'**
  String get notifTopicSubscriptions;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Focus sessions and breaks'**
  String get notifTopicFocus;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Budgets that run low'**
  String get notifTopicBudgets;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Goals and milestones'**
  String get notifTopicGoals;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Overview of the day'**
  String get notifSummary;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'What is planned, every day at this time'**
  String get notifSummaryDetail;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Snooze for'**
  String get notifSnooze;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'When you put a reminder off'**
  String get notifSnoozeDetail;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Time for all-day items'**
  String get notifAllDay;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Tasks and events without a time, and renewals'**
  String get notifAllDayDetail;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Exact timing'**
  String get notifExact;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Reminders ring to the minute'**
  String get notifExactOn;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Android may delay reminders by some minutes'**
  String get notifExactOff;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Every reminder is created on this device. Nothing is sent over the internet.'**
  String get notifLocal;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'Every day, unless you have already written'**
  String get notifJournalDetail;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'On the last day of the week'**
  String get notifReviewDetail;

  /// Notification settings
  ///
  /// In en, this message translates to:
  /// **'30 days after the last one'**
  String get notifBackupDetail;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Data and backup'**
  String get dataTitle;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get dataBackup;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Create backup'**
  String get dataBackupCreate;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Without a password, anyone who has the file can read it.'**
  String get dataBackupPlain;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Backup saved'**
  String get dataBackupSaved;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Restore backup'**
  String get dataRestore;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Replaces what is on this device'**
  String get dataRestoreDetail;

  /// Title of the sheet to choose which parts of a backup are restored
  ///
  /// In en, this message translates to:
  /// **'What should come back?'**
  String get dataRestoreParts;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Restore this backup?'**
  String get dataRestoreTitle;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Backup from {date} with {rows}. Everything currently in Vaelo is replaced.'**
  String dataRestoreMessage(String date, String rows);

  /// Asks before only some parts of a backup are restored. The parts are a list such as Tasks, Notes
  ///
  /// In en, this message translates to:
  /// **'What the backup from {date} has for these parts replaces what is there now: {parts}. Everything else stays as it is.'**
  String dataRestorePartsMessage(String date, String parts);

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 record} other{{count} records}}'**
  String dataRows(int count);

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get dataRestoreConfirm;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Backup restored'**
  String get dataRestored;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get dataExport;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'CSV files for spreadsheets'**
  String get dataExportDetail;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get dataExportTasks;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Habit records'**
  String get dataExportHabits;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Money entries'**
  String get dataExportMoney;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Focus sessions'**
  String get dataExportFocus;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'File saved'**
  String get dataExportSaved;

  /// Saving notes or the journal as a file
  ///
  /// In en, this message translates to:
  /// **'PDF or text files'**
  String get dataExportPages;

  /// Below the row that saves all notes as one file, if there are notes with photos
  ///
  /// In en, this message translates to:
  /// **'Without photos. A single note can be saved together with its photos.'**
  String get dataExportNotesPhotos;

  /// Saving notes or the journal as a file
  ///
  /// In en, this message translates to:
  /// **'Save as'**
  String get exportFormat;

  /// Saving notes or the journal as a file
  ///
  /// In en, this message translates to:
  /// **'PDF'**
  String get exportPdf;

  /// Saving notes or the journal as a file
  ///
  /// In en, this message translates to:
  /// **'Looks good on paper and on every screen'**
  String get exportPdfDetail;

  /// Saving notes or the journal as a file
  ///
  /// In en, this message translates to:
  /// **'Text file'**
  String get exportText;

  /// Saving notes or the journal as a file
  ///
  /// In en, this message translates to:
  /// **'Only the words, opens everywhere'**
  String get exportTextDetail;

  /// Saving notes or the journal as a file
  ///
  /// In en, this message translates to:
  /// **'There is nothing to save yet.'**
  String get exportNothing;

  /// Data settings: calendar files; .ics is the ending of the file
  ///
  /// In en, this message translates to:
  /// **'Export calendar'**
  String get calendarFileExport;

  /// Detail of the row that saves a calendar file
  ///
  /// In en, this message translates to:
  /// **'Events and open tasks for other calendar apps (.ics)'**
  String get calendarFileExportDetail;

  /// Data settings: calendar files; .ics is the ending of the file
  ///
  /// In en, this message translates to:
  /// **'Import calendar'**
  String get calendarFileImport;

  /// Detail of the row that reads a calendar file
  ///
  /// In en, this message translates to:
  /// **'Adds the events and tasks of an .ics file'**
  String get calendarFileImportDetail;

  /// Asks before events and tasks from a calendar file are added
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Add 1 entry?} other{Add {count} entries?}}'**
  String calendarFileTitle(int count);

  /// Explains that reading a calendar file changes nothing that is there
  ///
  /// In en, this message translates to:
  /// **'What is already in Vaelo stays as it is.'**
  String get calendarFileMessage;

  /// How many events and tasks of a calendar file Vaelo already has
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 entry is already there and is left out.} other{{count} entries are already there and are left out.}}'**
  String calendarFileKnown(int count);

  /// How many events and tasks of a calendar file lose their repetition
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 entry repeats in a way Vaelo does not know. Only its first date is added.} other{{count} entries repeat in a way Vaelo does not know. Only their first dates are added.}}'**
  String calendarFileSimplified(int count);

  /// Message after events and tasks from a calendar file were added
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 entry added} other{{count} entries added}}'**
  String calendarFileAdded(int count);

  /// Shown when everything in a calendar file is already there
  ///
  /// In en, this message translates to:
  /// **'There is nothing new in this file.'**
  String get calendarFileNone;

  /// Data settings: calendar files; .ics is the ending of the file
  ///
  /// In en, this message translates to:
  /// **'This file is not a calendar.'**
  String get calendarFileError;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get dataReset;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Delete all data'**
  String get dataResetAction;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Clears every task, note, entry and setting'**
  String get dataResetDetail;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Delete everything?'**
  String get dataResetTitle;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'All data in Vaelo is removed from this device for good. Create a backup first if you may need it.'**
  String get dataResetMessage;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Are you sure?'**
  String get dataResetAgainTitle;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'This is the last step. It cannot be undone.'**
  String get dataResetAgainMessage;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Delete all'**
  String get dataResetConfirm;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'This file is not a Vaelo backup.'**
  String get dataErrorNotJson;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'This backup comes from a newer version of Vaelo. Please update the app first.'**
  String get dataErrorNewer;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'This backup is damaged. Your current data was not changed.'**
  String get dataErrorCorrupted;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'The file could not be saved.'**
  String get dataErrorSave;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'The file could not be read.'**
  String get dataErrorRead;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'That password does not open this backup.'**
  String get dataErrorPassword;

  /// Shown when a file is larger than anything Vaelo writes itself
  ///
  /// In en, this message translates to:
  /// **'This file is too large for Vaelo.'**
  String get dataErrorTooLarge;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordField;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Repeat password'**
  String get passwordRepeat;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get passwordShow;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get passwordHide;

  /// Data and backup: count is always 8
  ///
  /// In en, this message translates to:
  /// **'Use at least {count} characters'**
  String passwordShort(int count);

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'The two passwords are different'**
  String get passwordDiffers;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Save with password'**
  String get dataBackupWithPassword;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Save without password'**
  String get dataBackupWithout;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'The backup only opens with this password. Nobody can recover it, so keep it somewhere safe.'**
  String get dataBackupPasswordNote;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'No backup yet'**
  String get dataBackupNone;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Last backup: {date}'**
  String dataBackupLast(String date);

  /// Data settings: automatic backup
  ///
  /// In en, this message translates to:
  /// **'Automatic backup'**
  String get autoBackup;

  /// Data settings: automatic backup
  ///
  /// In en, this message translates to:
  /// **'Saves a copy every day in a folder you choose'**
  String get autoBackupOff;

  /// Data settings: automatic backup
  ///
  /// In en, this message translates to:
  /// **'Every day in “{folder}”. Copies of the last days, weeks and months are kept.'**
  String autoBackupOn(String folder);

  /// Data settings: automatic backup
  ///
  /// In en, this message translates to:
  /// **'The last copy could not be saved'**
  String get autoBackupFailed;

  /// Data settings: automatic backup
  ///
  /// In en, this message translates to:
  /// **'Save a copy now'**
  String get autoBackupNow;

  /// Data settings: automatic backup
  ///
  /// In en, this message translates to:
  /// **'Change folder or password'**
  String get autoBackupChange;

  /// Data settings: automatic backup
  ///
  /// In en, this message translates to:
  /// **'Turn off'**
  String get autoBackupStop;

  /// Data settings: automatic backup
  ///
  /// In en, this message translates to:
  /// **'Automatic backup is on'**
  String get autoBackupStarted;

  /// Data settings: automatic backup
  ///
  /// In en, this message translates to:
  /// **'Vaelo cannot save anything in this folder. Please choose another one.'**
  String get autoBackupFolderError;

  /// Data settings: automatic backup
  ///
  /// In en, this message translates to:
  /// **'The automatic backup could not be saved. Please check the folder.'**
  String get autoBackupToast;

  /// Data settings: automatic backup
  ///
  /// In en, this message translates to:
  /// **'The automatic backup has stopped. Please set it up again.'**
  String get autoBackupLost;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'This backup has a password'**
  String get dataPasswordTitle;

  /// Data and backup: button
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get dataPasswordOpen;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'You can undo this for {days} days.'**
  String dataRestoreUndoNote(int days);

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Undo the last restore'**
  String get dataUndoRestore;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Restored: {day}'**
  String dataUndoRestoreDetail(String day);

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'What was in Vaelo before the restore comes back and replaces what is there now.'**
  String get dataUndoRestoreMessage;

  /// Data settings: data that could not be opened and was put aside
  ///
  /// In en, this message translates to:
  /// **'Data that could not be opened'**
  String get vaultAside;

  /// Data settings: data that could not be opened and was put aside
  ///
  /// In en, this message translates to:
  /// **'Put aside: {day}. Tap to try again.'**
  String vaultAsideDetail(String day);

  /// Data settings: data that could not be opened and was put aside
  ///
  /// In en, this message translates to:
  /// **'Bring this data back?'**
  String get vaultAsideTitle;

  /// Data settings: data that could not be opened and was put aside
  ///
  /// In en, this message translates to:
  /// **'It replaces everything currently in Vaelo.'**
  String get vaultAsideMessage;

  /// Data settings: data that could not be opened and was put aside
  ///
  /// In en, this message translates to:
  /// **'This data still cannot be opened.'**
  String get vaultAsideFailed;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Delete sample data'**
  String get dataSamples;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'What you added or edited yourself stays'**
  String get dataSamplesDetail;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Delete the sample data?'**
  String get dataSamplesTitle;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Every sample you have not edited is deleted for good, with the XP and badges it earned. Your own things stay.'**
  String get dataSamplesMessage;

  /// Data and backup
  ///
  /// In en, this message translates to:
  /// **'Sample data deleted'**
  String get dataSamplesDone;

  /// Search
  ///
  /// In en, this message translates to:
  /// **'Search everything'**
  String get searchHint;

  /// Search
  ///
  /// In en, this message translates to:
  /// **'What are you looking for?'**
  String get searchIdleTitle;

  /// Search
  ///
  /// In en, this message translates to:
  /// **'Tasks, habits, goals, notes, events, money and journal in one place.'**
  String get searchIdleMessage;

  /// Search
  ///
  /// In en, this message translates to:
  /// **'Try a different or shorter word.'**
  String get searchNothingMessage;

  /// Header of what was searched for before
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get searchRecent;

  /// Forgets all recent searches
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get searchForget;

  /// Widget on the home screen
  ///
  /// In en, this message translates to:
  /// **'Everything done for today'**
  String get widgetAllDone;

  /// Widget on the home screen
  ///
  /// In en, this message translates to:
  /// **'Nothing planned'**
  String get widgetFree;

  /// Widget on the home screen
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 thing to do} other{{count} things to do}}'**
  String widgetOpenCount(int count);

  /// Widget on the home screen
  ///
  /// In en, this message translates to:
  /// **'Open Vaelo to see your day'**
  String get widgetStale;

  /// App lock
  ///
  /// In en, this message translates to:
  /// **'Vaelo is locked'**
  String get lockTitle;

  /// App lock
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get lockOpen;

  /// App lock: title of the fingerprint window
  ///
  /// In en, this message translates to:
  /// **'Unlock Vaelo'**
  String get lockReason;

  /// App lock
  ///
  /// In en, this message translates to:
  /// **'The app lock is off because this phone has no screen lock any more.'**
  String get lockGone;

  /// Recently deleted
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get trashToast;

  /// Recently deleted
  ///
  /// In en, this message translates to:
  /// **'Restored'**
  String get trashRestored;

  /// Recently deleted
  ///
  /// In en, this message translates to:
  /// **'Recently deleted'**
  String get trashTitle;

  /// Recently deleted
  ///
  /// In en, this message translates to:
  /// **'You can bring it back for {days} days under Data and backup.'**
  String trashNote(int days);

  /// Recently deleted
  ///
  /// In en, this message translates to:
  /// **'There is already an entry for this day. Delete that one first.'**
  String get trashDayTaken;

  /// Recently deleted: a single date cannot come back without its series
  ///
  /// In en, this message translates to:
  /// **'The event this date belongs to is gone. Bring that one back first.'**
  String get trashEventGone;

  /// Recently deleted: button that deletes everything in it for good
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get trashEmptyAction;

  /// Recently deleted
  ///
  /// In en, this message translates to:
  /// **'Nothing here'**
  String get trashEmptyTitle;

  /// Recently deleted
  ///
  /// In en, this message translates to:
  /// **'What you delete stays here for {days} days before it is gone for good.'**
  String trashEmptyMessage(int days);

  /// Recently deleted
  ///
  /// In en, this message translates to:
  /// **'Deleted {day}'**
  String trashDeletedOn(String day);

  /// Column titles in exported files
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get csvDate;

  /// Column titles in exported files
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get csvTitle;

  /// Column titles in exported files
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get csvDone;

  /// Column titles in exported files
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get csvDue;

  /// Column titles in exported files
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get csvPriority;

  /// Column titles in exported files
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get csvCategory;

  /// Column titles in exported files
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get csvTags;

  /// Column titles in exported files
  ///
  /// In en, this message translates to:
  /// **'Habit'**
  String get csvHabit;

  /// Column titles in exported files
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get csvCount;

  /// Column titles in exported files
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get csvTarget;

  /// Column of an exported table: how far a goal is, from 0 to 100
  ///
  /// In en, this message translates to:
  /// **'Progress in percent'**
  String get csvProgress;

  /// Column of an exported table: how a day went, from 1 to 10
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get csvRating;

  /// Column of an exported table: what was written freely in the journal
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get csvText;

  /// Column titles in exported files
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get csvType;

  /// Column titles in exported files
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get csvAmount;

  /// Column titles in exported files
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get csvCurrency;

  /// Column titles in exported files
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get csvDescription;

  /// Column titles in exported files
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get csvStart;

  /// Column titles in exported files
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get csvEnd;

  /// Column titles in exported files
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get csvMinutes;

  /// Column titles in exported files
  ///
  /// In en, this message translates to:
  /// **'Task'**
  String get csvTask;

  /// Column titles in exported files
  ///
  /// In en, this message translates to:
  /// **'yes'**
  String get csvYes;

  /// Column titles in exported files
  ///
  /// In en, this message translates to:
  /// **'no'**
  String get csvNo;

  /// About
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutTitle;

  /// About
  ///
  /// In en, this message translates to:
  /// **'Your day, in the right light.'**
  String get aboutTagline;

  /// About
  ///
  /// In en, this message translates to:
  /// **'Version {version} ({build})'**
  String aboutVersion(String version, String build);

  /// About
  ///
  /// In en, this message translates to:
  /// **'Vaelo brings tasks, habits, goals, notes, money and focus together in one calm place. It works without an account and without the internet.'**
  String get aboutDescription;

  /// About
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get aboutPrivacy;

  /// About
  ///
  /// In en, this message translates to:
  /// **'Open source licenses'**
  String get aboutLicenses;

  /// Title of the page with errors that happened in the app, and of the row that opens it
  ///
  /// In en, this message translates to:
  /// **'Error list'**
  String get errorsTitle;

  /// Explains the list of errors
  ///
  /// In en, this message translates to:
  /// **'This list stays on your phone. It only names the place in the app where something went wrong and holds nothing you wrote. If you report a problem, you can save it and send it along.'**
  String get errorsNote;

  /// Title when no error happened
  ///
  /// In en, this message translates to:
  /// **'No errors'**
  String get errorsEmptyTitle;

  /// Message when no error happened
  ///
  /// In en, this message translates to:
  /// **'If something goes wrong, it is written down here.'**
  String get errorsEmptyMessage;

  /// Button that empties the list of errors
  ///
  /// In en, this message translates to:
  /// **'Clear list'**
  String get errorsClear;

  /// About
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 license} other{{count} licenses}}'**
  String aboutLicensesCount(int count);

  /// About
  ///
  /// In en, this message translates to:
  /// **'Free and open source under the MIT License'**
  String get aboutSource;

  /// Credits
  ///
  /// In en, this message translates to:
  /// **'Credits'**
  String get creditsTitle;

  /// Credits
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get creditsRole;

  /// Credits
  ///
  /// In en, this message translates to:
  /// **'Vaelo was designed and developed by {name}.'**
  String creditsText(String name);

  /// Credits
  ///
  /// In en, this message translates to:
  /// **'Open GitHub profile'**
  String get creditsOpen;

  /// Credits
  ///
  /// In en, this message translates to:
  /// **'No app could open the link.'**
  String get creditsFailed;

  /// Privacy
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacyTitle;

  /// Privacy
  ///
  /// In en, this message translates to:
  /// **'Vaelo is built so that your life stays yours.'**
  String get privacyIntro;

  /// Privacy
  ///
  /// In en, this message translates to:
  /// **'Everything stays here'**
  String get privacyLocalTitle;

  /// Privacy
  ///
  /// In en, this message translates to:
  /// **'Your data is stored only on this device. There is no account, no server and no cloud.'**
  String get privacyLocal;

  /// Privacy
  ///
  /// In en, this message translates to:
  /// **'Encrypted at rest'**
  String get privacyEncryptedTitle;

  /// Privacy
  ///
  /// In en, this message translates to:
  /// **'The database is encrypted with a random key that the Android Keystore protects.'**
  String get privacyEncrypted;

  /// Privacy
  ///
  /// In en, this message translates to:
  /// **'No internet permission'**
  String get privacyOfflineTitle;

  /// Privacy
  ///
  /// In en, this message translates to:
  /// **'Vaelo cannot go online. No analytics, no ads, no tracking.'**
  String get privacyOffline;

  /// Privacy
  ///
  /// In en, this message translates to:
  /// **'Local reminders'**
  String get privacyRemindersTitle;

  /// Privacy
  ///
  /// In en, this message translates to:
  /// **'Notifications are created on your device and hide their content on the lock screen if you set Android to do so. For reminders and the widget, the titles to show are also kept outside the encrypted database, in a folder that other apps cannot read.'**
  String get privacyReminders;

  /// Privacy
  ///
  /// In en, this message translates to:
  /// **'You decide about copies'**
  String get privacyBackupTitle;

  /// Privacy
  ///
  /// In en, this message translates to:
  /// **'Data leaves Vaelo only when you create a backup, choose a folder for automatic backups, or save something as a file. Android\'s automatic cloud backup is switched off for this app.'**
  String get privacyBackup;

  /// First start
  ///
  /// In en, this message translates to:
  /// **'Welcome to Vaelo'**
  String get welcomeTitle;

  /// First start
  ///
  /// In en, this message translates to:
  /// **'Tasks, habits, goals, notes, money and focus. One calm place, entirely on your phone.'**
  String get welcomeMessage;

  /// First start
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get welcomeStart;

  /// First start
  ///
  /// In en, this message translates to:
  /// **'Works without internet or account'**
  String get welcomePointOffline;

  /// First start
  ///
  /// In en, this message translates to:
  /// **'Encrypted and only on this device'**
  String get welcomePointPrivate;

  /// First start
  ///
  /// In en, this message translates to:
  /// **'Everything connected in one view'**
  String get welcomePointTogether;

  /// First start
  ///
  /// In en, this message translates to:
  /// **'Make it yours'**
  String get setupTitle;

  /// First start
  ///
  /// In en, this message translates to:
  /// **'What should Vaelo call you?'**
  String get setupName;

  /// First start
  ///
  /// In en, this message translates to:
  /// **'Your name (optional)'**
  String get setupNameHint;

  /// First start
  ///
  /// In en, this message translates to:
  /// **'Which light do you prefer?'**
  String get setupTheme;

  /// First start
  ///
  /// In en, this message translates to:
  /// **'Your currency'**
  String get setupCurrency;

  /// First start
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get setupContinue;

  /// First start
  ///
  /// In en, this message translates to:
  /// **'Ready when you are'**
  String get readyTitle;

  /// First start
  ///
  /// In en, this message translates to:
  /// **'Begin with a clean page, or look around with sample data first.'**
  String get readyMessage;

  /// First start
  ///
  /// In en, this message translates to:
  /// **'Start fresh'**
  String get readyFresh;

  /// First start
  ///
  /// In en, this message translates to:
  /// **'Explore with sample data'**
  String get readySample;

  /// First start
  ///
  /// In en, this message translates to:
  /// **'You can delete the sample data any time under Settings, Data and backup.'**
  String get readySampleNote;

  /// Welcome: button for people who already have a backup
  ///
  /// In en, this message translates to:
  /// **'I have a backup'**
  String get readyRestore;

  /// First start
  ///
  /// In en, this message translates to:
  /// **'Preparing your day…'**
  String get readyLoading;

  /// Sample data: habits
  ///
  /// In en, this message translates to:
  /// **'Morning walk'**
  String get sampleHabitWalk;

  /// Sample data: habits
  ///
  /// In en, this message translates to:
  /// **'Read 20 pages'**
  String get sampleHabitRead;

  /// Sample data: habits
  ///
  /// In en, this message translates to:
  /// **'Drink water'**
  String get sampleHabitWater;

  /// Sample data: habits
  ///
  /// In en, this message translates to:
  /// **'Strength training'**
  String get sampleHabitStrength;

  /// Sample data: habits
  ///
  /// In en, this message translates to:
  /// **'Meditate'**
  String get sampleHabitMeditate;

  /// Sample data: habits
  ///
  /// In en, this message translates to:
  /// **'Plan tomorrow'**
  String get sampleHabitPlan;

  /// Sample data: goals
  ///
  /// In en, this message translates to:
  /// **'Run 10 kilometers'**
  String get sampleGoalRun;

  /// Sample data: goals
  ///
  /// In en, this message translates to:
  /// **'Build up slowly, two easy runs and one long run a week.'**
  String get sampleGoalRunInfo;

  /// Sample data: goals
  ///
  /// In en, this message translates to:
  /// **'km'**
  String get sampleGoalRunUnit;

  /// Sample data: goals
  ///
  /// In en, this message translates to:
  /// **'Launch my portfolio'**
  String get sampleGoalPortfolio;

  /// Sample data: goals
  ///
  /// In en, this message translates to:
  /// **'A small site with five projects I am proud of.'**
  String get sampleGoalPortfolioInfo;

  /// Sample data: goals
  ///
  /// In en, this message translates to:
  /// **'Choose five projects'**
  String get sampleGoalPortfolioStep1;

  /// Sample data: goals
  ///
  /// In en, this message translates to:
  /// **'Write the case studies'**
  String get sampleGoalPortfolioStep2;

  /// Sample data: goals
  ///
  /// In en, this message translates to:
  /// **'Design the home page'**
  String get sampleGoalPortfolioStep3;

  /// Sample data: goals
  ///
  /// In en, this message translates to:
  /// **'Build and test on mobile'**
  String get sampleGoalPortfolioStep4;

  /// Sample data: goals
  ///
  /// In en, this message translates to:
  /// **'Publish and share'**
  String get sampleGoalPortfolioStep5;

  /// Sample data: goals
  ///
  /// In en, this message translates to:
  /// **'Save for Japan'**
  String get sampleGoalTrip;

  /// Sample data: goals
  ///
  /// In en, this message translates to:
  /// **'Two weeks in spring: Tokyo, Kyoto and the coast.'**
  String get sampleGoalTripInfo;

  /// Sample data: goals
  ///
  /// In en, this message translates to:
  /// **'Finish the photography course'**
  String get sampleGoalPhoto;

  /// Sample data: goals
  ///
  /// In en, this message translates to:
  /// **'Light and composition'**
  String get sampleGoalPhotoStep1;

  /// Sample data: goals
  ///
  /// In en, this message translates to:
  /// **'Street photography'**
  String get sampleGoalPhotoStep2;

  /// Sample data: goals
  ///
  /// In en, this message translates to:
  /// **'Final project'**
  String get sampleGoalPhotoStep3;

  /// Sample data: tasks for today and the days around it
  ///
  /// In en, this message translates to:
  /// **'Finish the quarterly presentation'**
  String get sampleTaskSlides;

  /// Sample data: tasks for today and the days around it
  ///
  /// In en, this message translates to:
  /// **'Keep it to ten slides. Lead with the customer story.'**
  String get sampleTaskSlidesInfo;

  /// Sample data: tasks for today and the days around it
  ///
  /// In en, this message translates to:
  /// **'Update the numbers'**
  String get sampleTaskSlidesStep1;

  /// Sample data: tasks for today and the days around it
  ///
  /// In en, this message translates to:
  /// **'Simplify the charts'**
  String get sampleTaskSlidesStep2;

  /// Sample data: tasks for today and the days around it
  ///
  /// In en, this message translates to:
  /// **'Rehearse once out loud'**
  String get sampleTaskSlidesStep3;

  /// Sample data: tasks for today and the days around it
  ///
  /// In en, this message translates to:
  /// **'Answer three important emails'**
  String get sampleTaskInbox;

  /// Sample data: tasks for today and the days around it
  ///
  /// In en, this message translates to:
  /// **'Team check-in'**
  String get sampleTaskStandup;

  /// Sample data: tasks for today and the days around it
  ///
  /// In en, this message translates to:
  /// **'Write the second case study'**
  String get sampleTaskCase;

  /// Sample data: tasks for today and the days around it
  ///
  /// In en, this message translates to:
  /// **'Buy groceries for the week'**
  String get sampleTaskGroceries;

  /// Sample data: tasks for today and the days around it
  ///
  /// In en, this message translates to:
  /// **'Water the plants'**
  String get sampleTaskPlants;

  /// Sample data: tasks for today and the days around it
  ///
  /// In en, this message translates to:
  /// **'Call grandma'**
  String get sampleTaskCall;

  /// Sample data: tasks for today and the days around it
  ///
  /// In en, this message translates to:
  /// **'Book the car inspection'**
  String get sampleTaskDentist;

  /// Sample data: tasks for today and the days around it
  ///
  /// In en, this message translates to:
  /// **'Send the invoice'**
  String get sampleTaskBill;

  /// Sample data: tasks for today and the days around it
  ///
  /// In en, this message translates to:
  /// **'Sketch the portfolio home page'**
  String get sampleTaskHero;

  /// Sample data: tasks for today and the days around it
  ///
  /// In en, this message translates to:
  /// **'Get new running shoes'**
  String get sampleTaskShoes;

  /// Sample data: tasks for today and the days around it
  ///
  /// In en, this message translates to:
  /// **'Compare hotels in Kyoto'**
  String get sampleTaskHotel;

  /// Sample data: tasks for today and the days around it
  ///
  /// In en, this message translates to:
  /// **'Review the team report'**
  String get sampleTaskReport;

  /// Sample data: tasks for today and the days around it
  ///
  /// In en, this message translates to:
  /// **'Renew my passport'**
  String get sampleTaskPassport;

  /// Sample data: finished tasks
  ///
  /// In en, this message translates to:
  /// **'Prepare the meeting agenda'**
  String get samplePast1;

  /// Sample data: finished tasks
  ///
  /// In en, this message translates to:
  /// **'Clean up the desktop'**
  String get samplePast2;

  /// Sample data: finished tasks
  ///
  /// In en, this message translates to:
  /// **'Pay the electricity bill'**
  String get samplePast3;

  /// Sample data: finished tasks
  ///
  /// In en, this message translates to:
  /// **'Outline the blog post'**
  String get samplePast4;

  /// Sample data: finished tasks
  ///
  /// In en, this message translates to:
  /// **'Fix the kitchen lamp'**
  String get samplePast5;

  /// Sample data: finished tasks
  ///
  /// In en, this message translates to:
  /// **'Back up the photos'**
  String get samplePast6;

  /// Sample data: finished tasks
  ///
  /// In en, this message translates to:
  /// **'Send feedback to the design team'**
  String get samplePast7;

  /// Sample data: finished tasks
  ///
  /// In en, this message translates to:
  /// **'Pick up the parcel'**
  String get samplePast8;

  /// Sample data: finished tasks
  ///
  /// In en, this message translates to:
  /// **'Plan the weekend trip'**
  String get samplePast9;

  /// Sample data: finished tasks
  ///
  /// In en, this message translates to:
  /// **'Update the project timeline'**
  String get samplePast10;

  /// Sample data: finished tasks
  ///
  /// In en, this message translates to:
  /// **'Tidy the workspace'**
  String get samplePast11;

  /// Sample data: finished tasks
  ///
  /// In en, this message translates to:
  /// **'Learn ten new words'**
  String get samplePast12;

  /// Sample data: finished tasks
  ///
  /// In en, this message translates to:
  /// **'Prepare lunch for tomorrow'**
  String get samplePast13;

  /// Sample data: finished tasks
  ///
  /// In en, this message translates to:
  /// **'Write the release notes'**
  String get samplePast14;

  /// Sample data: finished tasks
  ///
  /// In en, this message translates to:
  /// **'Return the library books'**
  String get samplePast15;

  /// Sample data: finished tasks
  ///
  /// In en, this message translates to:
  /// **'Stretch for ten minutes'**
  String get samplePast16;

  /// Sample data: finished tasks
  ///
  /// In en, this message translates to:
  /// **'deep work'**
  String get sampleTagDeep;

  /// Sample data: finished tasks
  ///
  /// In en, this message translates to:
  /// **'quick'**
  String get sampleTagQuick;

  /// Sample data: finished tasks
  ///
  /// In en, this message translates to:
  /// **'travel'**
  String get sampleTagTravel;

  /// Sample data: finished tasks
  ///
  /// In en, this message translates to:
  /// **'kitchen'**
  String get sampleTagKitchen;

  /// Sample data: notes
  ///
  /// In en, this message translates to:
  /// **'Kyoto in four days'**
  String get sampleNoteKyotoTitle;

  /// Sample data: notes
  ///
  /// In en, this message translates to:
  /// **'Start early\n• Fushimi Inari before eight\n• Tea in Uji on day two\n• Leave one afternoon without a plan\nThe quiet streets behind the temples are the best part.'**
  String get sampleNoteKyoto;

  /// Sample data: notes
  ///
  /// In en, this message translates to:
  /// **'Portfolio ideas'**
  String get sampleNoteIdeasTitle;

  /// Sample data: notes
  ///
  /// In en, this message translates to:
  /// **'Show the process, not only the result.\nOne page per project, one sentence that explains why it mattered.'**
  String get sampleNoteIdeas;

  /// Sample data: notes
  ///
  /// In en, this message translates to:
  /// **'Weekend market'**
  String get sampleNoteMarketTitle;

  /// Sample data: notes
  ///
  /// In en, this message translates to:
  /// **'Tomatoes'**
  String get sampleNoteMarket1;

  /// Sample data: notes
  ///
  /// In en, this message translates to:
  /// **'Fresh basil'**
  String get sampleNoteMarket2;

  /// Sample data: notes
  ///
  /// In en, this message translates to:
  /// **'Sourdough bread'**
  String get sampleNoteMarket3;

  /// Sample data: notes
  ///
  /// In en, this message translates to:
  /// **'Olives'**
  String get sampleNoteMarket4;

  /// Sample data: notes
  ///
  /// In en, this message translates to:
  /// **'Lemon pasta'**
  String get sampleNotePastaTitle;

  /// Sample data: notes
  ///
  /// In en, this message translates to:
  /// **'Zest first, juice last. Save a cup of the pasta water and finish everything in the pan.'**
  String get sampleNotePasta;

  /// Sample data: notes
  ///
  /// In en, this message translates to:
  /// **'Books to read'**
  String get sampleNoteBooksTitle;

  /// Sample data: notes
  ///
  /// In en, this message translates to:
  /// **'A novel set by the sea'**
  String get sampleNoteBooks1;

  /// Sample data: notes
  ///
  /// In en, this message translates to:
  /// **'Something about architecture'**
  String get sampleNoteBooks2;

  /// Sample data: notes
  ///
  /// In en, this message translates to:
  /// **'Essays for the train'**
  String get sampleNoteBooks3;

  /// Sample data: notes
  ///
  /// In en, this message translates to:
  /// **'Team workshop'**
  String get sampleNoteMeetingTitle;

  /// Sample data: notes
  ///
  /// In en, this message translates to:
  /// **'Decisions\n• Ship the new onboarding first\n• Test with five people before the end of the month'**
  String get sampleNoteMeeting;

  /// Sample data: notes
  ///
  /// In en, this message translates to:
  /// **'Worth remembering'**
  String get sampleNoteQuoteTitle;

  /// Sample data: notes
  ///
  /// In en, this message translates to:
  /// **'Clarity comes from doing, not from thinking about doing.'**
  String get sampleNoteQuote;

  /// Sample data: money
  ///
  /// In en, this message translates to:
  /// **'Salary'**
  String get sampleMoneySalary;

  /// Sample data: money
  ///
  /// In en, this message translates to:
  /// **'Logo design'**
  String get sampleMoneyFreelance;

  /// Sample data: money
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get sampleMoneyRent;

  /// Sample data: money
  ///
  /// In en, this message translates to:
  /// **'Farmers market'**
  String get sampleMoneyMarket;

  /// Sample data: money
  ///
  /// In en, this message translates to:
  /// **'Supermarket'**
  String get sampleMoneySupermarket;

  /// Sample data: money
  ///
  /// In en, this message translates to:
  /// **'Train ticket'**
  String get sampleMoneyTrain;

  /// Sample data: money
  ///
  /// In en, this message translates to:
  /// **'Fuel'**
  String get sampleMoneyFuel;

  /// Sample data: money
  ///
  /// In en, this message translates to:
  /// **'Coffee with a friend'**
  String get sampleMoneyCoffee;

  /// Sample data: money
  ///
  /// In en, this message translates to:
  /// **'Dinner out'**
  String get sampleMoneyDinner;

  /// Sample data: money
  ///
  /// In en, this message translates to:
  /// **'Lunch at the corner place'**
  String get sampleMoneyLunch;

  /// Sample data: money
  ///
  /// In en, this message translates to:
  /// **'Cinema'**
  String get sampleMoneyCinema;

  /// Sample data: money
  ///
  /// In en, this message translates to:
  /// **'Bookshop'**
  String get sampleMoneyBooks;

  /// Sample data: money
  ///
  /// In en, this message translates to:
  /// **'Pharmacy'**
  String get sampleMoneyPharmacy;

  /// Sample data: money
  ///
  /// In en, this message translates to:
  /// **'Winter jacket'**
  String get sampleMoneyShoes;

  /// Sample data: money
  ///
  /// In en, this message translates to:
  /// **'Music streaming'**
  String get sampleSubMusic;

  /// Sample data: money
  ///
  /// In en, this message translates to:
  /// **'Cloud storage'**
  String get sampleSubCloud;

  /// Sample data: money
  ///
  /// In en, this message translates to:
  /// **'Climbing gym'**
  String get sampleSubGym;

  /// Sample data: money
  ///
  /// In en, this message translates to:
  /// **'Design magazine'**
  String get sampleSubMagazine;

  /// Sample data: name of a bank account
  ///
  /// In en, this message translates to:
  /// **'Checking account'**
  String get sampleAccountBank;

  /// Sample data: name of the account for cash
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get sampleAccountCash;

  /// Sample data: name of a savings account
  ///
  /// In en, this message translates to:
  /// **'Savings'**
  String get sampleAccountSavings;

  /// Sample data: events
  ///
  /// In en, this message translates to:
  /// **'Dinner with Maya'**
  String get sampleEventDinner;

  /// Sample data: events
  ///
  /// In en, this message translates to:
  /// **'Little Garden'**
  String get sampleEventDinnerPlace;

  /// Sample data: events
  ///
  /// In en, this message translates to:
  /// **'Team workshop'**
  String get sampleEventWorkshop;

  /// Sample data: events
  ///
  /// In en, this message translates to:
  /// **'Room 4'**
  String get sampleEventWorkshopPlace;

  /// Sample data: events
  ///
  /// In en, this message translates to:
  /// **'Dentist'**
  String get sampleEventDentist;

  /// Sample data: events
  ///
  /// In en, this message translates to:
  /// **'Weekend in the mountains'**
  String get sampleEventTrip;

  /// Sample data: events
  ///
  /// In en, this message translates to:
  /// **'Open air concert'**
  String get sampleEventConcert;

  /// Sample data: journal
  ///
  /// In en, this message translates to:
  /// **'Coffee in the sun before anyone else was awake.'**
  String get sampleDay1;

  /// Sample data: journal
  ///
  /// In en, this message translates to:
  /// **'The presentation went better than expected.'**
  String get sampleDay2;

  /// Sample data: journal
  ///
  /// In en, this message translates to:
  /// **'A long call with an old friend.'**
  String get sampleDay3;

  /// Sample data: journal
  ///
  /// In en, this message translates to:
  /// **'Found the bug that had bothered us for a week.'**
  String get sampleDay4;

  /// Sample data: journal
  ///
  /// In en, this message translates to:
  /// **'Cooked something new, and it worked.'**
  String get sampleDay5;

  /// Sample data: journal
  ///
  /// In en, this message translates to:
  /// **'Ran further than ever before.'**
  String get sampleDay6;

  /// Sample data: journal
  ///
  /// In en, this message translates to:
  /// **'An evening without any screens.'**
  String get sampleDay7;

  /// Sample data: journal
  ///
  /// In en, this message translates to:
  /// **'Someone thanked me for a small thing I had forgotten.'**
  String get sampleDay8;

  /// Sample data: journal
  ///
  /// In en, this message translates to:
  /// **'The first page of a very good book.'**
  String get sampleDay9;

  /// Sample data: journal
  ///
  /// In en, this message translates to:
  /// **'Rain on the window and nowhere to be.'**
  String get sampleDay10;

  /// Sample data: journal
  ///
  /// In en, this message translates to:
  /// **'Calm day. I noticed that I work better when the phone is in another room.'**
  String get sampleReflection1;

  /// Sample data: journal
  ///
  /// In en, this message translates to:
  /// **'Too many meetings, but the walk home put things back in place.'**
  String get sampleReflection2;

  /// Sample data: journal
  ///
  /// In en, this message translates to:
  /// **'I want to keep the mornings slow. They decide how the rest goes.'**
  String get sampleReflection3;

  /// Sample data: journal
  ///
  /// In en, this message translates to:
  /// **'That there was enough time today.'**
  String get sampleAnswer1;

  /// Sample data: journal
  ///
  /// In en, this message translates to:
  /// **'Starting is most of the work.'**
  String get sampleAnswer2;

  /// Sample data: weekly review
  ///
  /// In en, this message translates to:
  /// **'Kept the walking streak and finished the presentation.'**
  String get sampleWin1;

  /// Sample data: weekly review
  ///
  /// In en, this message translates to:
  /// **'Three evenings of real focus on the portfolio.'**
  String get sampleWin2;

  /// Sample data: weekly review
  ///
  /// In en, this message translates to:
  /// **'Plan fewer things on Mondays.'**
  String get sampleLesson1;

  /// Sample data: weekly review
  ///
  /// In en, this message translates to:
  /// **'Focus in the morning, meetings in the afternoon.'**
  String get sampleLesson2;

  /// Sample data: weekly review
  ///
  /// In en, this message translates to:
  /// **'Finish the second case study'**
  String get sampleIntention1;

  /// Sample data: weekly review
  ///
  /// In en, this message translates to:
  /// **'Two runs and one long walk'**
  String get sampleIntention2;

  /// Sample data: weekly review
  ///
  /// In en, this message translates to:
  /// **'One evening offline'**
  String get sampleIntention3;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bg',
    'cs',
    'da',
    'de',
    'el',
    'en',
    'es',
    'fi',
    'fr',
    'hi',
    'hr',
    'hu',
    'id',
    'it',
    'ja',
    'ko',
    'nl',
    'no',
    'pl',
    'pt',
    'ro',
    'ru',
    'sk',
    'sv',
    'tr',
    'uk',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bg':
      return AppLocalizationsBg();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'nl':
      return AppLocalizationsNl();
    case 'no':
      return AppLocalizationsNo();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sk':
      return AppLocalizationsSk();
    case 'sv':
      return AppLocalizationsSv();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'vi':
      return AppLocalizationsVi();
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
