/// Stable configuration for the Danna mobile client.
abstract final class ApiConstants {
  /// Production API. Kept intentionally fixed for this deployment.
  static const String baseUrl =
      'https://backend-production-e2af4133.up.railway.app';

  // Shorter attempts plus retry make cold Railway starts recover quickly
  // instead of blocking the UI for a full timeout per attempt.
  static const Duration connectTimeout = Duration(seconds: 8);
  static const Duration sendTimeout = Duration(seconds: 12);
  static const Duration receiveTimeout = Duration(seconds: 12);

  static const int defaultPageSize = 15;
  static const int mapPageSize = 50;
  static const int maxRetries = 2;

  /// How long cached hospital results are considered fresh enough to skip an
  /// immediate network refresh. Stale data is still shown while refreshing.
  static const Duration hospitalCacheFreshFor = Duration(seconds: 60);

  /// Polling intervals for the polling-only notification/message architecture.
  static const Duration messagesPollInterval = Duration(seconds: 20);
  static const Duration bookingsPollInterval = Duration(seconds: 30);

  static const String tokenKey = 'danna.auth_token';
  static const String localeKey = 'danna.locale';
  static const String onboardingKey = 'danna.onboarding_complete';
  static const String lastSeenBookingKey = 'danna.last_seen_booking_status';
  static const String lastSeenMessageKey = 'danna.last_seen_message';
}
