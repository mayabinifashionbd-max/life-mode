import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FocusScreen extends StatefulWidget {
  const FocusScreen({super.key});
  @override
  State<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends State<FocusScreen> {
  bool enabled = false;
  TimeOfDay start = const TimeOfDay(hour: 10, minute: 0);
  TimeOfDay end = const TimeOfDay(hour: 22, minute: 0);

  @override
  void initState() { super.initState(); _load(); }
  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    setState(() {
      enabled = p.getBool('focus_enabled') ?? false;
      start = TimeOfDay(hour: p.getInt('focus_start_h') ?? 10, minute: p.getInt('focus_start_m') ?? 0);
      end = TimeOfDay(hour: p.getInt('focus_end_h') ?? 22, minute: p.getInt('focus_end_m') ?? 0);
    });
  }
  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setBool('focus_enabled', enabled);
    await p.setInt('focus_start_h', start.hour); await p.setInt('focus_start_m', start.minute);
    await p.setInt('focus_end_h', end.hour); await p.setInt('focus_end_m', end.minute);
  }
  Future<void> _pick(bool isStart) async {
    final picked = await showTimePicker(context: context, initialTime: isStart ? start : end);
    if (picked == null) return;
    setState(() { if (isStart) { start = picked; } else { end = picked; } });
    await _save();
  }
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    const Text('Focus mode', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
    const SizedBox(height: 8),
    const Text('Plan time away from distracting apps.', style: TextStyle(color: Colors.white70)),
    const SizedBox(height: 18),
    Card(child: SwitchListTile(title: const Text('Enable focus schedule'), subtitle: const Text('Saves your preferred schedule on this phone'), value: enabled, onChanged: (v) async { setState(() => enabled = v); await _save(); })),
    Card(child: Column(children: [
      ListTile(title: const Text('Start time'), subtitle: Text(start.format(context)), trailing: const Icon(Icons.schedule), onTap: () => _pick(true)),
      const Divider(height: 1),
      ListTile(title: const Text('End time'), subtitle: Text(end.format(context)), trailing: const Icon(Icons.schedule), onTap: () => _pick(false)),
    ])),
    const SizedBox(height: 12),
    const Text('Important: This starter only saves your schedule. It does not block apps or lock the phone. Real app blocking requires Android permissions/native services and separate iOS Screen Time capabilities.', style: TextStyle(color: Colors.orangeAccent)),
  ]);
}
