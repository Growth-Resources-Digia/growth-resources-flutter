import 'package:digia_engage/digia_engage.dart';
import 'package:flutter/foundation.dart';

/// Owns the Digia Engage SDK for the app.
///
/// The access key is passed at build time and never committed:
/// `flutter run --dart-define-from-file=config/digia.json`.
abstract final class DigiaService {
  static const accessKey = String.fromEnvironment('DIGIA_ACCESS_KEY');

  static bool get isConfigured => accessKey.isNotEmpty;

  static bool _ready = false;

  /// True once [initialize] has finished without an error.
  static bool get isReady => _ready;

  static Future<void> initialize() async {
    if (!isConfigured) {
      debugPrint(
        'Digia Engage is off: no DIGIA_ACCESS_KEY. '
        'Run with --dart-define-from-file=config/digia.json.',
      );
      return;
    }
    try {
      await Digia.initialize(
        DigiaConfig(
          apiKey: accessKey,
          logLevel: kDebugMode ? DigiaLogLevel.verbose : DigiaLogLevel.error,
          fontFamily: 'Inter',
          themeMode: DigiaThemeMode.light,
        ),
      );
      _ready = true;
    } catch (error, stack) {
      debugPrint('Digia Engage failed to start: $error\n$stack');
    }
  }

  /// Tells Digia which screen is showing. Screen-triggered campaigns match
  /// against this name. An empty name clears it.
  static void reportScreen(String name) {
    if (!_ready) return;
    Digia.setCurrentScreen(name);
  }
}
