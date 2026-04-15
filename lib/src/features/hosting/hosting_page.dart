import 'package:flutter/material.dart';

import '../../core/app_scope.dart';
import '../../core/models.dart';

class HostingPage extends StatefulWidget {
  const HostingPage({super.key});

  @override
  State<HostingPage> createState() => _HostingPageState();
}

class _HostingPageState extends State<HostingPage> {
  final titleCtrl = TextEditingController();
  final locationCtrl = TextEditingController();
  final priceCtrl = TextEditingController(text: '10');
  final seatsCtrl = TextEditingController(text: '6');

  @override
  void dispose() {
    titleCtrl.dispose();
    locationCtrl.dispose();
    priceCtrl.dispose();
    seatsCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Host activity', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            const Text('Set seats, pricing, policy, and participant approvals.'),
            const SizedBox(height: 16),
            TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'Title')),
            TextField(controller: locationCtrl, decoration: const InputDecoration(labelText: 'Location')),
            TextField(
              controller: priceCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Price (USD)'),
            ),
            TextField(
              controller: seatsCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Seats'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                final activity = Activity(
                  id: 'a${DateTime.now().millisecondsSinceEpoch}',
                  title: titleCtrl.text,
                  category: ActivityCategory.social,
                  location: locationCtrl.text,
                  startsAt: DateTime.now().add(const Duration(days: 1)),
                  price: double.tryParse(priceCtrl.text) ?? 10,
                  seats: int.tryParse(seatsCtrl.text) ?? 6,
                  bookedSeats: 0,
                  hostId: state.currentUser.id,
                  moodTags: const [MoodTag.social],
                  interests: const ['Community'],
                  languages: const ['English'],
                  instantJoin: false,
                  timeLimited: false,
                  description: 'Hosted with approval queue and trust protections.',
                  bringAFriendAllowed: true,
                  voiceIntroRequired: false,
                  deposit: 5,
                );
                state.addActivity(activity);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Activity created. Pending attendees can be approved/rejected.')),
                );
              },
              child: const Text('Create activity'),
            ),
          ],
        ),
      ),
    );
  }
}
