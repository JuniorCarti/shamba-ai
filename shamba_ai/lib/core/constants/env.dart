import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {
  static String get mapboxToken =>
      dotenv.env['MAPBOX_ACCESS_TOKEN'] ?? const String.fromEnvironment('MAPBOX_ACCESS_TOKEN', defaultValue: '');

  static String get sentryDsn =>
      dotenv.env['SENTRY_DSN'] ?? const String.fromEnvironment('SENTRY_DSN', defaultValue: '');
}
