import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class ActivityMetadataWidget extends StatelessWidget {
  final Map<String, dynamic> activity;

  const ActivityMetadataWidget({super.key, required this.activity});

  @override
  Widget build(BuildContext context) {
    final seatsLeft = activity['seatsLeft'] as int;
    final totalSeats = activity['totalSeats'] as int;
    final fillRatio = 1.0 - (seatsLeft / totalSeats);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.outlineVariant, width: 1),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _MetaItem(
                  icon: Icons.calendar_today_rounded,
                  iconColor: AppTheme.primary,
                  label: 'Date',
                  value: activity['date'] as String,
                ),
              ),
              Container(width: 1, height: 40, color: AppTheme.outlineVariant),
              Expanded(
                child: _MetaItem(
                  icon: Icons.schedule_rounded,
                  iconColor: AppTheme.secondary,
                  label: 'Time',
                  value: activity['time'] as String,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(height: 1, color: AppTheme.outlineVariant),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _MetaItem(
                  icon: Icons.timer_outlined,
                  iconColor: AppTheme.success,
                  label: 'Duration',
                  value: activity['duration'] as String,
                ),
              ),
              Container(width: 1, height: 40, color: AppTheme.outlineVariant),
              Expanded(
                child: _MetaItem(
                  icon: Icons.location_on_rounded,
                  iconColor: AppTheme.error,
                  label: 'Location',
                  value: activity['distance'] as String,
                  subValue: activity['location'] as String,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(height: 1, color: AppTheme.outlineVariant),
          const SizedBox(height: 12),
          // Seat availability bar
          Row(
            children: [
              Icon(Icons.group_rounded, size: 16, color: AppTheme.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '$seatsLeft of $totalSeats seats remaining',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: seatsLeft <= 2
                                ? AppTheme.error
                                : AppTheme.secondary,
                            fontFeatures: [const FontFeature.tabularFigures()],
                          ),
                        ),
                        Text(
                          '${(fillRatio * 100).round()}% full',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11,
                            color: AppTheme.mutedDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: LinearProgressIndicator(
                        value: fillRatio,
                        backgroundColor: AppTheme.surfaceVariant,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          fillRatio > 0.85
                              ? AppTheme.error
                              : fillRatio > 0.65
                              ? AppTheme.warning
                              : AppTheme.success,
                        ),
                        minHeight: 6,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  final String? subValue;

  const _MetaItem({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
    this.subValue,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: iconColor.withAlpha(18),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: iconColor),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.muted,
                    letterSpacing: 0.3,
                  ),
                ),
                Text(
                  value,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.secondary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                if (subValue != null)
                  Text(
                    subValue!,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      color: AppTheme.mutedDark,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
