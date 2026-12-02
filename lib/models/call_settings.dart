/// Who is "calling".
enum Caller { papa, bhaiya, custom }

/// Which language the voice clips are in.
enum CallLanguage { hindi, english }

/// The delay choices shown on the home screen, in seconds.
const List<int> delayOptions = [10, 30, 60, 300];

/// All the choices the user makes on the home screen, kept together.
class CallSettings {
  const CallSettings({
    this.caller = Caller.papa,
    this.customName = '',
    this.language = CallLanguage.hindi,
    this.delaySeconds = 30,
  });

  final Caller caller;
  final String customName;
  final CallLanguage language;
  final int delaySeconds;

  /// The name shown on the incoming-call screen.
  String get displayName {
    switch (caller) {
      case Caller.papa:
        return 'Papa';
      case Caller.bhaiya:
        return 'Bhaiya';
      case Caller.custom:
        return customName.trim();
    }
  }

  /// True when the call can start (a custom caller needs a name).
  bool get isReady => displayName.isNotEmpty;

  /// Makes a copy with some values changed.
  CallSettings copyWith({
    Caller? caller,
    String? customName,
    CallLanguage? language,
    int? delaySeconds,
  }) {
    return CallSettings(
      caller: caller ?? this.caller,
      customName: customName ?? this.customName,
      language: language ?? this.language,
      delaySeconds: delaySeconds ?? this.delaySeconds,
    );
  }
}

/// Turns a delay in seconds into friendly text, e.g. 30 -> "30s", 60 -> "1 min".
String delayLabel(int seconds) {
  if (seconds < 60) return '${seconds}s';
  return '${seconds ~/ 60} min';
}
