import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class MoodFilterWidget extends StatelessWidget {
  final String selectedMood;
  final ValueChanged<String> onMoodChanged;

  const MoodFilterWidget({
    super.key,
    required this.selectedMood,
    required this.onMoodChanged,
  });

  static const List<Map<String, dynamic>> _moods = [
    {'label': 'All', 'emoji': '✨'},
    {'label': 'Chill', 'emoji': '😌'},
    {'label': 'Active', 'emoji': '⚡'},
    {'label': 'Social', 'emoji': '🎉'},
    {'label': 'Creative', 'emoji': '🎨'},
    {'label': 'Outdoors', 'emoji': '🌿'},
    {'label': 'Food & Drink', 'emoji': '🍽️'},
    {'label': 'Learn', 'emoji': '📚'},
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _moods.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final mood = _moods[index];
          final isSelected = selectedMood == mood['label'];
          return GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              onMoodChanged(mood['label'] as String);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.primary : AppTheme.surface,
                borderRadius: BorderRadius.circular(100),
                border: Border.all(
                  color: isSelected ? AppTheme.primary : AppTheme.outline,
                  width: 1.5,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: AppTheme.primary.withAlpha(40),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ]
                    : null,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    mood['emoji'] as String,
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    mood['label'] as String,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w400,
                      color: isSelected ? Colors.white : AppTheme.secondary,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
