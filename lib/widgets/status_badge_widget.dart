import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

enum ActivityStatus {
  open,
  almostFull,
  full,
  happening,
  completed,
  cancelled,
  waitlist,
}

class StatusBadgeWidget extends StatelessWidget {
  final ActivityStatus status;
  final String? customLabel;
  final bool compact;

  const StatusBadgeWidget({
    super.key,
    required this.status,
    this.customLabel,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final config = _getConfig();
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 6 : 10,
        vertical: compact ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: config.bgColor,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (config.dot)
            Container(
              width: 6,
              height: 6,
              margin: const EdgeInsets.only(right: 4),
              decoration: BoxDecoration(
                color: config.textColor,
                shape: BoxShape.circle,
              ),
            ),
          Text(
            customLabel ?? config.label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: compact ? 10 : 11,
              fontWeight: FontWeight.w600,
              color: config.textColor,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }

  _BadgeConfig _getConfig() {
    switch (status) {
      case ActivityStatus.open:
        return _BadgeConfig(
          label: 'Open',
          bgColor: AppTheme.successSurface,
          textColor: AppTheme.success,
          dot: true,
        );
      case ActivityStatus.almostFull:
        return _BadgeConfig(
          label: '🔥 Almost Full',
          bgColor: AppTheme.warningSurface,
          textColor: AppTheme.warning,
          dot: false,
        );
      case ActivityStatus.full:
        return _BadgeConfig(
          label: 'Full',
          bgColor: AppTheme.errorSurface,
          textColor: AppTheme.error,
          dot: false,
        );
      case ActivityStatus.happening:
        return _BadgeConfig(
          label: '● Live Now',
          bgColor: const Color(0xFFEDE9FE),
          textColor: const Color(0xFF7C3AED),
          dot: false,
        );
      case ActivityStatus.completed:
        return _BadgeConfig(
          label: 'Completed',
          bgColor: AppTheme.surfaceVariant2,
          textColor: AppTheme.mutedDark,
          dot: false,
        );
      case ActivityStatus.cancelled:
        return _BadgeConfig(
          label: 'Cancelled',
          bgColor: AppTheme.errorSurface,
          textColor: AppTheme.error,
          dot: false,
        );
      case ActivityStatus.waitlist:
        return _BadgeConfig(
          label: 'Waitlist',
          bgColor: const Color(0xFFEDE9FE),
          textColor: const Color(0xFF7C3AED),
          dot: true,
        );
    }
  }
}

class _BadgeConfig {
  final String label;
  final Color bgColor;
  final Color textColor;
  final bool dot;
  _BadgeConfig({
    required this.label,
    required this.bgColor,
    required this.textColor,
    required this.dot,
  });
}
