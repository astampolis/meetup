import 'package:flutter/material.dart';

import '../../core/app_scope.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = AppScope.of(context).currentUser;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: Text(user.name),
            subtitle: Text(user.bio),
            trailing: Chip(label: Text('Reliability ${user.reliabilityScore}')),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            children: user.interests.map((interest) => Chip(label: Text(interest))).toList(),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              title: const Text('Reputation'),
              subtitle: Text('Rating ${user.rating} • XP ${user.xp} • Streak ${user.streak}'),
            ),
          ),
          Card(
            child: ListTile(
              title: const Text('Badges'),
              subtitle: Text(user.badges.join(' • ')),
            ),
          ),
          const Card(
            child: ListTile(
              title: Text('Privacy options'),
              subtitle: Text('Anonymous mode, selective profile fields, and trusted circles.'),
            ),
          ),
          const Card(
            child: ListTile(
              title: Text('Growth'),
              subtitle: Text('Invite credits, shareable memories, and re-match history.'),
            ),
          ),
        ],
      ),
    );
  }
}
