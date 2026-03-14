import 'package:flutter/material.dart';
import 'add_entry/add_entry_page.dart';
import 'categories/categories_page.dart';
import 'statistics/statistics_page.dart';

class MoneyManagerPage extends StatefulWidget {
  const MoneyManagerPage({super.key});

  @override
  State<MoneyManagerPage> createState() => _MoneyManagerPageState();
}

class _MoneyManagerPageState extends State<MoneyManagerPage> {
  int _selectedIndex = 0;

  final List<Widget> _tabs = const [
    _TransactionsTab(),
    StatisticsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Money Manager'),
        actions: [
          IconButton(
            icon: const Icon(Icons.category),
            tooltip: 'Categories',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CategoriesPage()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Settings',
            onPressed: () {
              // TODO: open currency settings
            },
          ),
          IconButton(
            icon: const Icon(Icons.sync),
            tooltip: 'Sync',
            onPressed: () {
              // TODO: trigger manual sync
            },
          ),
        ],
      ),
      body: _tabs[_selectedIndex],
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddEntryPage()),
              ),
              child: const Icon(Icons.add),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.list), label: 'Transactions'),
          NavigationDestination(icon: Icon(Icons.pie_chart), label: 'Statistics'),
        ],
      ),
    );
  }
}

class _TransactionsTab extends StatelessWidget {
  const _TransactionsTab();

  @override
  Widget build(BuildContext context) {
    // TODO: replace with real data from service
    return const Center(
      child: Text('No transactions yet.\nTap + to add one.', textAlign: TextAlign.center),
    );
  }
}
