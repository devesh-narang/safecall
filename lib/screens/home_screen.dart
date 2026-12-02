import 'package:material_ui/material_ui.dart';

import '../models/call_settings.dart';
import '../services/settings_store.dart';

/// The first screen: pick the caller, language and delay, then start the fake call.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _store = SettingsStore();
  final _nameController = TextEditingController();

  CallSettings _settings = const CallSettings();
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _loadSettings() async {
    final saved = await _store.load();
    if (!mounted) return;
    setState(() {
      _settings = saved;
      _nameController.text = saved.customName;
      _loading = false;
    });
  }

  /// Updates the screen and saves the new choices straight away.
  void _update(CallSettings newSettings) {
    setState(() => _settings = newSettings);
    _store.save(newSettings);
  }

  void _startFakeCall() {
    // Day 1: just show a message. Day 2 will open the waiting screen.
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Fake call from ${_settings.displayName} '
            'in ${delayLabel(_settings.delaySeconds)}',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('SafeCall')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _sectionTitle('Who is calling'),
            SegmentedButton<Caller>(
              segments: const [
                ButtonSegment(value: Caller.papa, label: Text('Papa')),
                ButtonSegment(value: Caller.bhaiya, label: Text('Bhaiya')),
                ButtonSegment(value: Caller.custom, label: Text('Custom')),
              ],
              selected: {_settings.caller},
              onSelectionChanged: (picked) =>
                  _update(_settings.copyWith(caller: picked.first)),
            ),
            if (_settings.caller == Caller.custom) ...[
              const SizedBox(height: 12),
              TextField(
                controller: _nameController,
                maxLength: 20,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Caller name',
                  hintText: 'Enter a name',
                  border: OutlineInputBorder(),
                ),
                onChanged: (name) =>
                    _update(_settings.copyWith(customName: name)),
              ),
            ],
            const SizedBox(height: 24),
            _sectionTitle('Language'),
            SegmentedButton<CallLanguage>(
              segments: const [
                ButtonSegment(value: CallLanguage.hindi, label: Text('Hindi')),
                ButtonSegment(
                  value: CallLanguage.english,
                  label: Text('Indian English'),
                ),
              ],
              selected: {_settings.language},
              onSelectionChanged: (picked) =>
                  _update(_settings.copyWith(language: picked.first)),
            ),
            const SizedBox(height: 24),
            _sectionTitle('Call after'),
            SegmentedButton<int>(
              segments: [
                for (final seconds in delayOptions)
                  ButtonSegment(value: seconds, label: Text(delayLabel(seconds))),
              ],
              selected: {_settings.delaySeconds},
              onSelectionChanged: (picked) =>
                  _update(_settings.copyWith(delaySeconds: picked.first)),
            ),
            const SizedBox(height: 40),
            FilledButton.icon(
              onPressed: _settings.isReady ? _startFakeCall : null,
              icon: const Icon(Icons.call),
              label: const Text('Start fake call'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
                textStyle: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: Theme.of(context).textTheme.titleMedium),
    );
  }
}
