import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';

class IslamicScreen extends StatefulWidget {
  const IslamicScreen({super.key});
  @override
  State<IslamicScreen> createState() => _IslamicScreenState();
}

class _IslamicScreenState extends State<IslamicScreen> {
  int count = 0;
  @override
  void initState() { super.initState(); _load(); }
  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    setState(() => count = p.getInt('tasbih_count') ?? 0);
  }
  Future<void> _increment() async {
    final p = await SharedPreferences.getInstance();
    setState(() => count++);
    await p.setInt('tasbih_count', count);
  }
  Future<void> _reset() async {
    final p = await SharedPreferences.getInstance();
    setState(() => count = 0);
    await p.setInt('tasbih_count', 0);
  }

  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    const Text('Islamic life', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
    const SizedBox(height: 16),
    _section(Icons.menu_book, 'Quran', 'Quran reading and translation integration planned'),
    _section(Icons.library_books, 'Hadith', 'Hadith collection with source and grading integration planned'),
    _section(Icons.volunteer_activism, 'Dua & Adhkar', 'Daily duas and remembrance collection planned'),
    _section(Icons.explore, 'Qibla', 'Compass and location permission integration planned'),
    _section(Icons.access_time, 'Prayer times', 'Prayer calculation and location configuration planned'),
    const SizedBox(height: 18),
    Card(child: Padding(padding: const EdgeInsets.all(20), child: Column(children: [
      const Text('Digital Tasbih', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      Text('$count', style: const TextStyle(fontSize: 48, color: AppTheme.gold, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        FilledButton.icon(onPressed: _increment, icon: const Icon(Icons.add), label: const Text('Count')),
        const SizedBox(width: 10),
        OutlinedButton(onPressed: _reset, child: const Text('Reset')),
      ]),
    ]))),
  ]);
  Widget _section(IconData icon, String title, String subtitle) => Card(
    child: ListTile(leading: Icon(icon, color: AppTheme.gold), title: Text(title), subtitle: Text(subtitle)),
  );
}
