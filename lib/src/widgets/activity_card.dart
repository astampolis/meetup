import 'package:flutter/material.dart';

import '../core/models.dart';

class ActivityCard extends StatelessWidget {
  const ActivityCard({required this.activity, required this.onTap, super.key});

  final Activity activity;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final time = TimeOfDay.fromDateTime(activity.startsAt).format(context);
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: activity.categoryColor,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(activity.title, style: Theme.of(context).textTheme.titleMedium),
                  ),
                  if (activity.instantJoin)
                    const Chip(label: Text('Instant'), visualDensity: VisualDensity.compact),
                ],
              ),
              const SizedBox(height: 8),
              Text('${activity.location} • $time'),
              const SizedBox(height: 4),
              Text('\$${activity.price.toStringAsFixed(0)} + deposit \$${activity.deposit.toStringAsFixed(0)}'),
              const SizedBox(height: 6),
              Text('Seats ${activity.bookedSeats}/${activity.seats}'),
            ],
          ),
        ),
      ),
    );
  }
}
