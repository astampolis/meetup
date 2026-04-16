import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_image_widget.dart';
import '../../../widgets/status_badge_widget.dart';

class HappeningNowWidget extends StatelessWidget {
  final VoidCallback onActivityTap;
  final bool vertical;

  const HappeningNowWidget({
    super.key,
    required this.onActivityTap,
    this.vertical = false,
  });

  static final List<Map<String, dynamic>> _activities = [
    {
      'id': 'hn-1',
      'title': 'Morning Yoga in Dolores Park',
      'category': 'Yoga & Wellness',
      'emoji': '🧘',
      'categoryColor': AppTheme.success,
      'image':
          'https://images.unsplash.com/photo-1687180948607-9ba1dd045e10',
      'imageSemantics':
          'Group doing yoga outdoors on green grass in morning sunlight',
      'price': 0,
      'priceLabel': 'Free',
      'seatsLeft': 4,
      'totalSeats': 10,
      'distance': '1.2 km',
      'time': 'In 45 min',
      'hostName': 'Kenji T.',
      'hostRating': 4.8,
      'status': ActivityStatus.happening,
    },
    {
      'id': 'hn-2',
      'title': 'Specialty Coffee Tasting',
      'category': 'Coffee & Chat',
      'emoji': '☕',
      'categoryColor': AppTheme.coffee,
      'image':
          'https://images.unsplash.com/photo-1688897327166-e3b69113109a',
      'imageSemantics':
          'Artisan coffee cups on wooden table with latte art in cozy café',
      'price': 18,
      'priceLabel': '\$18',
      'seatsLeft': 1,
      'totalSeats': 8,
      'distance': '0.4 km',
      'time': 'Now',
      'hostName': 'Sofia M.',
      'hostRating': 4.7,
      'status': ActivityStatus.almostFull,
    },
    {
      'id': 'hn-3',
      'title': 'Street Photography Walk',
      'category': 'Photography',
      'emoji': '📸',
      'categoryColor': const Color(0xFF0369A1),
      'image':
          'https://images.unsplash.com/photo-1695140927590-7ce6e8d628ef',
      'imageSemantics':
          'Photographer capturing urban street scene with camera in city',
      'price': 10,
      'priceLabel': '\$10',
      'seatsLeft': 6,
      'totalSeats': 12,
      'distance': '2.1 km',
      'time': 'In 2 hrs',
      'hostName': 'Amara O.',
      'hostRating': 4.9,
      'status': ActivityStatus.open,
    },
  ];

  @override
  Widget build(BuildContext context) {
    if (vertical) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: AppTheme.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  'Happening Now',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.secondary,
                  ),
                ),
              ],
            ),
          ),
          ..._activities.map(
            (a) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: _CompactActivityCard(activity: a, onTap: onActivityTap),
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: AppTheme.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Happening Now',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.secondary,
                    ),
                  ),
                ],
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'See all',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 230,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _activities.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final activity = _activities[index];
              return _HappeningNowCard(
                activity: activity,
                onTap: onActivityTap,
                animationDelay: index * 80,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _HappeningNowCard extends StatefulWidget {
  final Map<String, dynamic> activity;
  final VoidCallback onTap;
  final int animationDelay;

  const _HappeningNowCard({
    required this.activity,
    required this.onTap,
    required this.animationDelay,
  });

  @override
  State<_HappeningNowCard> createState() => _HappeningNowCardState();
}

class _HappeningNowCardState extends State<_HappeningNowCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _scaleAnim = Tween<double>(
      begin: 0.88,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);

    Future.delayed(Duration(milliseconds: widget.animationDelay), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.activity;
    final seatsLeft = a['seatsLeft'] as int;
    final totalSeats = a['totalSeats'] as int;
    final fillRatio = 1 - (seatsLeft / totalSeats);

    return AnimatedBuilder(
      animation: _controller,
      builder: (_, child) => Opacity(
        opacity: _fadeAnim.value,
        child: Transform.scale(scale: _scaleAnim.value, child: child),
      ),
      child: GestureDetector(
        onTap: () {
          HapticFeedback.lightImpact();
          widget.onTap();
        },
        child: Container(
          width: 180,
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(15),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                child: Stack(
                  children: [
                    CustomImageWidget(
                      imageUrl: a['image'] as String,
                      width: 180,
                      height: 110,
                      fit: BoxFit.cover,
                      semanticLabel: a['imageSemantics'] as String,
                    ),
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: (a['categoryColor'] as Color).withAlpha(220),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Text(
                          '${a['emoji']}  ${a['category']}',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Text(
                          a['priceLabel'] as String,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.secondary,
                            fontFeatures: [const FontFeature.tabularFigures()],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      a['title'] as String,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.secondary,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          Icons.schedule_rounded,
                          size: 11,
                          color: AppTheme.primary,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          a['time'] as String,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.primary,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Icon(
                          Icons.location_on_rounded,
                          size: 11,
                          color: AppTheme.mutedDark,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          a['distance'] as String,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11,
                            color: AppTheme.mutedDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: LinearProgressIndicator(
                        value: fillRatio,
                        backgroundColor: AppTheme.surfaceVariant,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          fillRatio > 0.8
                              ? AppTheme.error
                              : fillRatio > 0.6
                              ? AppTheme.warning
                              : AppTheme.success,
                        ),
                        minHeight: 4,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$seatsLeft of $totalSeats seats left',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.mutedDark,
                        fontFeatures: [const FontFeature.tabularFigures()],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CompactActivityCard extends StatelessWidget {
  final Map<String, dynamic> activity;
  final VoidCallback onTap;

  const _CompactActivityCard({required this.activity, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final a = activity;
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.outlineVariant),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CustomImageWidget(
                imageUrl: a['image'] as String,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
                semanticLabel: a['imageSemantics'] as String,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    a['title'] as String,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.secondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${a['time']} · ${a['distance']}',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 11,
                      color: AppTheme.mutedDark,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              a['priceLabel'] as String,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppTheme.secondary,
                fontFeatures: [const FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
