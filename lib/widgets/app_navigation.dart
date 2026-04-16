import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

// V4 Snake Indicator Bottom Navigation
class AppBottomNavigation extends StatefulWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  State<AppBottomNavigation> createState() => _AppBottomNavigationState();
}

class _AppBottomNavigationState extends State<AppBottomNavigation>
    with SingleTickerProviderStateMixin {
  late AnimationController _snakeController;
  late Animation<double> _snakeAnimation;
  double _previousIndex = 0;

  final List<_NavItem> _items = [
    _NavItem(
      icon: Icons.explore_outlined,
      activeIcon: Icons.explore_rounded,
      label: 'Discover',
    ),
    _NavItem(
      icon: Icons.favorite_outline_rounded,
      activeIcon: Icons.favorite_rounded,
      label: 'Saved',
    ),
    _NavItem(
      icon: Icons.chat_bubble_outline_rounded,
      activeIcon: Icons.chat_bubble_rounded,
      label: 'Messages',
    ),
    _NavItem(
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
      label: 'Profile',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _previousIndex = widget.currentIndex.toDouble();
    _snakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _snakeAnimation =
        Tween<double>(
          begin: widget.currentIndex.toDouble(),
          end: widget.currentIndex.toDouble(),
        ).animate(
          CurvedAnimation(parent: _snakeController, curve: Curves.easeOutCubic),
        );
  }

  @override
  void didUpdateWidget(AppBottomNavigation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      _snakeAnimation =
          Tween<double>(
            begin: _previousIndex,
            end: widget.currentIndex.toDouble(),
          ).animate(
            CurvedAnimation(
              parent: _snakeController,
              curve: Curves.easeOutCubic,
            ),
          );
      _previousIndex = widget.currentIndex.toDouble();
      _snakeController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _snakeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(13),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final itemWidth = constraints.maxWidth / _items.length;
              final capsuleWidth = itemWidth - 16;

              return Stack(
                children: [
                  AnimatedBuilder(
                    animation: _snakeAnimation,
                    builder: (context, _) {
                      final left = _snakeAnimation.value * itemWidth + 8;
                      return Positioned(
                        left: left,
                        top: 8,
                        child: Container(
                          width: capsuleWidth,
                          height: 48,
                          decoration: BoxDecoration(
                            color: AppTheme.primaryMuted,
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                      );
                    },
                  ),
                  Row(
                    children: List.generate(_items.length, (index) {
                      final isActive = widget.currentIndex == index;
                      return Expanded(
                        child: InkWell(
                          onTap: () => widget.onTap(index),
                          borderRadius: BorderRadius.circular(100),
                          splashColor: AppTheme.primaryMuted,
                          child: SizedBox(
                            height: 64,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 200),
                                  child: Icon(
                                    isActive
                                        ? _items[index].activeIcon
                                        : _items[index].icon,
                                    key: ValueKey(isActive),
                                    size: 22,
                                    color: isActive
                                        ? AppTheme.primary
                                        : AppTheme.muted,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                AnimatedDefaultTextStyle(
                                  duration: const Duration(milliseconds: 200),
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 11,
                                    fontWeight: isActive
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                    color: isActive
                                        ? AppTheme.primary
                                        : AppTheme.muted,
                                  ),
                                  child: Text(_items[index].label),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  _NavItem({required this.icon, required this.activeIcon, required this.label});
}
