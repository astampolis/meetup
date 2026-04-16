import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class InterestSelectorWidget extends StatefulWidget {
  final VoidCallback onDone;
  final Set<String> selectedInterests;
  final ValueChanged<String> onToggle;

  const InterestSelectorWidget({
    super.key,
    required this.onDone,
    required this.selectedInterests,
    required this.onToggle,
  });

  @override
  State<InterestSelectorWidget> createState() => _InterestSelectorWidgetState();
}

class _InterestSelectorWidgetState extends State<InterestSelectorWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  final List<Map<String, dynamic>> _interests = [
    {'tag': 'Board Games', 'emoji': '🎲', 'color': AppTheme.boardGames},
    {'tag': 'Coffee & Chat', 'emoji': '☕', 'color': AppTheme.coffee},
    {'tag': 'Hiking', 'emoji': '🥾', 'color': AppTheme.hiking},
    {'tag': 'Sports', 'emoji': '⚽', 'color': AppTheme.sports},
    {'tag': 'Art & Craft', 'emoji': '🎨', 'color': AppTheme.arts},
    {'tag': 'Social Events', 'emoji': '🎉', 'color': AppTheme.social},
    {'tag': 'Book Club', 'emoji': '📚', 'color': AppTheme.secondary},
    {'tag': 'Music', 'emoji': '🎵', 'color': const Color(0xFF7C3AED)},
    {'tag': 'Cooking', 'emoji': '🍳', 'color': AppTheme.warning},
    {'tag': 'Photography', 'emoji': '📸', 'color': const Color(0xFF0369A1)},
    {'tag': 'Yoga & Wellness', 'emoji': '🧘', 'color': AppTheme.success},
    {'tag': 'Language Exchange', 'emoji': '🌍', 'color': AppTheme.primary},
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              Text(
                'What are you\ninto? 🎯',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.secondary,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Pick up to 5 interests. We\'ll match you with the right activities.',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppTheme.mutedDark,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 28),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 2.4,
                  ),
                  itemCount: _interests.length,
                  itemBuilder: (context, index) {
                    final item = _interests[index];
                    final isSelected = widget.selectedInterests.contains(
                      item['tag'],
                    );
                    final delay = index * 40;

                    return AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        final animValue = Curves.easeOutBack.transform(
                          (((_controller.value * 1000) - delay) / 400).clamp(
                            0.0,
                            1.0,
                          ),
                        );
                        return Opacity(
                          opacity: animValue,
                          child: Transform.scale(
                            scale: 0.8 + (0.2 * animValue),
                            child: child,
                          ),
                        );
                      },
                      child: GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          if (!isSelected &&
                              widget.selectedInterests.length >= 5) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Pick up to 5 interests',
                                  style: GoogleFonts.plusJakartaSans(),
                                ),
                                backgroundColor: AppTheme.secondary,
                                duration: const Duration(seconds: 2),
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            );
                            return;
                          }
                          widget.onToggle(item['tag'] as String);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeOutCubic,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? (item['color'] as Color).withAlpha(20)
                                : AppTheme.surfaceVariant,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected
                                  ? item['color'] as Color
                                  : AppTheme.outline,
                              width: isSelected ? 2 : 1,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                item['emoji'] as String,
                                style: const TextStyle(fontSize: 20),
                              ),
                              const SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  item['tag'] as String,
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 13,
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                    color: isSelected
                                        ? item['color'] as Color
                                        : AppTheme.secondary,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (isSelected) ...[
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.check_circle_rounded,
                                  size: 16,
                                  color: item['color'] as Color,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: widget.selectedInterests.isNotEmpty
                      ? widget.onDone
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    disabledBackgroundColor: AppTheme.outline,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    widget.selectedInterests.isEmpty
                        ? 'Select at least 1 interest'
                        : 'Start Discovering (${widget.selectedInterests.length}/5)',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: TextButton(
                  onPressed: widget.onDone,
                  child: Text(
                    'Skip for now',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      color: AppTheme.mutedDark,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
