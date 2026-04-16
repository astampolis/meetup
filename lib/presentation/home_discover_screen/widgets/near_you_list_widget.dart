import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_image_widget.dart';
import '../../../widgets/status_badge_widget.dart';

// V5 Expandable ListItem — AnimatedContainer height expansion on tap — LOCKED
class NearYouListWidget extends StatelessWidget {
  final VoidCallback onActivityTap;
  final bool isTablet;

  const NearYouListWidget({
    super.key,
    required this.onActivityTap,
    this.isTablet = false,
  });

  static final List<Map<String, dynamic>> _nearActivities = [
    {
      'id': 'ny-1',
      'title': 'Competitive Chess at The Library Café',
      'category': 'Board Games',
      'emoji': '♟️',
      'categoryColor': AppTheme.boardGames,
      'image':
          'https://images.pexels.com/photos/260024/pexels-photo-260024.jpeg',
      'imageSemantics': 'Chess pieces on a wooden board in warm café lighting',
      'price': 8,
      'priceLabel': '\$8',
      'seatsLeft': 3,
      'totalSeats': 6,
      'distance': '0.3 km',
      'date': 'Sat Apr 18',
      'time': '3:00 PM',
      'duration': '2 hrs',
      'hostName': 'Marcus Chen',
      'hostAvatar':
          'https://images.pixabay.com/photo/2017/08/01/01/33/beanie-2562646_1280.jpg',
      'hostAvatarSemantics': 'Asian man with glasses smiling in casual attire',
      'hostRating': 4.6,
      'hostReliability': 94,
      'description':
          'Casual but competitive chess session. All skill levels welcome — we\'ll pair you by ELO. Bring your A-game and expect great coffee.',
      'icebreaker': '♟️ What\'s your favourite opening move?',
      'status': ActivityStatus.open,
      'xpReward': 30,
      'tags': ['Competitive', 'All levels', 'Indoor'],
    },
    {
      'id': 'ny-2',
      'title': 'Sunset Hike at Twin Peaks',
      'category': 'Hiking',
      'emoji': '🥾',
      'categoryColor': AppTheme.hiking,
      'image':
          'https://images.pexels.com/photos/1271619/pexels-photo-1271619.jpeg',
      'imageSemantics':
          'Hikers on a trail with golden sunset view over city skyline',
      'price': 0,
      'priceLabel': 'Free',
      'seatsLeft': 7,
      'totalSeats': 15,
      'distance': '2.4 km',
      'date': 'Sat Apr 18',
      'time': '5:30 PM',
      'duration': '2.5 hrs',
      'hostName': 'Amara Okafor',
      'hostAvatar':
          'https://images.pexels.com/photos/1239291/pexels-photo-1239291.jpeg',
      'hostAvatarSemantics':
          'African woman with natural hair smiling outdoors in sunlight',
      'hostRating': 4.9,
      'hostReliability': 98,
      'description':
          'Join us for a guided sunset hike at Twin Peaks. Moderate difficulty — bring water and wear comfortable shoes. We\'ll end at the top for golden hour views.',
      'icebreaker': '🌄 Best hike you\'ve ever done?',
      'status': ActivityStatus.open,
      'xpReward': 40,
      'tags': ['Outdoors', 'Moderate', 'Scenic'],
    },
    {
      'id': 'ny-3',
      'title': 'Sourdough Baking Workshop',
      'category': 'Cooking',
      'emoji': '🍞',
      'categoryColor': AppTheme.warning,
      'image':
          'https://images.pixabay.com/photo/2017/01/30/13/56/bread-2021286_1280.jpg',
      'imageSemantics':
          'Freshly baked sourdough loaves on a wooden table with flour',
      'price': 35,
      'priceLabel': '\$35',
      'seatsLeft': 2,
      'totalSeats': 8,
      'distance': '1.1 km',
      'date': 'Sun Apr 19',
      'time': '10:00 AM',
      'duration': '3 hrs',
      'hostName': 'Isabelle Fontaine',
      'hostAvatar':
          'https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg',
      'hostAvatarSemantics':
          'French woman with blonde hair smiling in kitchen setting',
      'hostRating': 5.0,
      'hostReliability': 100,
      'description':
          'Learn to make authentic sourdough from scratch. Isabelle is a trained pastry chef. All ingredients included. You\'ll take home your own loaf!',
      'icebreaker': '🥖 Do you prefer sourdough or brioche?',
      'status': ActivityStatus.almostFull,
      'xpReward': 60,
      'tags': ['Beginner friendly', 'Ingredients included', 'Take-home'],
    },
    {
      'id': 'ny-4',
      'title': 'Pickup Basketball — Mission Rec Center',
      'category': 'Sports',
      'emoji': '🏀',
      'categoryColor': AppTheme.sports,
      'image':
          'https://images.unsplash.com/photo-1715247519863-b97925ff5639',
      'imageSemantics':
          'Basketball players in action on an indoor hardwood court',
      'price': 5,
      'priceLabel': '\$5',
      'seatsLeft': 4,
      'totalSeats': 10,
      'distance': '0.9 km',
      'date': 'Sun Apr 19',
      'time': '9:00 AM',
      'duration': '1.5 hrs',
      'hostName': 'DeShawn Williams',
      'hostAvatar':
          'https://images.unsplash.com/photo-1715247519863-b97925ff5639',
      'hostAvatarSemantics':
          'Athletic Black man with short hair in sportswear smiling',
      'hostRating': 4.7,
      'hostReliability': 91,
      'description':
          'Casual pickup basketball — 5v5. Bring sneakers and water. Teams balanced on the day. All skill levels welcome, just come to have fun and get moving!',
      'icebreaker': '🏀 NBA or college ball?',
      'status': ActivityStatus.open,
      'xpReward': 35,
      'tags': ['Casual', 'All levels', 'Indoor'],
    },
    {
      'id': 'ny-5',
      'title': 'Salsa Dancing — Beginner Night',
      'category': 'Social Events',
      'emoji': '💃',
      'categoryColor': AppTheme.social,
      'image':
          'https://img.rocket.new/generatedImages/rocket_gen_img_11f9e698f-1768157294328.png',
      'imageSemantics':
          'Couples dancing salsa in a vibrant dance studio with colorful lights',
      'price': 20,
      'priceLabel': '\$20',
      'seatsLeft': 8,
      'totalSeats': 20,
      'distance': '1.7 km',
      'date': 'Fri Apr 17',
      'time': '8:00 PM',
      'duration': '2 hrs',
      'hostName': 'Valentina Cruz',
      'hostAvatar':
          'https://img.rocket.new/generatedImages/rocket_gen_img_11f9e698f-1768157294328.png',
      'hostAvatarSemantics':
          'Latina woman with dark curly hair in vibrant red top smiling',
      'hostRating': 4.8,
      'hostReliability': 96,
      'description':
          'No partner needed! We rotate partners throughout the night. Valentina is a certified salsa instructor with 8 years of teaching experience.',
      'icebreaker': '💃 First time dancing or seasoned mover?',
      'status': ActivityStatus.open,
      'xpReward': 45,
      'tags': ['Beginner', 'No partner needed', 'Instructor-led'],
    },
    {
      'id': 'ny-6',
      'title': 'Mindful Watercolour Painting',
      'category': 'Art & Craft',
      'emoji': '🎨',
      'categoryColor': AppTheme.arts,
      'image':
          'https://img.rocket.new/generatedImages/rocket_gen_img_15b26491b-1765776974240.png',
      'imageSemantics':
          'Person painting watercolour flowers at a bright art studio table',
      'price': 28,
      'priceLabel': '\$28',
      'seatsLeft': 5,
      'totalSeats': 10,
      'distance': '3.2 km',
      'date': 'Sun Apr 19',
      'time': '2:00 PM',
      'duration': '2 hrs',
      'hostName': 'Yuki Tanaka',
      'hostAvatar':
          'https://img.rocket.new/generatedImages/rocket_gen_img_15b26491b-1765776974240.png',
      'hostAvatarSemantics':
          'Japanese woman with short black hair smiling in art studio',
      'hostRating': 4.9,
      'hostReliability': 99,
      'description':
          'A calming 2-hour watercolour session focused on mindfulness. All materials provided. No experience needed — Yuki guides you through every step.',
      'icebreaker': '🎨 What colours make you feel calm?',
      'status': ActivityStatus.open,
      'xpReward': 50,
      'tags': ['Materials included', 'Mindful', 'Beginner'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    if (isTablet) {
      return SliverGrid(
        delegate: SliverChildBuilderDelegate((context, index) {
          if (index >= _nearActivities.length) return null;
          return _ExpandableActivityItem(
            activity: _nearActivities[index],
            onTap: onActivityTap,
            animationDelay: index * 60,
          );
        }, childCount: _nearActivities.length),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.5,
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        if (index >= _nearActivities.length) return null;
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _ExpandableActivityItem(
            activity: _nearActivities[index],
            onTap: onActivityTap,
            animationDelay: index * 60,
          ),
        );
      }, childCount: _nearActivities.length),
    );
  }
}

