import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/status_badge_widget.dart';

class ActivityBookingBarWidget extends StatelessWidget {
  final Map<String, dynamic> activity;
  final bool bringFriend;
  final VoidCallback onBook;
  final VoidCallback onWaitlist;
  final bool isWaitlisted;
  final bool isTablet;

  const ActivityBookingBarWidget({
    super.key,
    required this.activity,
    required this.bringFriend,
    required this.onBook,
    required this.onWaitlist,
    required this.isWaitlisted,
    this.isTablet = false,
  });

  @override
  Widget build(BuildContext context) {
    final status = activity['status'] as ActivityStatus;
    final isFull = status == ActivityStatus.full;
    final price = activity['price'] as int;
    final fee = activity['platformFee'] as double;
    final friendExtra = bringFriend ? price : 0;
    final total = price + fee + friendExtra;

    if (isTablet) {
      return _buildTabletBookingPanel(context, isFull, total);
    }

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(15),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '\$${total.toStringAsFixed(2)}',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.secondary,
                      fontFeatures: [const FontFeature.tabularFigures()],
                    ),
                  ),
                  Text(
                    'incl. \$${fee.toStringAsFixed(2)} platform fee',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 11,
                      color: AppTheme.muted,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: isFull
                    ? OutlinedButton(
                        onPressed: () {
                          HapticFeedback.mediumImpact();
                          onWaitlist();
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: isWaitlisted
                              ? AppTheme.success
                              : AppTheme.secondary,
                          side: BorderSide(
                            color: isWaitlisted
                                ? AppTheme.success
                                : AppTheme.outline,
                            width: 1.5,
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          isWaitlisted ? '✓ On Waitlist' : 'Join Waitlist',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                    : ElevatedButton(
                        onPressed: () {
                          HapticFeedback.mediumImpact();
                          onBook();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primary,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'Book Now · \$${total.toStringAsFixed(2)}',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabletBookingPanel(
    BuildContext context,
    bool isFull,
    double total,
  ) {
    final fee = activity['platformFee'] as double;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.surfaceVariant,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              _PriceLineItem(
                label: 'Activity fee',
                value: '\$${activity['price']}.00',
              ),
              const SizedBox(height: 6),
              _PriceLineItem(
                label: 'Platform fee',
                value: '\$${fee.toStringAsFixed(2)}',
                muted: true,
              ),
              if (bringFriend) ...[
                const SizedBox(height: 6),
                _PriceLineItem(
                  label: 'Bring a friend',
                  value: '\$${activity['price']}.00',
                ),
              ],
              const SizedBox(height: 10),
              Container(height: 1, color: AppTheme.outline),
              const SizedBox(height: 10),
              _PriceLineItem(
                label: 'Total',
                value: '\$${total.toStringAsFixed(2)}',
                bold: true,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        isFull
            ? OutlinedButton(
                onPressed: onWaitlist,
                style: OutlinedButton.styleFrom(
                  foregroundColor: isWaitlisted
                      ? AppTheme.success
                      : AppTheme.secondary,
                  side: BorderSide(
                    color: isWaitlisted ? AppTheme.success : AppTheme.outline,
                    width: 1.5,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  isWaitlisted ? '✓ On Waitlist' : 'Join Waitlist',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            : ElevatedButton(
                onPressed: onBook,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Book Now',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock_outline_rounded, size: 13, color: AppTheme.success),
            const SizedBox(width: 4),
            Text(
              'Secure payment · Full refund available',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11,
                color: AppTheme.success,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _PriceLineItem extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;
  final bool muted;

  const _PriceLineItem({
    required this.label,
    required this.value,
    this.bold = false,
    this.muted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: bold ? 14 : 13,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
            color: muted ? AppTheme.muted : AppTheme.secondary,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.plusJakartaSans(
            fontSize: bold ? 15 : 13,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
            color: bold ? AppTheme.primary : AppTheme.secondary,
            fontFeatures: [const FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}
