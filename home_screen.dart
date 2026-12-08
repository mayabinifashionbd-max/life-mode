import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.all(20), children: [
      const SizedBox(height: 12),
      Row(children: const [
        Icon(Icons.nightlight_round, color: AppTheme.gold, size: 30),
        SizedBox(width: 10),
        Text('LIFE MODE', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold, letterSpacing: 2)),
      ]),
      const SizedBox(height: 26),
      const Text('Assalamu Alaikum', style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
      const SizedBox(height: 6),
      Text('Build a better day, one good habit at a time.', style: TextStyle(color: Colors.white.withOpacity(.7))),
      const SizedBox(height: 22),
      Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF233D6B), Color(0xFF172643)]),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppTheme.gold.withOpacity(.35)),
        ),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ', style: TextStyle(fontSize: 22, color: AppTheme.gold)),
          SizedBox(height: 12),
          Text('Start with the name of Allah', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
          SizedBox(height: 5),
          Text('Make today meaningful.', style: TextStyle(color: Colors.white70)),
        ]),
      ),
      const SizedBox(height: 22),
      const Text('Your daily essentials', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      _tile(Icons.mosque, 'Prayer & worship', 'Prayer times and daily worship tools'),
      _tile(Icons.menu_book, 'Quran & Hadith', 'Read trusted Islamic references'),
      _tile(Icons.self_improvement, 'Daily adhkar', 'Remember Allah throughout your day'),
      _tile(Icons.shield_moon, 'Focus mode', 'Create healthier digital habits'),
      _tile(Icons.auto_awesome, 'Noor AI', 'Ask questions and explore learning tools'),
      const SizedBox(height: 16),
      Text('Note: Prayer calculations, live AI, notifications and app blocking require setup in later integrations.', style: TextStyle(color: Colors.white.withOpacity(.55), fontSize: 12)),
    ]);
  }

  Widget _tile(IconData icon, String title, String subtitle) => Card(
    child: ListTile(leading: Icon(icon, color: AppTheme.gold), title: Text(title), subtitle: Text(subtitle), trailing: const Icon(Icons.chevron_right)),
  );
}
