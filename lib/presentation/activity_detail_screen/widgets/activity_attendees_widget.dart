import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_image_widget.dart';

class ActivityAttendeesWidget extends StatelessWidget {
  final List<Map<String, dynamic>> attendees;
  final int seatsLeft;
  final int totalSeats;

  const ActivityAttendeesWidget({
    super.key,
    required this.attendees,
    required this.seatsLeft,
    required this.totalSeats,
  });

  @override
  Widget build(BuildContext context) {
    final bookedCount = totalSeats - seatsLeft;
    final showAvatars = attendees.take(5).toList();
    final overflow = bookedCount - showAvatars.length;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.outlineVariant),
        ),
        child: Row(
          children: [
            // Stacked avatars
            SizedBox(
              width: showAvatars.length * 26.0 + (overflow > 0 ? 30 : 0),
              height: 36,
              child: Stack(
                children: [
                  ...showAvatars.asMap().entries.map((entry) {
                    final i = entry.key;
                    final attendee = entry.value;
                    return Positioned(
                      left: i * 24.0,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppTheme.surface, width: 2),
                        ),
                        child: ClipOval(
                          child: CustomImageWidget(
                            imageUrl: attendee['avatar'] as String,
                            width: 32,
                            height: 32,
                            fit: BoxFit.cover,
                            semanticLabel:
                                attendee['avatarSemantics'] as String,
                          ),
                        ),
                      ),
                    );
                  }),
                  if (overflow > 0)
                    Positioned(
                      left: showAvatars.length * 24.0,
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: AppTheme.surfaceVariant,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppTheme.surface, width: 2),
                        ),
                        child: Center(
                          child: Text(
                            '+$overflow',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.mutedDark,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$bookedCount people joined',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.secondary,
                      fontFeatures: [const FontFeature.tabularFigures()],
                    ),
                  ),
                  Text(
                    '$seatsLeft spot${seatsLeft == 1 ? '' : 's'} remaining',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      color: seatsLeft <= 2
                          ? AppTheme.error
                          : AppTheme.mutedDark,
                      fontWeight: seatsLeft <= 2
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.surfaceVariant,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.verified_user_rounded,
                    size: 12,
                    color: AppTheme.success,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Verified',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.success,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
