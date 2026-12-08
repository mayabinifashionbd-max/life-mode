import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class NoorScreen extends StatefulWidget {
  const NoorScreen({super.key});
  @override
  State<NoorScreen> createState() => _NoorScreenState();
}

class _NoorScreenState extends State<NoorScreen> {
  final controller = TextEditingController();
  final messages = <String>[
    'Assalamu Alaikum! I am Noor AI. Ask me an Islamic learning question. Live AI answers are not connected in this starter build.'
  ];

  @override
  void dispose() { controller.dispose(); super.dispose(); }

  void send() {
    final value = controller.text.trim();
    if (value.isEmpty) return;
    setState(() {
      messages.add('You: $value');
      messages.add('Noor AI: This demo is not connected to an AI service yet. A secure backend and verified Islamic sources must be configured before factual answers are enabled.');
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Noor AI'), actions: const [Padding(padding: EdgeInsets.only(right: 16), child: Icon(Icons.auto_awesome, color: AppTheme.gold))]),
    body: Column(children: [
      Expanded(child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: messages.length,
        itemBuilder: (_, i) => Align(
          alignment: i.isOdd ? Alignment.centerEnd : Alignment.centerStart,
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            constraints: const BoxConstraints(maxWidth: 320),
            decoration: BoxDecoration(color: i.isOdd ? const Color(0xFF24477C) : AppTheme.surface, borderRadius: BorderRadius.circular(16)),
            child: Text(messages[i]),
          ),
        ),
      )),
      Padding(padding: const EdgeInsets.fromLTRB(12, 8, 12, 14), child: Row(children: [
        Expanded(child: TextField(controller: controller, decoration: const InputDecoration(hintText: 'Write your question...', filled: true, border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(18)))))),
        const SizedBox(width: 8),
        IconButton.filled(onPressed: send, icon: const Icon(Icons.send)),
      ])),
      const Padding(padding: EdgeInsets.only(bottom: 8), child: Text('Voice conversation will be enabled after secure AI backend setup.', style: TextStyle(fontSize: 11, color: Colors.white54))),
    ]),
  );
}
