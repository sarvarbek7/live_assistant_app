import 'package:flutter/material.dart';
import '../money_manager/money_manager_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Assistant'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _MiniAppTile(
              title: 'Money Manager',
              icon: Icons.account_balance_wallet,
              color: Colors.green,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MoneyManagerPage()),
              ),
            ),
            const SizedBox(height: 16),
            _MiniAppTile(
              title: 'Task Manager',
              icon: Icons.checklist,
              color: Colors.blue,
              onTap: null, // placeholder
            ),
            const SizedBox(height: 16),
            _MiniAppTile(
              title: 'Habit Tracker',
              icon: Icons.loop,
              color: Colors.purple,
              onTap: null, // placeholder
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniAppTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  const _MiniAppTile({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(title),
        trailing: onTap != null
            ? const Icon(Icons.chevron_right)
            : const Text('Coming soon', style: TextStyle(color: Colors.grey, fontSize: 12)),
        onTap: onTap,
      ),
    );
  }
}
