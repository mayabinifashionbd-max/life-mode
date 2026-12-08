import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    const Text('Profile & settings', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
    const SizedBox(height: 18),
    const CircleAvatar(radius: 36, child: Icon(Icons.person, size: 38)),
    const SizedBox(height: 10),
    const Center(child: Text('LIFE MODE user', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600))),
    const SizedBox(height: 24),
    const ListTile(leading: Icon(Icons.language), title: Text('Language'), subtitle: Text('Bangla / English — language selector to be added')),
    const ListTile(leading: Icon(Icons.dark_mode), title: Text('Appearance'), subtitle: Text('Navy theme')),
    const ListTile(leading: Icon(Icons.privacy_tip_outlined), title: Text('Privacy'), subtitle: Text('Privacy policy and data controls must be completed before public release')),
    const ListTile(leading: Icon(Icons.info_outline), title: Text('About'), subtitle: Text('LIFE MODE • Version 1.0.0')),
  ]);
}