// V5 Expandable ListItem — LOCKED
class _ExpandableActivityItem extends StatefulWidget {
  final Map<String, dynamic> activity;
  final VoidCallback onTap;
  final int animationDelay;

  const _ExpandableActivityItem({
    required this.activity,
    required this.onTap,
    required this.animationDelay,
  });

  @override
  State<_ExpandableActivityItem> createState() =>
      _ExpandableActivityItemState();
}

class _ExpandableActivityItemState extends State<_ExpandableActivityItem>
    with SingleTickerProviderStateMixin {
  bool _isExpanded = false;
  late AnimationController _entranceController;
  late Animation<double> _entranceFade;
  late Animation<double> _entranceSlide;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _entranceFade = CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeOut,
    );
    _entranceSlide = Tween<double>(begin: 24, end: 0).animate(
      CurvedAnimation(parent: _entranceController, curve: Curves.easeOutCubic),
    );
    Future.delayed(Duration(milliseconds: widget.animationDelay), () {
      if (mounted) _entranceController.forward();
    });
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.activity;

    return AnimatedBuilder(
      animation: _entranceController,
      builder: (_, child) => Opacity(
        opacity: _entranceFade.value,
        child: Transform.translate(
          offset: Offset(0, _entranceSlide.value),
          child: child,
        ),
      ),
      child: GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          setState(() => _isExpanded = !_isExpanded);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOutQuart,
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: _isExpanded
                ? Border.all(color: AppTheme.primary.withAlpha(80), width: 1.5)
                : Border.all(color: AppTheme.outlineVariant, width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(_isExpanded ? 18 : 10),
                blurRadius: _isExpanded ? 16 : 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            children: [
              _buildCollapsedRow(a),
              // Expandable detail — LOCKED technique
              AnimatedCrossFade(
                firstChild: const SizedBox(width: double.infinity),
                secondChild: _buildExpandedDetail(a),
                crossFadeState: _isExpanded
                    ? CrossFadeState.showSecond
                    : CrossFadeState.showFirst,
                duration: const Duration(milliseconds: 250),
                sizeCurve: Curves.easeInOutQuart,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCollapsedRow(Map<String, dynamic> a) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: CustomImageWidget(
              imageUrl: a['image'] as String,
              width: 72,
              height: 72,
              fit: BoxFit.cover,
              semanticLabel: a['imageSemantics'] as String,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: (a['categoryColor'] as Color).withAlpha(18),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        '${a['emoji']} ${a['category']}',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: a['categoryColor'] as Color,
                        ),
                      ),
                    ),
                    const Spacer(),
                    StatusBadgeWidget(
                      status: a['status'] as ActivityStatus,
                      compact: true,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  a['title'] as String,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.secondary,
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.schedule_rounded,
                      size: 11,
                      color: AppTheme.mutedDark,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      '${a['date']}, ${a['time']}',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 11,
                        color: AppTheme.mutedDark,
                      ),
                    ),
                    const SizedBox(width: 8),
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
                    const Spacer(),
                    Text(
                      a['priceLabel'] as String,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.secondary,
                        fontFeatures: [const FontFeature.tabularFigures()],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          AnimatedRotation(
            turns: _isExpanded ? 0.5 : 0,
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutCubic,
            child: Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 20,
              color: AppTheme.mutedDark,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpandedDetail(Map<String, dynamic> a) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(height: 1, color: AppTheme.outlineVariant),
          const SizedBox(height: 12),
          // Host row
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundImage: NetworkImage(a['hostAvatar'] as String),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hosted by ${a['hostName']}',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.secondary,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.star_rounded,
                          size: 11,
                          color: AppTheme.xpGold,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          '${a['hostRating']} · ${a['hostReliability']}% reliable',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11,
                            color: AppTheme.mutedDark,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.xpGoldSurface,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Row(
                  children: [
                    Icon(Icons.bolt_rounded, size: 12, color: AppTheme.xpGold),
                    const SizedBox(width: 2),
                    Text(
                      '+${a['xpReward']} XP',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.xpGold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Icebreaker
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: AppTheme.primary.withAlpha(12),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppTheme.primary.withAlpha(40),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.chat_bubble_outline_rounded,
                  size: 14,
                  color: AppTheme.primary,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    a['icebreaker'] as String,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          // Tags
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: (a['tags'] as List<String>).map((tag) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceVariant,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  tag,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.mutedDark,
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          // CTA row
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.secondary,
                    side: BorderSide(color: AppTheme.outline, width: 1.5),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'View Details',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: () {
                    HapticFeedback.mediumImpact();
                    widget.onTap();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'Book · ${a['priceLabel']}',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
