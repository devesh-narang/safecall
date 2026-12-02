import 'package:shared_preferences/shared_preferences.dart';

import '../models/call_settings.dart';

/// Saves and loads the home-screen choices on the phone,
/// so they are remembered after the app is closed.
class SettingsStore {
  static const _callerKey = 'caller';
  static const _customNameKey = 'customName';
  static const _languageKey = 'language';
  static const _delayKey = 'delaySeconds';

  /// Reads the saved choices. Anything missing or invalid falls back to the default.
  Future<CallSettings> load() async {
    final prefs = await SharedPreferences.getInstance();
    const defaults = CallSettings();

    final delay = prefs.getInt(_delayKey);

    return CallSettings(
      caller: Caller.values.asNameMap()[prefs.getString(_callerKey)] ??
          defaults.caller,
      customName: prefs.getString(_customNameKey) ?? defaults.customName,
      language: CallLanguage.values.asNameMap()[prefs.getString(_languageKey)] ??
          defaults.language,
      delaySeconds:
          delayOptions.contains(delay) ? delay! : defaults.delaySeconds,
    );
  }

  /// Writes all the choices.
  Future<void> save(CallSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_callerKey, settings.caller.name);
    await prefs.setString(_customNameKey, settings.customName);
    await prefs.setString(_languageKey, settings.language.name);
    await prefs.setInt(_delayKey, settings.delaySeconds);
  }
}
