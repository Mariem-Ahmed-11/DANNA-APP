import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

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
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'DANNA'**
  String get appName;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @noData.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get noData;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get signUp;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of service'**
  String get termsOfService;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phone;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @governorate.
  ///
  /// In en, this message translates to:
  /// **'Governorate'**
  String get governorate;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get dateOfBirth;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @unknownError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get unknownError;

  /// No description provided for @offlineMessage.
  ///
  /// In en, this message translates to:
  /// **'You appear to be offline. Check your connection and try again.'**
  String get offlineMessage;

  /// No description provided for @sessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session expired. Please sign in again.'**
  String get sessionExpired;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Find the Right Nursery'**
  String get onboardingTitle1;

  /// No description provided for @onboardingBody1.
  ///
  /// In en, this message translates to:
  /// **'See nearby hospitals and nurseries on the map, with equipment, prices, and the latest availability update.'**
  String get onboardingBody1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Trusted Doctors and Services'**
  String get onboardingTitle2;

  /// No description provided for @onboardingBody2.
  ///
  /// In en, this message translates to:
  /// **'Learn about doctors and specialties, and easily send a booking or contact request.'**
  String get onboardingBody2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Community and Education'**
  String get onboardingTitle3;

  /// No description provided for @onboardingBody3.
  ///
  /// In en, this message translates to:
  /// **'Share your experience with other parents and read medical content reviewed by specialists.'**
  String get onboardingBody3;

  /// No description provided for @onboardingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinue;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @onboardingDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Availability is reported by hospitals and is not a confirmed reservation.'**
  String get onboardingDisclaimer;

  /// No description provided for @authWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get authWelcome;

  /// No description provided for @authSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue with Danna'**
  String get authSubtitle;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginTitle;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get registerTitle;

  /// No description provided for @haveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get haveAccount;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'New to Danna?'**
  String get noAccount;

  /// No description provided for @passwordMin.
  ///
  /// In en, this message translates to:
  /// **'Use at least 12 characters'**
  String get passwordMin;

  /// No description provided for @agreePrivacy.
  ///
  /// In en, this message translates to:
  /// **'I agree to the privacy policy and terms'**
  String get agreePrivacy;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetPassword;

  /// No description provided for @resetSent.
  ///
  /// In en, this message translates to:
  /// **'If an account exists, a reset link has been sent.'**
  String get resetSent;

  /// No description provided for @invalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid email or password'**
  String get invalidCredentials;

  /// No description provided for @accountInactive.
  ///
  /// In en, this message translates to:
  /// **'This account is not active.'**
  String get accountInactive;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePassword;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @passwordChanged.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully'**
  String get passwordChanged;

  /// No description provided for @logoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get logoutConfirm;

  /// No description provided for @logoutConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'You will need to sign in again to manage bookings.'**
  String get logoutConfirmBody;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'name@example.com'**
  String get emailHint;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get navSearch;

  /// No description provided for @navExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get navExplore;

  /// No description provided for @navNearby.
  ///
  /// In en, this message translates to:
  /// **'Nearby'**
  String get navNearby;

  /// No description provided for @navSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get navSaved;

  /// No description provided for @navBookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get navBookings;

  /// No description provided for @navMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get navMessages;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @navCommunity.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get navCommunity;

  /// No description provided for @navStore.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get navStore;

  /// No description provided for @navMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get navMap;

  /// No description provided for @brandTagline.
  ///
  /// In en, this message translates to:
  /// **'Connecting Care. Protecting Beginnings.'**
  String get brandTagline;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String homeGreeting(String name);

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find the right neonatal care for your baby'**
  String get homeSubtitle;

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search a hospital or nursery'**
  String get homeSearchHint;

  /// No description provided for @homeAvailableOnly.
  ///
  /// In en, this message translates to:
  /// **'Available now'**
  String get homeAvailableOnly;

  /// No description provided for @homeViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get homeViewAll;

  /// No description provided for @homeFeatured.
  ///
  /// In en, this message translates to:
  /// **'Hospitals'**
  String get homeFeatured;

  /// No description provided for @homeNoHospitals.
  ///
  /// In en, this message translates to:
  /// **'No hospitals to show yet'**
  String get homeNoHospitals;

  /// No description provided for @homeHospitalsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} hospitals'**
  String homeHospitalsCount(int count);

  /// No description provided for @homeBedsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} beds available'**
  String homeBedsCount(int count);

  /// No description provided for @homeQuickSearch.
  ///
  /// In en, this message translates to:
  /// **'Explore hospitals'**
  String get homeQuickSearch;

  /// No description provided for @homeBrowseMap.
  ///
  /// In en, this message translates to:
  /// **'Map preview'**
  String get homeBrowseMap;

  /// No description provided for @homeWelcomeTo.
  ///
  /// In en, this message translates to:
  /// **'Welcome to'**
  String get homeWelcomeTo;

  /// No description provided for @homeHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Compassionate neonatal care, closer than you think.'**
  String get homeHeroSubtitle;

  /// No description provided for @homePhotoCredit.
  ///
  /// In en, this message translates to:
  /// **'Photo: {author} · Unsplash'**
  String homePhotoCredit(String author);

  /// No description provided for @homePhotoAlt.
  ///
  /// In en, this message translates to:
  /// **'A real neonatal care photo'**
  String get homePhotoAlt;

  /// No description provided for @homeAllHospitals.
  ///
  /// In en, this message translates to:
  /// **'Nearby hospitals'**
  String get homeAllHospitals;

  /// No description provided for @homeSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get homeSeeAll;

  /// No description provided for @homeFindNearMe.
  ///
  /// In en, this message translates to:
  /// **'Set my location'**
  String get homeFindNearMe;

  /// No description provided for @homeNoHospitalsBody.
  ///
  /// In en, this message translates to:
  /// **'Pull to refresh or check your connection.'**
  String get homeNoHospitalsBody;

  /// No description provided for @homeQuickAccess.
  ///
  /// In en, this message translates to:
  /// **'Quick access'**
  String get homeQuickAccess;

  /// No description provided for @homeHospitalsNurseries.
  ///
  /// In en, this message translates to:
  /// **'Hospitals'**
  String get homeHospitalsNurseries;

  /// No description provided for @homeDoctors.
  ///
  /// In en, this message translates to:
  /// **'Doctors'**
  String get homeDoctors;

  /// No description provided for @homeFeaturedDoctors.
  ///
  /// In en, this message translates to:
  /// **'Featured doctors'**
  String get homeFeaturedDoctors;

  /// No description provided for @homeStore.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get homeStore;

  /// No description provided for @homeHealthLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get homeHealthLibrary;

  /// No description provided for @homeCommunity.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get homeCommunity;

  /// No description provided for @homeGoodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get homeGoodMorning;

  /// No description provided for @homeLocationHelp.
  ///
  /// In en, this message translates to:
  /// **'To show hospitals closest to you'**
  String get homeLocationHelp;

  /// No description provided for @homeLocationPrompt.
  ///
  /// In en, this message translates to:
  /// **'Set your location'**
  String get homeLocationPrompt;

  /// No description provided for @homeLocationSelected.
  ///
  /// In en, this message translates to:
  /// **'Location selected'**
  String get homeLocationSelected;

  /// No description provided for @homeLocationSelectedBody.
  ///
  /// In en, this message translates to:
  /// **'Your location is used only to calculate distance.'**
  String get homeLocationSelectedBody;

  /// No description provided for @homeLocationMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get homeLocationMap;

  /// No description provided for @homeHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'The right nursery for your baby, sooner'**
  String get homeHeroTitle;

  /// No description provided for @homeReportedData.
  ///
  /// In en, this message translates to:
  /// **'Reported information and latest visible update'**
  String get homeReportedData;

  /// No description provided for @homeDailyTip.
  ///
  /// In en, this message translates to:
  /// **'Daily tip'**
  String get homeDailyTip;

  /// No description provided for @homeDailyTipBody.
  ///
  /// In en, this message translates to:
  /// **'Early breastfeeding supports a newborn\'s immune system. Always consult your doctor.'**
  String get homeDailyTipBody;

  /// No description provided for @homePhotoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Illustrative design data only'**
  String get homePhotoDisclaimer;

  /// No description provided for @searchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search hospitals'**
  String get searchTitle;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Hospital name or city'**
  String get searchHint;

  /// No description provided for @searchFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get searchFilters;

  /// No description provided for @searchResults.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get searchResults;

  /// No description provided for @searchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No hospitals found'**
  String get searchNoResults;

  /// No description provided for @searchNoResultsBody.
  ///
  /// In en, this message translates to:
  /// **'Try a different search or clear your filters.'**
  String get searchNoResultsBody;

  /// No description provided for @searchClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get searchClearFilters;

  /// No description provided for @searchSort.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get searchSort;

  /// No description provided for @searchSortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get searchSortName;

  /// No description provided for @searchSortAvailability.
  ///
  /// In en, this message translates to:
  /// **'Availability'**
  String get searchSortAvailability;

  /// No description provided for @searchAvailableOnly.
  ///
  /// In en, this message translates to:
  /// **'Only with available beds'**
  String get searchAvailableOnly;

  /// No description provided for @searchCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get searchCity;

  /// No description provided for @searchGovernorate.
  ///
  /// In en, this message translates to:
  /// **'Governorate'**
  String get searchGovernorate;

  /// No description provided for @searchResultCount.
  ///
  /// In en, this message translates to:
  /// **'{count} results'**
  String searchResultCount(int count);

  /// No description provided for @searchLoadingMore.
  ///
  /// In en, this message translates to:
  /// **'Loading more...'**
  String get searchLoadingMore;

  /// No description provided for @searchAllLoaded.
  ///
  /// In en, this message translates to:
  /// **'You have seen all results'**
  String get searchAllLoaded;

  /// No description provided for @searchLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get searchLoadMore;

  /// No description provided for @searchSelectCity.
  ///
  /// In en, this message translates to:
  /// **'All cities'**
  String get searchSelectCity;

  /// No description provided for @searchSelectGovernorate.
  ///
  /// In en, this message translates to:
  /// **'All governorates'**
  String get searchSelectGovernorate;

  /// No description provided for @exploreTitle.
  ///
  /// In en, this message translates to:
  /// **'Explore hospitals'**
  String get exploreTitle;

  /// No description provided for @exploreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Search by name, city or availability'**
  String get exploreSubtitle;

  /// No description provided for @exploreNearest.
  ///
  /// In en, this message translates to:
  /// **'Nearest'**
  String get exploreNearest;

  /// No description provided for @exploreDistanceNeedsLocation.
  ///
  /// In en, this message translates to:
  /// **'Turn on location to sort hospitals by distance.'**
  String get exploreDistanceNeedsLocation;

  /// No description provided for @hospitalDetails.
  ///
  /// In en, this message translates to:
  /// **'Hospital details'**
  String get hospitalDetails;

  /// No description provided for @hospitalOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get hospitalOverview;

  /// No description provided for @hospitalContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get hospitalContact;

  /// No description provided for @hospitalWorkingHours.
  ///
  /// In en, this message translates to:
  /// **'Working hours'**
  String get hospitalWorkingHours;

  /// No description provided for @hospitalServices.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get hospitalServices;

  /// No description provided for @hospitalUnits.
  ///
  /// In en, this message translates to:
  /// **'Incubator units'**
  String get hospitalUnits;

  /// No description provided for @hospitalAvailableBeds.
  ///
  /// In en, this message translates to:
  /// **'{count} available'**
  String hospitalAvailableBeds(int count);

  /// No description provided for @hospitalTotalBeds.
  ///
  /// In en, this message translates to:
  /// **'{count} total'**
  String hospitalTotalBeds(int count);

  /// No description provided for @hospitalPrice.
  ///
  /// In en, this message translates to:
  /// **'Price per day'**
  String get hospitalPrice;

  /// No description provided for @hospitalPriceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Price on request'**
  String get hospitalPriceUnavailable;

  /// No description provided for @hospitalNoUnits.
  ///
  /// In en, this message translates to:
  /// **'Capacity details are not available'**
  String get hospitalNoUnits;

  /// No description provided for @hospitalOpenMap.
  ///
  /// In en, this message translates to:
  /// **'Open in maps'**
  String get hospitalOpenMap;

  /// No description provided for @hospitalCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get hospitalCall;

  /// No description provided for @hospitalWebsite.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get hospitalWebsite;

  /// No description provided for @hospitalAvailabilityNote.
  ///
  /// In en, this message translates to:
  /// **'Reported by the hospital; confirm after your request is reviewed.'**
  String get hospitalAvailabilityNote;

  /// No description provided for @hospitalUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated {time}'**
  String hospitalUpdated(String time);

  /// No description provided for @hospitalGallery.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get hospitalGallery;

  /// No description provided for @hospitalNoDescription.
  ///
  /// In en, this message translates to:
  /// **'No description provided.'**
  String get hospitalNoDescription;

  /// No description provided for @hospitalCityGovernorate.
  ///
  /// In en, this message translates to:
  /// **'{city}, {governorate}'**
  String hospitalCityGovernorate(String city, String governorate);

  /// No description provided for @hospitalEquipment.
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get hospitalEquipment;

  /// No description provided for @hospitalDoctors.
  ///
  /// In en, this message translates to:
  /// **'Doctors'**
  String get hospitalDoctors;

  /// No description provided for @hospitalReviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get hospitalReviews;

  /// No description provided for @hospitalNoEquipment.
  ///
  /// In en, this message translates to:
  /// **'No equipment listed'**
  String get hospitalNoEquipment;

  /// No description provided for @hospitalNoEquipmentBody.
  ///
  /// In en, this message translates to:
  /// **'This hospital has not published its equipment list yet.'**
  String get hospitalNoEquipmentBody;

  /// No description provided for @hospitalNoDoctors.
  ///
  /// In en, this message translates to:
  /// **'No doctors listed'**
  String get hospitalNoDoctors;

  /// No description provided for @hospitalNoDoctorsBody.
  ///
  /// In en, this message translates to:
  /// **'Doctor profiles for this hospital are not available yet.'**
  String get hospitalNoDoctorsBody;

  /// No description provided for @hospitalNoReviews.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet'**
  String get hospitalNoReviews;

  /// No description provided for @hospitalNoReviewsBody.
  ///
  /// In en, this message translates to:
  /// **'Reviews will appear here once families share their experience.'**
  String get hospitalNoReviewsBody;

  /// No description provided for @hospitalNoRating.
  ///
  /// In en, this message translates to:
  /// **'Not rated yet'**
  String get hospitalNoRating;

  /// No description provided for @hospitalReviewsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} reviews'**
  String hospitalReviewsCount(int count);

  /// No description provided for @hospitalDistanceAway.
  ///
  /// In en, this message translates to:
  /// **'{distance} away'**
  String hospitalDistanceAway(String distance);

  /// No description provided for @hospitalNursery.
  ///
  /// In en, this message translates to:
  /// **'Nursery availability'**
  String get hospitalNursery;

  /// No description provided for @hospitalNurseryAvailable.
  ///
  /// In en, this message translates to:
  /// **'Beds available'**
  String get hospitalNurseryAvailable;

  /// No description provided for @hospitalTotalBedsLabel.
  ///
  /// In en, this message translates to:
  /// **'Total beds'**
  String get hospitalTotalBedsLabel;

  /// No description provided for @hospitalNurseryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No beds reported available'**
  String get hospitalNurseryUnavailable;

  /// No description provided for @hospitalSave.
  ///
  /// In en, this message translates to:
  /// **'Save hospital'**
  String get hospitalSave;

  /// No description provided for @hospitalSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get hospitalSaved;

  /// No description provided for @hospitalRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed from saved hospitals'**
  String get hospitalRemoved;

  /// No description provided for @hospitalDirections.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get hospitalDirections;

  /// No description provided for @hospitalViewOnMap.
  ///
  /// In en, this message translates to:
  /// **'View on map'**
  String get hospitalViewOnMap;

  /// No description provided for @hospitalLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get hospitalLocation;

  /// No description provided for @hospitalLocationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Location details are not available for this hospital.'**
  String get hospitalLocationUnavailable;

  /// No description provided for @nearbyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nearby hospitals'**
  String get nearbyTitle;

  /// No description provided for @nearbyResultsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} hospitals'**
  String nearbyResultsCount(int count);

  /// No description provided for @nearbyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No hospitals to show'**
  String get nearbyEmpty;

  /// No description provided for @nearbyEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Hospitals will appear here once their locations are available.'**
  String get nearbyEmptyBody;

  /// No description provided for @nearbyNoCoordinates.
  ///
  /// In en, this message translates to:
  /// **'Hospital coordinates have not been published yet, so they cannot be placed on the map.'**
  String get nearbyNoCoordinates;

  /// No description provided for @yourLocation.
  ///
  /// In en, this message translates to:
  /// **'Your location'**
  String get yourLocation;

  /// No description provided for @selectedLocation.
  ///
  /// In en, this message translates to:
  /// **'Selected location'**
  String get selectedLocation;

  /// No description provided for @locationNotShared.
  ///
  /// In en, this message translates to:
  /// **'Location not shared'**
  String get locationNotShared;

  /// No description provided for @locating.
  ///
  /// In en, this message translates to:
  /// **'Finding your location...'**
  String get locating;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @changeLocation.
  ///
  /// In en, this message translates to:
  /// **'Change location'**
  String get changeLocation;

  /// No description provided for @changeLocationBody.
  ///
  /// In en, this message translates to:
  /// **'Search for a city or area to explore hospitals near it.'**
  String get changeLocationBody;

  /// No description provided for @locationSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get locationSearchLabel;

  /// No description provided for @locationSearchHint.
  ///
  /// In en, this message translates to:
  /// **'City, area or address'**
  String get locationSearchHint;

  /// No description provided for @locationSearchAction.
  ///
  /// In en, this message translates to:
  /// **'Search location'**
  String get locationSearchAction;

  /// No description provided for @useCurrentLocation.
  ///
  /// In en, this message translates to:
  /// **'Use current location'**
  String get useCurrentLocation;

  /// No description provided for @refreshLocation.
  ///
  /// In en, this message translates to:
  /// **'Refresh location'**
  String get refreshLocation;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;

  /// No description provided for @getDirections.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get getDirections;

  /// No description provided for @viewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get viewDetails;

  /// No description provided for @directionsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Directions are unavailable for this hospital.'**
  String get directionsUnavailable;

  /// No description provided for @locationServicesDisabled.
  ///
  /// In en, this message translates to:
  /// **'Location services are turned off. Enable them to find nearby hospitals.'**
  String get locationServicesDisabled;

  /// No description provided for @locationPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission was denied.'**
  String get locationPermissionDenied;

  /// No description provided for @locationPermissionPermanentlyDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission is blocked. Enable it in settings.'**
  String get locationPermissionPermanentlyDenied;

  /// No description provided for @locationTimeout.
  ///
  /// In en, this message translates to:
  /// **'We could not get your location in time. Try again.'**
  String get locationTimeout;

  /// No description provided for @locationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'We could not determine your location.'**
  String get locationUnavailable;

  /// No description provided for @availabilityAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get availabilityAvailable;

  /// No description provided for @availabilityLimited.
  ///
  /// In en, this message translates to:
  /// **'Limited'**
  String get availabilityLimited;

  /// No description provided for @availabilityUnknown.
  ///
  /// In en, this message translates to:
  /// **'Not reported'**
  String get availabilityUnknown;

  /// No description provided for @savedTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved hospitals'**
  String get savedTitle;

  /// No description provided for @savedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your shortlist for when you need it'**
  String get savedSubtitle;

  /// No description provided for @savedEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No saved hospitals yet'**
  String get savedEmptyTitle;

  /// No description provided for @savedEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Open a hospital and tap the heart to keep it here for later.'**
  String get savedEmptyBody;

  /// No description provided for @savedExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore hospitals'**
  String get savedExplore;

  /// No description provided for @savedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} saved'**
  String savedCount(int count);

  /// No description provided for @savedRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved'**
  String get savedRemove;

  /// No description provided for @bookingNew.
  ///
  /// In en, this message translates to:
  /// **'New request'**
  String get bookingNew;

  /// No description provided for @bookingMyBookings.
  ///
  /// In en, this message translates to:
  /// **'My bookings'**
  String get bookingMyBookings;

  /// No description provided for @bookingNoBookings.
  ///
  /// In en, this message translates to:
  /// **'No bookings yet'**
  String get bookingNoBookings;

  /// No description provided for @bookingNoBookingsBody.
  ///
  /// In en, this message translates to:
  /// **'When you request a bed, it will appear here.'**
  String get bookingNoBookingsBody;

  /// No description provided for @bookingReference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get bookingReference;

  /// No description provided for @bookingStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get bookingStatus;

  /// No description provided for @bookingHospital.
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get bookingHospital;

  /// No description provided for @bookingUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get bookingUnit;

  /// No description provided for @bookingQuantity.
  ///
  /// In en, this message translates to:
  /// **'Number of incubators'**
  String get bookingQuantity;

  /// No description provided for @bookingStartDate.
  ///
  /// In en, this message translates to:
  /// **'Requested start date'**
  String get bookingStartDate;

  /// No description provided for @bookingEndDate.
  ///
  /// In en, this message translates to:
  /// **'Requested end date'**
  String get bookingEndDate;

  /// No description provided for @bookingGuardianName.
  ///
  /// In en, this message translates to:
  /// **'Guardian full name'**
  String get bookingGuardianName;

  /// No description provided for @bookingGuardianPhone.
  ///
  /// In en, this message translates to:
  /// **'Guardian phone'**
  String get bookingGuardianPhone;

  /// No description provided for @bookingRelationship.
  ///
  /// In en, this message translates to:
  /// **'Relationship to baby'**
  String get bookingRelationship;

  /// No description provided for @bookingMedicalInfo.
  ///
  /// In en, this message translates to:
  /// **'Medical information'**
  String get bookingMedicalInfo;

  /// No description provided for @bookingCareDetails.
  ///
  /// In en, this message translates to:
  /// **'Required care details'**
  String get bookingCareDetails;

  /// No description provided for @bookingCurrentLocation.
  ///
  /// In en, this message translates to:
  /// **'Current location'**
  String get bookingCurrentLocation;

  /// No description provided for @bookingEstimatedPrice.
  ///
  /// In en, this message translates to:
  /// **'Estimated price'**
  String get bookingEstimatedPrice;

  /// No description provided for @bookingSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit request'**
  String get bookingSubmit;

  /// No description provided for @bookingConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Review your request'**
  String get bookingConfirmTitle;

  /// No description provided for @bookingCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel booking'**
  String get bookingCancel;

  /// No description provided for @bookingCancelConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel this booking?'**
  String get bookingCancelConfirm;

  /// No description provided for @bookingCancelConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get bookingCancelConfirmBody;

  /// No description provided for @bookingTimeline.
  ///
  /// In en, this message translates to:
  /// **'Status history'**
  String get bookingTimeline;

  /// No description provided for @bookingReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get bookingReason;

  /// No description provided for @bookingNewborn.
  ///
  /// In en, this message translates to:
  /// **'Baby'**
  String get bookingNewborn;

  /// No description provided for @bookingSelectNewborn.
  ///
  /// In en, this message translates to:
  /// **'Select a baby'**
  String get bookingSelectNewborn;

  /// No description provided for @bookingAddNewborn.
  ///
  /// In en, this message translates to:
  /// **'Add a baby'**
  String get bookingAddNewborn;

  /// No description provided for @bookingNoNewborns.
  ///
  /// In en, this message translates to:
  /// **'Add a baby profile first'**
  String get bookingNoNewborns;

  /// No description provided for @bookingNoCapacity.
  ///
  /// In en, this message translates to:
  /// **'No capacity available'**
  String get bookingNoCapacity;

  /// No description provided for @bookingCapacityError.
  ///
  /// In en, this message translates to:
  /// **'The requested capacity is no longer available.'**
  String get bookingCapacityError;

  /// No description provided for @bookingCreated.
  ///
  /// In en, this message translates to:
  /// **'Request submitted'**
  String get bookingCreated;

  /// No description provided for @bookingDetail.
  ///
  /// In en, this message translates to:
  /// **'Booking details'**
  String get bookingDetail;

  /// No description provided for @bookingDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get bookingDocuments;

  /// No description provided for @bookingUploadDocument.
  ///
  /// In en, this message translates to:
  /// **'Upload document'**
  String get bookingUploadDocument;

  /// No description provided for @bookingDocumentType.
  ///
  /// In en, this message translates to:
  /// **'Document type'**
  String get bookingDocumentType;

  /// No description provided for @bookingDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get bookingDownload;

  /// No description provided for @bookingNoDocuments.
  ///
  /// In en, this message translates to:
  /// **'No documents uploaded'**
  String get bookingNoDocuments;

  /// No description provided for @bookingUploadHint.
  ///
  /// In en, this message translates to:
  /// **'PDF, JPG or PNG up to 10 MB'**
  String get bookingUploadHint;

  /// No description provided for @bookingSelectHospital.
  ///
  /// In en, this message translates to:
  /// **'Select hospital'**
  String get bookingSelectHospital;

  /// No description provided for @bookingSelectUnit.
  ///
  /// In en, this message translates to:
  /// **'Select unit'**
  String get bookingSelectUnit;

  /// No description provided for @bookingCancelled.
  ///
  /// In en, this message translates to:
  /// **'Booking cancelled'**
  String get bookingCancelled;

  /// No description provided for @bookingValidUntil.
  ///
  /// In en, this message translates to:
  /// **'Availability is confirmed by the hospital after review.'**
  String get bookingValidUntil;

  /// No description provided for @statusPendingReview.
  ///
  /// In en, this message translates to:
  /// **'Pending review'**
  String get statusPendingReview;

  /// No description provided for @statusAdditionalInfo.
  ///
  /// In en, this message translates to:
  /// **'More information needed'**
  String get statusAdditionalInfo;

  /// No description provided for @statusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get statusAccepted;

  /// No description provided for @statusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get statusRejected;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @statusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get statusConfirmed;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @statusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get statusUnknown;

  /// No description provided for @newbornTitle.
  ///
  /// In en, this message translates to:
  /// **'Babies'**
  String get newbornTitle;

  /// No description provided for @newbornAdd.
  ///
  /// In en, this message translates to:
  /// **'Add baby'**
  String get newbornAdd;

  /// No description provided for @newbornEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit baby'**
  String get newbornEdit;

  /// No description provided for @newbornDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get newbornDelete;

  /// No description provided for @newbornDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this profile?'**
  String get newbornDeleteConfirm;

  /// No description provided for @newbornDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Profiles with bookings cannot be deleted.'**
  String get newbornDeleteConfirmBody;

  /// No description provided for @newbornNoNewborns.
  ///
  /// In en, this message translates to:
  /// **'No baby profiles yet'**
  String get newbornNoNewborns;

  /// No description provided for @newbornNoNewbornsBody.
  ///
  /// In en, this message translates to:
  /// **'Add a profile before requesting a booking.'**
  String get newbornNoNewbornsBody;

  /// No description provided for @newbornFullName.
  ///
  /// In en, this message translates to:
  /// **'Baby\'s name'**
  String get newbornFullName;

  /// No description provided for @newbornGender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get newbornGender;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @medicalNotes.
  ///
  /// In en, this message translates to:
  /// **'Medical notes'**
  String get medicalNotes;

  /// No description provided for @requiredCareDetails.
  ///
  /// In en, this message translates to:
  /// **'Required care'**
  String get requiredCareDetails;

  /// No description provided for @currentLocation.
  ///
  /// In en, this message translates to:
  /// **'Current location'**
  String get currentLocation;

  /// No description provided for @newbornCreated.
  ///
  /// In en, this message translates to:
  /// **'Profile added'**
  String get newbornCreated;

  /// No description provided for @newbornUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated'**
  String get newbornUpdated;

  /// No description provided for @newbornDeleted.
  ///
  /// In en, this message translates to:
  /// **'Profile deleted'**
  String get newbornDeleted;

  /// No description provided for @newbornCannotDelete.
  ///
  /// In en, this message translates to:
  /// **'This profile has bookings and cannot be deleted.'**
  String get newbornCannotDelete;

  /// No description provided for @newbornAge.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get newbornAge;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get profileAccount;

  /// No description provided for @profilePersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get profilePersonal;

  /// No description provided for @profilePatient.
  ///
  /// In en, this message translates to:
  /// **'Patient details'**
  String get profilePatient;

  /// No description provided for @profileEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get profileEdit;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved'**
  String get profileSaved;

  /// No description provided for @profileLanguage.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get profileLanguage;

  /// No description provided for @profileEmergencyName.
  ///
  /// In en, this message translates to:
  /// **'Emergency contact'**
  String get profileEmergencyName;

  /// No description provided for @profileEmergencyPhone.
  ///
  /// In en, this message translates to:
  /// **'Emergency phone'**
  String get profileEmergencyPhone;

  /// No description provided for @profileAbout.
  ///
  /// In en, this message translates to:
  /// **'About Danna'**
  String get profileAbout;

  /// No description provided for @profileSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get profileSignOut;

  /// No description provided for @profileVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String profileVersion(String version);

  /// No description provided for @profileGuestTitle.
  ///
  /// In en, this message translates to:
  /// **'Your care, in one place'**
  String get profileGuestTitle;

  /// No description provided for @profileGuestBody.
  ///
  /// In en, this message translates to:
  /// **'Sign in to manage bookings, messages and your baby\'s profiles.'**
  String get profileGuestBody;

  /// No description provided for @profileQuickActions.
  ///
  /// In en, this message translates to:
  /// **'Your care'**
  String get profileQuickActions;

  /// No description provided for @profilePreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get profilePreferences;

  /// No description provided for @profileLegal.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get profileLegal;

  /// No description provided for @profileAboutBody.
  ///
  /// In en, this message translates to:
  /// **'DANNA helps families find neonatal care and connect with hospitals.'**
  String get profileAboutBody;

  /// No description provided for @profileNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get profileNotifications;

  /// No description provided for @profileBabies.
  ///
  /// In en, this message translates to:
  /// **'Baby profiles'**
  String get profileBabies;

  /// No description provided for @profileBookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get profileBookings;

  /// No description provided for @profileMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get profileMessages;

  /// No description provided for @profileEditDetails.
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get profileEditDetails;

  /// No description provided for @profileEditPatient.
  ///
  /// In en, this message translates to:
  /// **'Patient details'**
  String get profileEditPatient;

  /// No description provided for @messagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messagesTitle;

  /// No description provided for @messagesNoThreads.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get messagesNoThreads;

  /// No description provided for @messagesNoThreadsBody.
  ///
  /// In en, this message translates to:
  /// **'Start a conversation from one of your bookings.'**
  String get messagesNoThreadsBody;

  /// No description provided for @messagesNewThread.
  ///
  /// In en, this message translates to:
  /// **'New conversation'**
  String get messagesNewThread;

  /// No description provided for @messagesSelectBooking.
  ///
  /// In en, this message translates to:
  /// **'Select a booking'**
  String get messagesSelectBooking;

  /// No description provided for @messagesSubject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get messagesSubject;

  /// No description provided for @messagesBody.
  ///
  /// In en, this message translates to:
  /// **'Write a message'**
  String get messagesBody;

  /// No description provided for @messagesUnread.
  ///
  /// In en, this message translates to:
  /// **'{count} unread'**
  String messagesUnread(int count);

  /// No description provided for @messagesMarkRead.
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get messagesMarkRead;

  /// No description provided for @messagesEmptyThread.
  ///
  /// In en, this message translates to:
  /// **'No messages in this conversation yet.'**
  String get messagesEmptyThread;

  /// No description provided for @messagesReplyFromHospital.
  ///
  /// In en, this message translates to:
  /// **'Replies from the hospital appear here.'**
  String get messagesReplyFromHospital;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'You\'re all caught up'**
  String get notificationsEmpty;

  /// No description provided for @notificationsMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get notificationsMarkAllRead;

  /// No description provided for @notificationBookingStatus.
  ///
  /// In en, this message translates to:
  /// **'Booking {reference} is now {status}'**
  String notificationBookingStatus(String reference, String status);

  /// No description provided for @notificationNewMessage.
  ///
  /// In en, this message translates to:
  /// **'New message from {name}'**
  String notificationNewMessage(String name);

  /// No description provided for @notificationUnread.
  ///
  /// In en, this message translates to:
  /// **'{count} new'**
  String notificationUnread(int count);

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyTitle;

  /// No description provided for @termsTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms of service'**
  String get termsTitle;

  /// No description provided for @privacyBody.
  ///
  /// In en, this message translates to:
  /// **'We use your data only to manage your care requests. Availability information is provided by hospitals.'**
  String get privacyBody;

  /// No description provided for @termsBody.
  ///
  /// In en, this message translates to:
  /// **'Requests are not confirmed reservations. Final availability and pricing are confirmed by the hospital.'**
  String get termsBody;

  /// No description provided for @legalAccept.
  ///
  /// In en, this message translates to:
  /// **'I have read and agree to the privacy policy and terms of service.'**
  String get legalAccept;

  /// No description provided for @mapTitle.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get mapTitle;

  /// No description provided for @mapUiOnly.
  ///
  /// In en, this message translates to:
  /// **'This map is a preview. Use Home or Search to find and book care.'**
  String get mapUiOnly;

  /// No description provided for @mapUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Map is unavailable right now.'**
  String get mapUnavailable;

  /// No description provided for @mapRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh map'**
  String get mapRefresh;

  /// No description provided for @mapZoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get mapZoomIn;

  /// No description provided for @mapZoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get mapZoomOut;

  /// No description provided for @errorValidation.
  ///
  /// In en, this message translates to:
  /// **'Please check the highlighted fields.'**
  String get errorValidation;

  /// No description provided for @errorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Please sign in to continue.'**
  String get errorUnauthorized;

  /// No description provided for @errorForbidden.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have access to this.'**
  String get errorForbidden;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find what you were looking for.'**
  String get errorNotFound;

  /// No description provided for @errorConflict.
  ///
  /// In en, this message translates to:
  /// **'This request conflicts with current availability.'**
  String get errorConflict;

  /// No description provided for @errorTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please try again later.'**
  String get errorTooManyRequests;

  /// No description provided for @errorServer.
  ///
  /// In en, this message translates to:
  /// **'The server is temporarily unavailable.'**
  String get errorServer;

  /// No description provided for @errorTimeout.
  ///
  /// In en, this message translates to:
  /// **'The request timed out. Try again.'**
  String get errorTimeout;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;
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
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
