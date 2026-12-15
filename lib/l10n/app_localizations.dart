import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_uz.dart';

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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
    Locale('en'),
    Locale('ru'),
    Locale('uz'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'NAFEES'**
  String get appTitle;

  /// No description provided for @brandTagline.
  ///
  /// In en, this message translates to:
  /// **'THE ART OF CONNECTION'**
  String get brandTagline;

  /// No description provided for @philosophyTagline.
  ///
  /// In en, this message translates to:
  /// **'LEARN · DISCOVER · CONNECT'**
  String get philosophyTagline;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navDiscover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get navDiscover;

  /// No description provided for @navLearn.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get navLearn;

  /// No description provided for @navCouple.
  ///
  /// In en, this message translates to:
  /// **'Couple'**
  String get navCouple;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @closeLabel.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeLabel;

  /// No description provided for @notificationsLabel.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsLabel;

  /// No description provided for @profileLabel.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileLabel;

  /// No description provided for @bookmarkAddLabel.
  ///
  /// In en, this message translates to:
  /// **'Bookmark'**
  String get bookmarkAddLabel;

  /// No description provided for @bookmarkRemoveLabel.
  ///
  /// In en, this message translates to:
  /// **'Remove bookmark'**
  String get bookmarkRemoveLabel;

  /// No description provided for @heroEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Your personal wellness space'**
  String get heroEyebrow;

  /// No description provided for @heroHeadlineLead.
  ///
  /// In en, this message translates to:
  /// **'Discover the beauty of '**
  String get heroHeadlineLead;

  /// No description provided for @heroHeadlineEmphasis.
  ///
  /// In en, this message translates to:
  /// **'connection.'**
  String get heroHeadlineEmphasis;

  /// No description provided for @heroBody.
  ///
  /// In en, this message translates to:
  /// **'Explore new experiences, deepen understanding, and create meaningful moments together.'**
  String get heroBody;

  /// No description provided for @heroCta.
  ///
  /// In en, this message translates to:
  /// **'Today\'s experience'**
  String get heroCta;

  /// No description provided for @insightEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Today\'s insight'**
  String get insightEyebrow;

  /// No description provided for @insightTitle.
  ///
  /// In en, this message translates to:
  /// **'Understanding creates deeper connection.'**
  String get insightTitle;

  /// No description provided for @insightBody.
  ///
  /// In en, this message translates to:
  /// **'Discover how thoughtful communication can strengthen emotional intimacy and mutual understanding.'**
  String get insightBody;

  /// No description provided for @insightCta.
  ///
  /// In en, this message translates to:
  /// **'Explore insight'**
  String get insightCta;

  /// No description provided for @insightSheetBody.
  ///
  /// In en, this message translates to:
  /// **'Intimacy grows when both people feel heard. Tonight, try asking one open question — \"What made you feel close to me recently?\" — and simply listen, without fixing or replying right away.'**
  String get insightSheetBody;

  /// No description provided for @insightSheetAction.
  ///
  /// In en, this message translates to:
  /// **'Save for tonight'**
  String get insightSheetAction;

  /// No description provided for @discoverSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'A moment to discover'**
  String get discoverSectionTitle;

  /// No description provided for @discoverSectionSub.
  ///
  /// In en, this message translates to:
  /// **'Make room for something unexpected.'**
  String get discoverSectionSub;

  /// No description provided for @dailySpinTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Spin'**
  String get dailySpinTitle;

  /// No description provided for @dailySpinDesc.
  ///
  /// In en, this message translates to:
  /// **'Discover something unexpected.'**
  String get dailySpinDesc;

  /// No description provided for @dailySpinCta.
  ///
  /// In en, this message translates to:
  /// **'Spin now'**
  String get dailySpinCta;

  /// No description provided for @mysteryCupsTitle.
  ///
  /// In en, this message translates to:
  /// **'Mystery Cups'**
  String get mysteryCupsTitle;

  /// No description provided for @mysteryCupsDesc.
  ///
  /// In en, this message translates to:
  /// **'A little surprise awaits.'**
  String get mysteryCupsDesc;

  /// No description provided for @mysteryCupsCta.
  ///
  /// In en, this message translates to:
  /// **'Reveal surprise'**
  String get mysteryCupsCta;

  /// No description provided for @spinPromptIdle.
  ///
  /// In en, this message translates to:
  /// **'Spin to reveal a new idea for today.'**
  String get spinPromptIdle;

  /// No description provided for @spinPromptSpinning.
  ///
  /// In en, this message translates to:
  /// **'Turning gently…'**
  String get spinPromptSpinning;

  /// No description provided for @spinResultEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Tonight\'s idea'**
  String get spinResultEyebrow;

  /// No description provided for @spinActionStart.
  ///
  /// In en, this message translates to:
  /// **'Spin now'**
  String get spinActionStart;

  /// No description provided for @spinActionAgain.
  ///
  /// In en, this message translates to:
  /// **'Spin again'**
  String get spinActionAgain;

  /// No description provided for @spinIdea1.
  ///
  /// In en, this message translates to:
  /// **'Share three things you admired about each other this week.'**
  String get spinIdea1;

  /// No description provided for @spinIdea2.
  ///
  /// In en, this message translates to:
  /// **'Slow evening: no phones, candlelight, and a favourite song.'**
  String get spinIdea2;

  /// No description provided for @spinIdea3.
  ///
  /// In en, this message translates to:
  /// **'Write a short note describing your most cherished memory together.'**
  String get spinIdea3;

  /// No description provided for @spinIdea4.
  ///
  /// In en, this message translates to:
  /// **'Trade a ten-minute shoulder massage — no rush, no goal.'**
  String get spinIdea4;

  /// No description provided for @spinIdea5.
  ///
  /// In en, this message translates to:
  /// **'Plan a surprise date for next weekend, only one of you knows.'**
  String get spinIdea5;

  /// No description provided for @spinIdea6.
  ///
  /// In en, this message translates to:
  /// **'Ask: what makes you feel most cared for by me?'**
  String get spinIdea6;

  /// No description provided for @cupsPromptIdle.
  ///
  /// In en, this message translates to:
  /// **'Choose one cup to unlock a surprise.'**
  String get cupsPromptIdle;

  /// No description provided for @cupsPromptRevealed.
  ///
  /// In en, this message translates to:
  /// **'Your surprise has been revealed.'**
  String get cupsPromptRevealed;

  /// No description provided for @cupsResetDemo.
  ///
  /// In en, this message translates to:
  /// **'Try again tomorrow · reset demo'**
  String get cupsResetDemo;

  /// No description provided for @cupLabel.
  ///
  /// In en, this message translates to:
  /// **'Cup {index}'**
  String cupLabel(int index);

  /// No description provided for @cupSurprise1.
  ///
  /// In en, this message translates to:
  /// **'A slow dance in the kitchen — choose the song together.'**
  String get cupSurprise1;

  /// No description provided for @cupSurprise2.
  ///
  /// In en, this message translates to:
  /// **'Compliment exchange: five honest ones each.'**
  String get cupSurprise2;

  /// No description provided for @cupSurprise3.
  ///
  /// In en, this message translates to:
  /// **'Breakfast in bed, prepared by whoever chose this cup.'**
  String get cupSurprise3;

  /// No description provided for @tonightSectionEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Curated for two'**
  String get tonightSectionEyebrow;

  /// No description provided for @tonightSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Tonight\'s Experience'**
  String get tonightSectionTitle;

  /// No description provided for @tonightMeta.
  ///
  /// In en, this message translates to:
  /// **'≈ 45 min · For couples'**
  String get tonightMeta;

  /// No description provided for @tonightTitle.
  ///
  /// In en, this message translates to:
  /// **'A Night of Deep Connection'**
  String get tonightTitle;

  /// No description provided for @tonightDesc.
  ///
  /// In en, this message translates to:
  /// **'Discover a thoughtful experience designed to bring two people closer.'**
  String get tonightDesc;

  /// No description provided for @tonightCta.
  ///
  /// In en, this message translates to:
  /// **'Explore experience'**
  String get tonightCta;

  /// No description provided for @tonightStep1.
  ///
  /// In en, this message translates to:
  /// **'Set the space — soft light, quiet music'**
  String get tonightStep1;

  /// No description provided for @tonightStep2.
  ///
  /// In en, this message translates to:
  /// **'Ten minutes of unhurried conversation'**
  String get tonightStep2;

  /// No description provided for @tonightStep3.
  ///
  /// In en, this message translates to:
  /// **'A guided touch & breath ritual'**
  String get tonightStep3;

  /// No description provided for @tonightStep4.
  ///
  /// In en, this message translates to:
  /// **'Close with gratitude'**
  String get tonightStep4;

  /// No description provided for @tonightBeginAction.
  ///
  /// In en, this message translates to:
  /// **'Begin experience'**
  String get tonightBeginAction;

  /// No description provided for @learnSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Continue Learning'**
  String get learnSectionTitle;

  /// No description provided for @learnSectionSub.
  ///
  /// In en, this message translates to:
  /// **'Knowledge creates meaningful change.'**
  String get learnSectionSub;

  /// No description provided for @seeAllAction.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAllAction;

  /// No description provided for @inProgressBadge.
  ///
  /// In en, this message translates to:
  /// **'IN PROGRESS'**
  String get inProgressBadge;

  /// No description provided for @articleCategory.
  ///
  /// In en, this message translates to:
  /// **'Relationship & Communication'**
  String get articleCategory;

  /// No description provided for @articleTitle.
  ///
  /// In en, this message translates to:
  /// **'The Art of Emotional Connection'**
  String get articleTitle;

  /// No description provided for @articleDesc.
  ///
  /// In en, this message translates to:
  /// **'How presence, curiosity and gentle honesty build a bond that lasts.'**
  String get articleDesc;

  /// No description provided for @articleReadTime.
  ///
  /// In en, this message translates to:
  /// **'6 min read'**
  String get articleReadTime;

  /// No description provided for @articleSheetMeta.
  ///
  /// In en, this message translates to:
  /// **'Relationship & Communication · 6 min'**
  String get articleSheetMeta;

  /// No description provided for @articleSheetLead.
  ///
  /// In en, this message translates to:
  /// **'Connection is rarely built in grand gestures. It lives in the small moments when we turn toward each other.'**
  String get articleSheetLead;

  /// No description provided for @articleSheetBody.
  ///
  /// In en, this message translates to:
  /// **'Researchers call these \"bids\" — a glance, a question, a touch on the shoulder. Responding with warmth, again and again, is what quietly builds trust and desire over time…'**
  String get articleSheetBody;

  /// No description provided for @articleContinueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue reading'**
  String get articleContinueAction;

  /// No description provided for @coupleEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Couple'**
  String get coupleEyebrow;

  /// No description provided for @coupleTitle.
  ///
  /// In en, this message translates to:
  /// **'Grow closer, together'**
  String get coupleTitle;

  /// No description provided for @coupleDesc.
  ///
  /// In en, this message translates to:
  /// **'Explore meaningful activities, thoughtful conversations, and shared experiences.'**
  String get coupleDesc;

  /// No description provided for @coupleStatusDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Partner not connected'**
  String get coupleStatusDisconnected;

  /// No description provided for @coupleCta.
  ///
  /// In en, this message translates to:
  /// **'Explore Couple'**
  String get coupleCta;

  /// No description provided for @coupleSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Couple space'**
  String get coupleSheetTitle;

  /// No description provided for @coupleSheetDesc.
  ///
  /// In en, this message translates to:
  /// **'Invite your partner to share activities, conversations and experiences. Nothing is shared until you both agree.'**
  String get coupleSheetDesc;

  /// No description provided for @coupleInviteAction.
  ///
  /// In en, this message translates to:
  /// **'Invite partner'**
  String get coupleInviteAction;

  /// No description provided for @coupleLaterAction.
  ///
  /// In en, this message translates to:
  /// **'Maybe later'**
  String get coupleLaterAction;

  /// No description provided for @wellnessSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Your wellness'**
  String get wellnessSectionTitle;

  /// No description provided for @privateBadge.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get privateBadge;

  /// No description provided for @cycleTitle.
  ///
  /// In en, this message translates to:
  /// **'Cycle Center'**
  String get cycleTitle;

  /// No description provided for @cycleDesc.
  ///
  /// In en, this message translates to:
  /// **'A private space for understanding your cycle and personal wellness.'**
  String get cycleDesc;

  /// No description provided for @cycleCta.
  ///
  /// In en, this message translates to:
  /// **'Open Cycle Center'**
  String get cycleCta;

  /// No description provided for @cycleSheetDesc.
  ///
  /// In en, this message translates to:
  /// **'Your cycle data stays private on your device. Choose what you\'d like to track — or nothing at all.'**
  String get cycleSheetDesc;

  /// No description provided for @cycleTrackCycle.
  ///
  /// In en, this message translates to:
  /// **'Cycle'**
  String get cycleTrackCycle;

  /// No description provided for @cycleTrackMood.
  ///
  /// In en, this message translates to:
  /// **'Mood'**
  String get cycleTrackMood;

  /// No description provided for @cycleTrackEnergy.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get cycleTrackEnergy;

  /// No description provided for @cycleTrackNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get cycleTrackNotes;

  /// No description provided for @cycleSetupAction.
  ///
  /// In en, this message translates to:
  /// **'Set up privately'**
  String get cycleSetupAction;

  /// No description provided for @journeySectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Your journey'**
  String get journeySectionTitle;

  /// No description provided for @journeySectionSub.
  ///
  /// In en, this message translates to:
  /// **'Gently, at your own pace.'**
  String get journeySectionSub;

  /// No description provided for @statArticlesLabel.
  ///
  /// In en, this message translates to:
  /// **'Articles explored'**
  String get statArticlesLabel;

  /// No description provided for @statExperiencesLabel.
  ///
  /// In en, this message translates to:
  /// **'Experiences discovered'**
  String get statExperiencesLabel;

  /// No description provided for @thisWeekLabel.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get thisWeekLabel;

  /// No description provided for @weekdayLetters.
  ///
  /// In en, this message translates to:
  /// **'MTWTFSS'**
  String get weekdayLetters;

  /// No description provided for @appearanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceTitle;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @langUzbek.
  ///
  /// In en, this message translates to:
  /// **'O‘zbek'**
  String get langUzbek;

  /// No description provided for @langRussian.
  ///
  /// In en, this message translates to:
  /// **'Русский'**
  String get langRussian;

  /// No description provided for @langEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get langEnglish;

  /// No description provided for @profileSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Your profile'**
  String get profileSheetTitle;

  /// No description provided for @demoUserName.
  ///
  /// In en, this message translates to:
  /// **'Layla'**
  String get demoUserName;

  /// No description provided for @demoUserSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Member since 2026 · Private mode on'**
  String get demoUserSubtitle;

  /// No description provided for @notifTitle1.
  ///
  /// In en, this message translates to:
  /// **'Tonight\'s experience is ready'**
  String get notifTitle1;

  /// No description provided for @notifDesc1.
  ///
  /// In en, this message translates to:
  /// **'A Night of Deep Connection awaits you.'**
  String get notifDesc1;

  /// No description provided for @notifTime1.
  ///
  /// In en, this message translates to:
  /// **'2h'**
  String get notifTime1;

  /// No description provided for @notifTitle2.
  ///
  /// In en, this message translates to:
  /// **'New article'**
  String get notifTitle2;

  /// No description provided for @notifDesc2.
  ///
  /// In en, this message translates to:
  /// **'The Language of Touch — 8 min read.'**
  String get notifDesc2;

  /// No description provided for @notifTime2.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get notifTime2;

  /// No description provided for @notifTitle3.
  ///
  /// In en, this message translates to:
  /// **'Daily Spin refreshed'**
  String get notifTitle3;

  /// No description provided for @notifDesc3.
  ///
  /// In en, this message translates to:
  /// **'A new idea is waiting.'**
  String get notifDesc3;

  /// No description provided for @notifTime3.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get notifTime3;

  /// No description provided for @discoverPageSub.
  ///
  /// In en, this message translates to:
  /// **'Interactive experiences, daily prompts, and curated challenges.'**
  String get discoverPageSub;

  /// No description provided for @discoverPlaceholderNote.
  ///
  /// In en, this message translates to:
  /// **'Full Discover experiences (Couple Cards, Challenges, Surprise Night, Collections) will be built in the next module sprint. Daily Spin and Mystery Cups previews are live below.'**
  String get discoverPlaceholderNote;

  /// No description provided for @learnPageSub.
  ///
  /// In en, this message translates to:
  /// **'Science-based editorial articles across 8 wellness categories.'**
  String get learnPageSub;

  /// No description provided for @learnCategoriesHeading.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get learnCategoriesHeading;

  /// No description provided for @learnCatPreparation.
  ///
  /// In en, this message translates to:
  /// **'Preparation'**
  String get learnCatPreparation;

  /// No description provided for @learnCatForeplay.
  ///
  /// In en, this message translates to:
  /// **'Foreplay'**
  String get learnCatForeplay;

  /// No description provided for @learnCatPositions.
  ///
  /// In en, this message translates to:
  /// **'Positions'**
  String get learnCatPositions;

  /// No description provided for @learnCatOrgasm.
  ///
  /// In en, this message translates to:
  /// **'Orgasm & Physiology'**
  String get learnCatOrgasm;

  /// No description provided for @learnCatAnatomy.
  ///
  /// In en, this message translates to:
  /// **'Anatomy'**
  String get learnCatAnatomy;

  /// No description provided for @learnCatSexualHealth.
  ///
  /// In en, this message translates to:
  /// **'Sexual Health'**
  String get learnCatSexualHealth;

  /// No description provided for @learnCatCommunication.
  ///
  /// In en, this message translates to:
  /// **'Intimacy & Communication'**
  String get learnCatCommunication;

  /// No description provided for @learnCatMyths.
  ///
  /// In en, this message translates to:
  /// **'Myths & Facts'**
  String get learnCatMyths;

  /// No description provided for @couplePageSub.
  ///
  /// In en, this message translates to:
  /// **'Independent profiles connected with mutual, withdrawable consent.'**
  String get couplePageSub;

  /// No description provided for @coupleConsentRuleTitle.
  ///
  /// In en, this message translates to:
  /// **'Dual Consent Protection'**
  String get coupleConsentRuleTitle;

  /// No description provided for @coupleConsentRuleBody.
  ///
  /// In en, this message translates to:
  /// **'No shared activity activates until both partners explicitly agree. Consent can be withdrawn at any moment.'**
  String get coupleConsentRuleBody;

  /// No description provided for @profilePageSub.
  ///
  /// In en, this message translates to:
  /// **'Language, appearance, privacy controls, and security.'**
  String get profilePageSub;

  /// No description provided for @cyclePageSub.
  ///
  /// In en, this message translates to:
  /// **'Private cycle tracking. Never shared automatically and excluded from analytics.'**
  String get cyclePageSub;

  /// No description provided for @cycleDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Cycle and fertility estimates are informational only, not a contraceptive method or medical diagnosis.'**
  String get cycleDisclaimer;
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
      <String>['en', 'ru', 'uz'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
    case 'uz':
      return AppLocalizationsUz();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
