import 'package:flutter/material.dart';

import '../../core/app_scope.dart';
import '../../core/models.dart';
import '../../widgets/activity_card.dart';
import '../booking/booking_sheet.dart';

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final activities = state.activities;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Join in a few taps', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Location, activity, or vibe',
                border: OutlineInputBorder(),
              ),
              onChanged: state.setSearch,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('All moods'),
                  selected: state.selectedMood == null,
                  onSelected: (_) => state.setMood(null),
                ),
                ...MoodTag.values.map(
                  (mood) => ChoiceChip(
                    label: Text(mood.name),
                    selected: state.selectedMood == mood,
                    onSelected: (_) => state.setMood(mood),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: activities.length,
                itemBuilder: (context, index) {
                  final activity = activities[index];
                  return ActivityCard(
                    activity: activity,
                    onTap: () {
                      showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        builder: (_) => BookingSheet(activity: activity),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
