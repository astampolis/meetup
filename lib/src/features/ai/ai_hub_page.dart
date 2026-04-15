import 'package:flutter/material.dart';

import '../../core/app_scope.dart';

class AiHubPage extends StatelessWidget {
  const AiHubPage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final suggestions = state.aiSuggestions();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('AI Concierge', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          const Text('Mood & personality matching, smart scheduling, and auto-group creation.'),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.bolt),
            label: const Text("I'm free tonight"),
          ),
          const SizedBox(height: 16),
          ...suggestions.map(
            (s) => Card(
              child: ListTile(
                leading: const Icon(Icons.auto_awesome),
                title: Text(s.title),
                subtitle: Text(s.reason),
                trailing: Text('${(s.confidence * 100).toStringAsFixed(0)}%'),
              ),
            ),
          ),
          const SizedBox(height: 8),
          const ListTile(
            leading: Icon(Icons.shield_outlined),
            title: Text('Risk monitoring enabled'),
            subtitle: Text('AI moderation scans for abusive behavior and suspicious payment activity.'),
          ),
        ],
      ),
    );
  }
}
