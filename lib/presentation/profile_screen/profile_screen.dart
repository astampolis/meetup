import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../routes/app_routes.dart';
import '../../services/mock_data_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_navigation.dart';
import '../../widgets/custom_image_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  int _currentNavIndex = 3;
  late TabController _tabController;
  final Map<String, dynamic> _user = MockDataService.currentUser;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          _buildSliverHeader(innerBoxIsScrolled),
        ],
        body: Column(
          children: [
            _buildTabBar(),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildActivitiesTab(),
                  _buildBadgesTab(),
                  _buildReviewsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: _currentNavIndex,
        onTap: (i) {
          HapticFeedback.selectionClick();
          setState(() => _currentNavIndex = i);
          if (i == 0) {
            Navigator.pushReplacementNamed(
              context,
              AppRoutes.homeDiscoverScreen,
            );
          }
          if (i == 1) {
            Navigator.pushReplacementNamed(context, AppRoutes.savedScreen);
          }
          if (i == 2) {
            Navigator.pushReplacementNamed(context, AppRoutes.messagesScreen);
          }
        },
      ),
    );
  }

  SliverAppBar _buildSliverHeader(bool innerBoxIsScrolled) {
    final xp = _user['xp'] as int;
    final xpToNext = _user['xpToNextLevel'] as int;
    final progress = xp / xpToNext;

    return SliverAppBar(
      expandedHeight: 340,
      pinned: true,
      backgroundColor: AppTheme.surface,
      elevation: 0,
      automaticallyImplyLeading: false,
      actions: [
        IconButton(
          icon: const Icon(Icons.settings_outlined),
          color: AppTheme.secondary,
          onPressed: () =>
              Navigator.pushNamed(context, AppRoutes.settingsScreen),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.pin,
        background: Container(
          color: AppTheme.surface,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  // Avatar + Edit
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 88,
                        height: 88,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppTheme.primary, width: 3),
                        ),
                        child: ClipOval(
                          child: CustomImageWidget(
                            imageUrl: _user['avatar'] as String,
                            width: 88,
                            height: 88,
                            fit: BoxFit.cover,
                            semanticLabel: _user['avatarSemantics'] as String,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: () {},
                          child: Container(
                            width: 26,
                            height: 26,
                            decoration: BoxDecoration(
                              color: AppTheme.primary,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: const Icon(
                              Icons.camera_alt_rounded,
                              size: 13,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _user['name'] as String,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.secondary,
                    ),
                  ),
                  Text(
                    _user['username'] as String,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      color: AppTheme.mutedDark,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _user['bio'] as String,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      color: AppTheme.secondary,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Level + XP bar
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.xpGoldSurface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppTheme.xpGold.withAlpha(60)),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Text('⭐', style: const TextStyle(fontSize: 14)),
                                const SizedBox(width: 6),
                                Text(
                                  _user['level'] as String,
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: AppTheme.warning,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              '$xp / $xpToNext XP',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.warning,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: LinearProgressIndicator(
                            value: progress,
                            backgroundColor: AppTheme.xpGold.withAlpha(40),
                            valueColor: const AlwaysStoppedAnimation(
                              AppTheme.xpGold,
                            ),
                            minHeight: 6,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            '${xpToNext - xp} XP to ${_user['nextLevel']}',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 11,
                              color: AppTheme.warning,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Stats row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _StatItem(
                        label: 'Attended',
                        value: '${_user['activitiesAttended']}',
                      ),
                      _Divider(),
                      _StatItem(
                        label: 'Hosted',
                        value: '${_user['activitiesHosted']}',
                      ),
                      _Divider(),
                      _StatItem(
                        label: 'Followers',
                        value: '${_user['followers']}',
                      ),
                      _Divider(),
                      _StatItem(
                        label: 'Following',
                        value: '${_user['following']}',
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Action buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pushNamed(
                            context,
                            AppRoutes.editProfileScreen,
                          ),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            side: BorderSide(color: AppTheme.outline),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            'Edit Profile',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.secondary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => Navigator.pushNamed(
                            context,
                            AppRoutes.hostEventScreen,
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.primary,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            'Host Event',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      color: AppTheme.surface,
      child: TabBar(
        controller: _tabController,
        labelColor: AppTheme.primary,
        unselectedLabelColor: AppTheme.mutedDark,
        indicatorColor: AppTheme.primary,
        indicatorWeight: 2,
        labelStyle: GoogleFonts.plusJakartaSans(
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.plusJakartaSans(
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        tabs: const [
          Tab(text: 'Activities'),
          Tab(text: 'Badges'),
          Tab(text: 'Reviews'),
        ],
      ),
    );
  }

  Widget _buildActivitiesTab() {
    final bookings = MockDataService.bookings;
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      itemCount: bookings.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, i) => _BookingCard(
        booking: bookings[i],
        onTap: () => Navigator.pushNamed(
          context,
          AppRoutes.bookingDetailScreen,
          arguments: bookings[i],
        ),
      ),
    );
  }

  Widget _buildBadgesTab() {
    final badges = _user['badges'] as List;
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemCount: badges.length,
      itemBuilder: (context, i) {
        final badge = badges[i] as Map<String, dynamic>;
        final earned = badge['earned'] as bool;
        return Container(
          decoration: BoxDecoration(
            color: earned ? AppTheme.xpGoldSurface : AppTheme.surfaceVariant,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: earned ? AppTheme.xpGold.withAlpha(80) : AppTheme.outline,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                badge['emoji'] as String,
                style: TextStyle(
                  fontSize: 32,
                  color: earned ? null : const Color(0x00000000),
                ),
              ),
              if (!earned)
                const Icon(
                  Icons.lock_rounded,
                  size: 32,
                  color: Color(0xFFBBBBBB),
                ),
              const SizedBox(height: 8),
              Text(
                badge['label'] as String,
                textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: earned ? AppTheme.secondary : AppTheme.muted,
                ),
              ),
              if (!earned)
                Text(
                  'Locked',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 10,
                    color: AppTheme.muted,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildReviewsTab() {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: 3,
      separatorBuilder: (_, _) => const Divider(height: 24),
      itemBuilder: (context, i) {
        final reviews = [
          {
            'author': 'Priya S.',
            'avatar':
                'https://images.unsplash.com/photo-1727553957801-75bb27e98075',
            'rating': 5,
            'text':
                'Alex is a fantastic attendee — always on time and super fun to play with!',
            'date': 'Apr 5, 2026',
          },
          {
            'author': 'Marcus T.',
            'avatar':
                'https://img.rocket.new/generatedImages/rocket_gen_img_18c5e909c-1772220743056.png',
            'rating': 5,
            'text':
                'Great hiking buddy. Kept a good pace and was very encouraging!',
            'date': 'Mar 28, 2026',
          },
          {
            'author': 'Yuki T.',
            'avatar':
                'https://img.rocket.new/generatedImages/rocket_gen_img_120ba7e7e-1772097869983.png',
            'rating': 4,
            'text':
                'Really engaged in the coffee workshop. Asked great questions!',
            'date': 'Mar 15, 2026',
          },
        ];
        final r = reviews[i];
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipOval(
              child: CustomImageWidget(
                imageUrl: r['avatar'] as String,
                width: 40,
                height: 40,
                fit: BoxFit.cover,
                semanticLabel: '${r['author']} avatar',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        r['author'] as String,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.secondary,
                        ),
                      ),
                      Text(
                        r['date'] as String,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          color: AppTheme.muted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: List.generate(
                      5,
                      (s) => Icon(
                        s < (r['rating'] as int)
                            ? Icons.star_rounded
                            : Icons.star_outline_rounded,
                        size: 14,
                        color: AppTheme.xpGold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    r['text'] as String,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      color: AppTheme.secondary,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppTheme.secondary,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 11,
            color: AppTheme.mutedDark,
          ),
        ),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 28, color: AppTheme.outline);
  }
}

class _BookingCard extends StatelessWidget {
  final Map<String, dynamic> booking;
  final VoidCallback onTap;
  const _BookingCard({required this.booking, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final status = booking['status'] as String;
    final statusColor = status == 'upcoming'
        ? AppTheme.primary
        : AppTheme.success;
    final statusLabel = status == 'upcoming' ? 'Upcoming' : 'Completed';

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.outlineVariant),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(14),
              ),
              child: CustomImageWidget(
                imageUrl: booking['image'] as String,
                width: 80,
                height: 90,
                fit: BoxFit.cover,
                semanticLabel: '${booking['title']} activity image',
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          booking['emoji'] as String,
                          style: const TextStyle(fontSize: 14),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: statusColor.withAlpha(25),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Text(
                            statusLabel,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: statusColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      booking['title'] as String,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.secondary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${booking['date']} · ${booking['time']}',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 11,
                        color: AppTheme.mutedDark,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Icon(Icons.chevron_right_rounded, color: AppTheme.muted),
            ),
          ],
        ),
      ),
    );
  }
}
