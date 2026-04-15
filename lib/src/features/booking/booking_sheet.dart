import 'package:flutter/material.dart';

import '../../core/app_scope.dart';
import '../../core/mock_data.dart';
import '../../core/models.dart';

class BookingSheet extends StatelessWidget {
  const BookingSheet({required this.activity, super.key});

  final Activity activity;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final commission = activity.price * 0.12;
    final total = activity.price + commission + activity.deposit;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(activity.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(activity.description),
            const SizedBox(height: 12),
            Text('Cancellation: free ${defaultPolicy.freeUntilHours}h before start; ${
              (defaultPolicy.refundRate * 100).toInt()}% refund after.'),
            const SizedBox(height: 12),
            Text('Base: \$${activity.price.toStringAsFixed(2)}'),
            Text('Platform fee: \$${commission.toStringAsFixed(2)}'),
            Text('Deposit/no-show protection: \$${activity.deposit.toStringAsFixed(2)}'),
            const Divider(),
            Text('Total due now: \$${total.toStringAsFixed(2)}'),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: activity.remainingSeats <= 0
                        ? null
                        : () {
                            final booking = state.bookActivity(activity);
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Booked (${booking.status.name}). QR check-in generated.',
                                ),
                              ),
                            );
                          },
                    icon: const Icon(Icons.qr_code_2),
                    label: Text(activity.remainingSeats <= 0 ? 'Join Waitlist' : 'Book & Pay'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
