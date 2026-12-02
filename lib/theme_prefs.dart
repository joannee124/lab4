// FINAL TASK: remember the Light / Dark choice between app runs.
//
// FlutterSecureStorage keeps an encrypted key-value pair. On Android the
// encryption key lives in the Android Keystore, so the value cannot be read
// by other apps or from a copied data folder.
//
//   key:   app_theme_mode
//   value: 'dark' or 'light'
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ThemePrefs {
  ThemePrefs._();

  static const _key = 'app_theme_mode';
  static const _storage = FlutterSecureStorage();

  /// Returns true for Dark mode. Dark is the default the first time
  /// (nothing saved yet) or if the storage cannot be read.
  static Future<bool> loadThemeMode() async {
    try {
      final value = await _storage.read(key: _key);
      return value != 'light';
    } catch (e) {
      debugPrint('ThemePrefs.loadThemeMode failed: $e');
      return true;
    }
  }

  /// Saves 'dark' or 'light' under app_theme_mode.
  static Future<void> saveThemeMode(bool isDarkMode) async {
    try {
      await _storage.write(key: _key, value: isDarkMode ? 'dark' : 'light');
    } catch (e) {
      debugPrint('ThemePrefs.saveThemeMode failed: $e');
    }
  }
}
