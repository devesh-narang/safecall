# SafeCall

A women's safety app for Android. It fakes an incoming phone call from Papa, Bhaiya, or a name you choose, so you have a reason to leave an uncomfortable situation. When you answer, a pre-recorded voice says he knows where you are and is arriving in a few minutes.

Works fully offline: no account, no internet, no location tracking.

## Status
**Day 1 of 5.** The home screen is done: caller, language and delay pickers that remember your choices. The fake call itself comes on Days 2–4. See [SPEC.md](SPEC.md) for the full plan.

## How to run
1. Install the [Flutter SDK](https://docs.flutter.dev/get-started/install) and Android Studio.
2. Start an Android emulator (this project uses "Pixel API 34").
3. In this folder, run:
   ```
   flutter pub get
   flutter run
   ```
