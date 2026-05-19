class AnalyticsService {
  void logEvent(String name, Map<String, Object?> payload) {
    // TODO: replace with actual analytics SDK.
    // ignore: avoid_print
    print('[analytics] $name -> $payload');
  }
}
