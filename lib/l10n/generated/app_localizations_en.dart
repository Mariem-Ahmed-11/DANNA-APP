// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Danna';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get retry => 'Retry';

  @override
  String get loading => 'Loading...';

  @override
  String get noData => 'No data';

  @override
  String get search => 'Search';

  @override
  String get filter => 'Filter';

  @override
  String get all => 'All';

  @override
  String get back => 'Back';

  @override
  String get next => 'Next';

  @override
  String get submit => 'Submit';

  @override
  String get signIn => 'Sign in';

  @override
  String get signUp => 'Create account';

  @override
  String get signOut => 'Sign out';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get arabic => 'Arabic';

  @override
  String get settings => 'Settings';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get termsOfService => 'Terms of service';

  @override
  String get about => 'About';

  @override
  String get close => 'Close';

  @override
  String get confirm => 'Confirm';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get optional => 'Optional';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get fullName => 'Full name';

  @override
  String get phone => 'Phone number';

  @override
  String get address => 'Address';

  @override
  String get city => 'City';

  @override
  String get governorate => 'Governorate';

  @override
  String get dateOfBirth => 'Date of birth';

  @override
  String get notes => 'Notes';

  @override
  String get send => 'Send';

  @override
  String get today => 'Today';

  @override
  String get justNow => 'Just now';

  @override
  String get tryAgain => 'Try again';

  @override
  String get success => 'Success';

  @override
  String get unknownError => 'Something went wrong';

  @override
  String get offlineMessage =>
      'You appear to be offline. Check your connection and try again.';

  @override
  String get sessionExpired => 'Your session expired. Please sign in again.';

  @override
  String get onboardingTitle1 => 'Care when it matters most';

  @override
  String get onboardingBody1 =>
      'Find neonatal intensive care beds and request a booking in minutes.';

  @override
  String get onboardingTitle2 => 'Compare with confidence';

  @override
  String get onboardingBody2 =>
      'Review hospital-reported capacity, services and costs before you request.';

  @override
  String get onboardingTitle3 => 'Stay updated';

  @override
  String get onboardingBody3 =>
      'Track your requests and messages from one place.';

  @override
  String get getStarted => 'Get started';

  @override
  String get skip => 'Skip';

  @override
  String get onboardingDisclaimer =>
      'Availability is reported by hospitals and is not a confirmed reservation.';

  @override
  String get authWelcome => 'Welcome back';

  @override
  String get authSubtitle => 'Sign in to manage your care requests';

  @override
  String get loginTitle => 'Sign in';

  @override
  String get registerTitle => 'Create your account';

  @override
  String get haveAccount => 'Already have an account?';

  @override
  String get noAccount => 'New to Danna?';

  @override
  String get passwordMin => 'Use at least 12 characters';

  @override
  String get agreePrivacy => 'I agree to the privacy policy and terms';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get resetPassword => 'Reset password';

  @override
  String get resetSent => 'If an account exists, a reset link has been sent.';

  @override
  String get invalidCredentials => 'Invalid email or password';

  @override
  String get accountInactive => 'This account is not active.';

  @override
  String get changePassword => 'Change password';

  @override
  String get currentPassword => 'Current password';

  @override
  String get newPassword => 'New password';

  @override
  String get passwordChanged => 'Password changed successfully';

  @override
  String get logoutConfirm => 'Sign out?';

  @override
  String get logoutConfirmBody =>
      'You will need to sign in again to manage bookings.';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get navHome => 'Home';

  @override
  String get navSearch => 'Search';

  @override
  String get navBookings => 'Bookings';

  @override
  String get navMessages => 'Messages';

  @override
  String get navProfile => 'Profile';

  @override
  String get navMap => 'Map';

  @override
  String homeGreeting(String name) {
    return 'Hello, $name';
  }

  @override
  String get homeSubtitle => 'Find the right neonatal care for your baby';

  @override
  String get homeSearchHint => 'Search hospitals or cities';

  @override
  String get homeAvailableOnly => 'Available now';

  @override
  String get homeViewAll => 'View all';

  @override
  String get homeFeatured => 'Hospitals';

  @override
  String get homeNoHospitals => 'No hospitals to show yet';

  @override
  String get homeAvailabilityDisclaimer =>
      'Availability is hospital-reported and not guaranteed.';

  @override
  String homeHospitalsCount(int count) {
    return '$count hospitals';
  }

  @override
  String homeBedsCount(int count) {
    return '$count beds available';
  }

  @override
  String get homeQuickSearch => 'Explore hospitals';

  @override
  String get homeBrowseMap => 'Map preview';

  @override
  String get searchTitle => 'Search hospitals';

  @override
  String get searchHint => 'Hospital name or city';

  @override
  String get searchFilters => 'Filters';

  @override
  String get searchResults => 'Results';

  @override
  String get searchNoResults => 'No hospitals found';

  @override
  String get searchNoResultsBody =>
      'Try a different search or clear your filters.';

  @override
  String get searchClearFilters => 'Clear filters';

  @override
  String get searchSort => 'Sort by';

  @override
  String get searchSortName => 'Name';

  @override
  String get searchSortAvailability => 'Availability';

  @override
  String get searchAvailableOnly => 'Only with available beds';

  @override
  String get searchCity => 'City';

  @override
  String get searchGovernorate => 'Governorate';

  @override
  String searchResultCount(int count) {
    return '$count results';
  }

  @override
  String get searchLoadingMore => 'Loading more...';

  @override
  String get searchAllLoaded => 'You have seen all results';

  @override
  String get searchLoadMore => 'Load more';

  @override
  String get searchSelectCity => 'All cities';

  @override
  String get searchSelectGovernorate => 'All governorates';

  @override
  String get hospitalDetails => 'Hospital details';

  @override
  String get hospitalOverview => 'Overview';

  @override
  String get hospitalContact => 'Contact';

  @override
  String get hospitalWorkingHours => 'Working hours';

  @override
  String get hospitalServices => 'Services';

  @override
  String get hospitalUnits => 'Incubator units';

  @override
  String hospitalAvailableBeds(int count) {
    return '$count available';
  }

  @override
  String hospitalTotalBeds(int count) {
    return '$count total';
  }

  @override
  String get hospitalPrice => 'Price per day';

  @override
  String get hospitalPriceUnavailable => 'Price on request';

  @override
  String get hospitalNoUnits => 'Capacity details are not available';

  @override
  String get hospitalOpenMap => 'Open in maps';

  @override
  String get hospitalCall => 'Call';

  @override
  String get hospitalWebsite => 'Website';

  @override
  String get hospitalAvailabilityNote =>
      'Reported by the hospital; confirm after your request is reviewed.';

  @override
  String hospitalUpdated(String time) {
    return 'Updated $time';
  }

  @override
  String get hospitalGallery => 'Photos';

  @override
  String get hospitalNoDescription => 'No description provided.';

  @override
  String hospitalCityGovernorate(String city, String governorate) {
    return '$city, $governorate';
  }

  @override
  String get bookingNew => 'New request';

  @override
  String get bookingMyBookings => 'My bookings';

  @override
  String get bookingNoBookings => 'No bookings yet';

  @override
  String get bookingNoBookingsBody =>
      'When you request a bed, it will appear here.';

  @override
  String get bookingReference => 'Reference';

  @override
  String get bookingStatus => 'Status';

  @override
  String get bookingHospital => 'Hospital';

  @override
  String get bookingUnit => 'Unit';

  @override
  String get bookingQuantity => 'Number of incubators';

  @override
  String get bookingStartDate => 'Requested start date';

  @override
  String get bookingEndDate => 'Requested end date';

  @override
  String get bookingGuardianName => 'Guardian full name';

  @override
  String get bookingGuardianPhone => 'Guardian phone';

  @override
  String get bookingRelationship => 'Relationship to baby';

  @override
  String get bookingMedicalInfo => 'Medical information';

  @override
  String get bookingCareDetails => 'Required care details';

  @override
  String get bookingCurrentLocation => 'Current location';

  @override
  String get bookingEstimatedPrice => 'Estimated price';

  @override
  String get bookingSubmit => 'Submit request';

  @override
  String get bookingConfirmTitle => 'Review your request';

  @override
  String get bookingCancel => 'Cancel booking';

  @override
  String get bookingCancelConfirm => 'Cancel this booking?';

  @override
  String get bookingCancelConfirmBody => 'This action cannot be undone.';

  @override
  String get bookingTimeline => 'Status history';

  @override
  String get bookingReason => 'Reason';

  @override
  String get bookingNewborn => 'Baby';

  @override
  String get bookingSelectNewborn => 'Select a baby';

  @override
  String get bookingAddNewborn => 'Add a baby';

  @override
  String get bookingNoNewborns => 'Add a baby profile first';

  @override
  String get bookingNoCapacity => 'No capacity available';

  @override
  String get bookingCapacityError =>
      'The requested capacity is no longer available.';

  @override
  String get bookingCreated => 'Request submitted';

  @override
  String get bookingDetail => 'Booking details';

  @override
  String get bookingDocuments => 'Documents';

  @override
  String get bookingUploadDocument => 'Upload document';

  @override
  String get bookingDocumentType => 'Document type';

  @override
  String get bookingDownload => 'Download';

  @override
  String get bookingNoDocuments => 'No documents uploaded';

  @override
  String get bookingUploadHint => 'PDF, JPG or PNG up to 10 MB';

  @override
  String get bookingSelectHospital => 'Select hospital';

  @override
  String get bookingSelectUnit => 'Select unit';

  @override
  String get bookingCancelled => 'Booking cancelled';

  @override
  String get bookingValidUntil =>
      'Availability is confirmed by the hospital after review.';

  @override
  String get statusPendingReview => 'Pending review';

  @override
  String get statusAdditionalInfo => 'More information needed';

  @override
  String get statusAccepted => 'Accepted';

  @override
  String get statusRejected => 'Rejected';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusConfirmed => 'Confirmed';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusUnknown => 'Unknown';

  @override
  String get newbornTitle => 'Babies';

  @override
  String get newbornAdd => 'Add baby';

  @override
  String get newbornEdit => 'Edit baby';

  @override
  String get newbornDelete => 'Delete';

  @override
  String get newbornDeleteConfirm => 'Delete this profile?';

  @override
  String get newbornDeleteConfirmBody =>
      'Profiles with bookings cannot be deleted.';

  @override
  String get newbornNoNewborns => 'No baby profiles yet';

  @override
  String get newbornNoNewbornsBody =>
      'Add a profile before requesting a booking.';

  @override
  String get newbornFullName => 'Baby\'s name';

  @override
  String get newbornGender => 'Gender';

  @override
  String get male => 'Male';

  @override
  String get female => 'Female';

  @override
  String get medicalNotes => 'Medical notes';

  @override
  String get requiredCareDetails => 'Required care';

  @override
  String get currentLocation => 'Current location';

  @override
  String get newbornCreated => 'Profile added';

  @override
  String get newbornUpdated => 'Profile updated';

  @override
  String get newbornDeleted => 'Profile deleted';

  @override
  String get newbornCannotDelete =>
      'This profile has bookings and cannot be deleted.';

  @override
  String get newbornAge => 'Age';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileAccount => 'Account';

  @override
  String get profilePersonal => 'Personal details';

  @override
  String get profilePatient => 'Patient details';

  @override
  String get profileEdit => 'Edit profile';

  @override
  String get profileSaved => 'Profile saved';

  @override
  String get profileLanguage => 'App language';

  @override
  String get profileEmergencyName => 'Emergency contact';

  @override
  String get profileEmergencyPhone => 'Emergency phone';

  @override
  String get profileAbout => 'About Danna';

  @override
  String get profileSignOut => 'Sign out';

  @override
  String profileVersion(String version) {
    return 'Version $version';
  }

  @override
  String get messagesTitle => 'Messages';

  @override
  String get messagesNoThreads => 'No conversations yet';

  @override
  String get messagesNoThreadsBody =>
      'Start a conversation from one of your bookings.';

  @override
  String get messagesNewThread => 'New conversation';

  @override
  String get messagesSelectBooking => 'Select a booking';

  @override
  String get messagesSubject => 'Subject';

  @override
  String get messagesBody => 'Write a message';

  @override
  String messagesUnread(int count) {
    return '$count unread';
  }

  @override
  String get messagesMarkRead => 'Mark as read';

  @override
  String get messagesEmptyThread => 'No messages in this conversation yet.';

  @override
  String get messagesReplyFromHospital =>
      'Replies from the hospital appear here.';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEmpty => 'You\'re all caught up';

  @override
  String get notificationsMarkAllRead => 'Mark all as read';

  @override
  String notificationBookingStatus(String reference, String status) {
    return 'Booking $reference is now $status';
  }

  @override
  String notificationNewMessage(String name) {
    return 'New message from $name';
  }

  @override
  String notificationUnread(int count) {
    return '$count new';
  }

  @override
  String get privacyTitle => 'Privacy policy';

  @override
  String get termsTitle => 'Terms of service';

  @override
  String get privacyBody =>
      'We use your data only to manage your care requests. Availability information is provided by hospitals.';

  @override
  String get termsBody =>
      'Requests are not confirmed reservations. Final availability and pricing are confirmed by the hospital.';

  @override
  String get legalAccept =>
      'I have read and agree to the privacy policy and terms of service.';

  @override
  String get mapTitle => 'Map';

  @override
  String get mapUiOnly =>
      'This map is a preview. Use Home or Search to find and book care.';

  @override
  String get mapUnavailable => 'Map is unavailable right now.';

  @override
  String get mapRefresh => 'Refresh map';

  @override
  String get errorValidation => 'Please check the highlighted fields.';

  @override
  String get errorUnauthorized => 'Please sign in to continue.';

  @override
  String get errorForbidden => 'You don\'t have access to this.';

  @override
  String get errorNotFound => 'We couldn\'t find what you were looking for.';

  @override
  String get errorConflict =>
      'This request conflicts with current availability.';

  @override
  String get errorTooManyRequests =>
      'Too many attempts. Please try again later.';

  @override
  String get errorServer => 'The server is temporarily unavailable.';

  @override
  String get errorTimeout => 'The request timed out. Try again.';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';
}
