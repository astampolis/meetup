import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/app_theme.dart';
import '../../widgets/custom_image_widget.dart';
import '../../widgets/status_badge_widget.dart';
import './widgets/activity_attendees_widget.dart';
import './widgets/activity_booking_bar_widget.dart';
import './widgets/activity_cancellation_policy_widget.dart';
import './widgets/activity_host_card_widget.dart';
import './widgets/activity_metadata_widget.dart';
import './widgets/activity_rating_chart_widget.dart';
import './widgets/activity_reviews_widget.dart';

// TODO: Replace with Riverpod/Bloc for production state management
class ActivityDetailScreen extends StatefulWidget {
  const ActivityDetailScreen({super.key});

  @override
  State<ActivityDetailScreen> createState() => _ActivityDetailScreenState();
}

class _ActivityDetailScreenState extends State<ActivityDetailScreen>
    with TickerProviderStateMixin {
  bool _isSaved = false;
  bool _bringFriend = false;
  bool _isWaitlisted = false;
  late TabController _tabController;
  final ScrollController _scrollController = ScrollController();
  bool _showStickyTitle = false;

  // TODO: Replace with data passed via route arguments from real backend
  static final Map<String, dynamic> _activityData = {
    'id': 'act-featured-1',
    'title': 'Friday Night Board Game Night at Café Tempo',
    'category': 'Board Games',
    'emoji': '🎲',
    'categoryColor': AppTheme.boardGames,
    'image':
        'https://images.pexels.com/photos/3165335/pexels-photo-3165335.jpeg',
    'imageSemantics':
        'Group of friends laughing and playing board games at a café table with coffee',
    'price': 14,
    'platformFee': 1.50,
    'totalPrice': 15.50,
    'seatsLeft': 2,
    'totalSeats': 8,
    'distance': '0.8 km',
    'date': 'Friday, April 17, 2026',
    'time': '7:00 PM',
    'duration': '3 hrs',
    'location': 'Café Tempo, 845 Valencia St, SF',
    'status': ActivityStatus.almostFull,
    'xpReward': 50,
    'icebreaker': '🎲 What\'s your all-time favourite board game?',
    'description':
        'Join us for a cozy evening of board games at Café Tempo — one of SF\'s best specialty coffee spots. '
        'We\'ll have Catan, Ticket to Ride, Codenames, and more on the table. No experience needed — '
        'everyone\'s welcome whether you\'re a seasoned gamer or a total newbie.\n\n'
        'The venue has a dedicated games room upstairs, great drinks, and a relaxed vibe. '
        'This is a recurring event — regulars say it\'s their favourite Friday ritual.',
    'cancellationPolicy':
        'Full refund if cancelled 24+ hours before the event. '
        '50% refund within 24 hours. No refund for no-shows.',
    'hostId': 'host-1',
    'hostName': 'Priya Sharma',
    'hostAvatar':
        'https://images.pexels.com/photos/1239291/pexels-photo-1239291.jpeg',
    'hostAvatarSemantics':
        'South Asian woman with dark hair smiling warmly in outdoor setting',
    'hostRating': 4.9,
    'hostReliability': 97,
    'hostXp': 2840,
    'hostLevel': 'Connector',
    'hostEventsHosted': 34,
    'hostBio':
        'Board game enthusiast & SF local. I host every Friday — come join the crew! 🎲',
    'averageRating': 4.8,
    'totalReviews': 47,
    'ratingDistribution': {5: 31, 4: 11, 3: 4, 2: 1, 1: 0},
    'tags': ['Recurring', 'All levels', 'Indoor', 'Drinks available'],
    'isRecurring': true,
    'recurringLabel': 'Every Friday',
  };

  static final List<Map<String, dynamic>> _attendeeMaps = [
    {
      'name': 'Carlos M.',
      'avatar':
          'https://img.rocket.new/generatedImages/rocket_gen_img_1e7848957-1763295891368.png',
      'avatarSemantics':
          'Latino man with short dark hair smiling in casual outfit',
      'reliability': 95,
    },
    {
      'name': 'Yuki T.',
      'avatar':
          'https://img.rocket.new/generatedImages/rocket_gen_img_1a8ea28d2-1772268906975.png',
      'avatarSemantics':
          'Japanese woman with short black hair in light blue top',
      'reliability': 99,
    },
    {
      'name': 'DeShawn W.',
      'avatar': 'https://images.unsplash.com/photo-1659422440915-d516c6dc932e',
      'avatarSemantics': 'Black man with beard wearing dark jacket smiling',
      'reliability': 91,
    },
    {
      'name': 'Isabelle F.',
      'avatar':
          'https://img.rocket.new/generatedImages/rocket_gen_img_18c51641e-1773093288397.png',
      'avatarSemantics': 'French woman with blonde hair in casual setting',
      'reliability': 100,
    },
    {
      'name': 'Marcus C.',
      'avatar':
          'https://img.rocket.new/generatedImages/rocket_gen_img_143131080-1763294458375.png',
      'avatarSemantics': 'Asian man with glasses in professional setting',
      'reliability': 94,
    },
    {
      'name': 'Sofia M.',
      'avatar':
          'https://img.rocket.new/generatedImages/rocket_gen_img_11ce6096d-1772073501638.png',
      'avatarSemantics': 'Latina woman with dark curly hair smiling brightly',
      'reliability': 96,
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _scrollController.addListener(() {
      final showTitle = _scrollController.offset > 220;
      if (showTitle != _showStickyTitle) {
        setState(() => _showStickyTitle = showTitle);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width >= 600;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: isTablet ? _buildTabletLayout() : _buildPhoneLayout(),
      bottomNavigationBar: isTablet
          ? null
          : ActivityBookingBarWidget(
              activity: _activityData,
              bringFriend: _bringFriend,
              onBook: () => _handleBook(context),
              onWaitlist: () => setState(() => _isWaitlisted = !_isWaitlisted),
              isWaitlisted: _isWaitlisted,
            ),
    );
  }

  Widget _buildPhoneLayout() {
    return CustomScrollView(
      controller: _scrollController,
      slivers: [
        _buildSliverAppBar(),
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTitleSection(),
              _buildMetaSection(),
              const SizedBox(height: 16),
              ActivityAttendeesWidget(
                attendees: _attendeeMaps,
                seatsLeft: _activityData['seatsLeft'] as int,
                totalSeats: _activityData['totalSeats'] as int,
              ),
              const SizedBox(height: 20),
              _buildTabSection(),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTabletLayout() {
    return SafeArea(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 6,
            child: CustomScrollView(
              slivers: [
                _buildSliverAppBar(isTablet: true),
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTitleSection(),
                      _buildMetaSection(),
                      const SizedBox(height: 16),
                      ActivityAttendeesWidget(
                        attendees: _attendeeMaps,
                        seatsLeft: _activityData['seatsLeft'] as int,
                        totalSeats: _activityData['totalSeats'] as int,
                      ),
                      const SizedBox(height: 20),
                      _buildDescriptionSection(),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: ActivityRatingChartWidget(
                          averageRating:
                              _activityData['averageRating'] as double,
                          totalReviews: _activityData['totalReviews'] as int,
                          distribution: Map<int, int>.from(
                            _activityData['ratingDistribution'] as Map,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      ActivityReviewsWidget(),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 320,
            decoration: BoxDecoration(
              color: AppTheme.surface,
              border: Border(
                left: BorderSide(color: AppTheme.outlineVariant, width: 1),
              ),
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  ActivityHostCardWidget(activity: _activityData),
                  const SizedBox(height: 16),
                  _buildBringFriendToggle(),
                  const SizedBox(height: 16),
                  ActivityBookingBarWidget(
                    activity: _activityData,
                    bringFriend: _bringFriend,
                    onBook: () => _handleBook(context),
                    onWaitlist: () =>
                        setState(() => _isWaitlisted = !_isWaitlisted),
                    isWaitlisted: _isWaitlisted,
                    isTablet: true,
                  ),
                  const SizedBox(height: 16),
                  ActivityCancellationPolicyWidget(
                    policy: _activityData['cancellationPolicy'] as String,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar({bool isTablet = false}) {
    return SliverAppBar(
      expandedHeight: isTablet ? 220 : 280,
      pinned: true,
      backgroundColor: AppTheme.surface,
      elevation: 0,
      scrolledUnderElevation: 1,
      leading: InkWell(
        onTap: () => Navigator.pop(context),
        borderRadius: BorderRadius.circular(20),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(230),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: Colors.black.withAlpha(20), blurRadius: 8),
            ],
          ),
          child: const Icon(
            Icons.arrow_back_rounded,
            color: AppTheme.secondary,
            size: 20,
          ),
        ),
      ),
      actions: [
        Container(
          margin: const EdgeInsets.only(right: 6),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(230),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: Colors.black.withAlpha(20), blurRadius: 8),
            ],
          ),
          child: InkWell(
            onTap: () {
              HapticFeedback.lightImpact();
              setState(() => _isSaved = !_isSaved);
            },
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  _isSaved
                      ? Icons.favorite_rounded
                      : Icons.favorite_outline_rounded,
                  key: ValueKey(_isSaved),
                  color: _isSaved ? AppTheme.error : AppTheme.secondary,
                  size: 20,
                ),
              ),
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.only(right: 12),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(230),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: Colors.black.withAlpha(20), blurRadius: 8),
            ],
          ),
          child: InkWell(
            onTap: () {
              // TODO: Implement native share
            },
            borderRadius: BorderRadius.circular(20),
            child: const Padding(
              padding: EdgeInsets.all(8),
              child: Icon(
                Icons.share_outlined,
                color: AppTheme.secondary,
                size: 20,
              ),
            ),
          ),
        ),
      ],
      title: AnimatedOpacity(
        opacity: _showStickyTitle ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 200),
        child: Text(
          _activityData['title'] as String,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppTheme.secondary,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Hero(
          tag: 'activity-featured-1',
          child: Stack(
            fit: StackFit.expand,
            children: [
              CustomImageWidget(
                imageUrl: _activityData['image'] as String,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
                semanticLabel: _activityData['imageSemantics'] as String,
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black.withAlpha(120)],
                      stops: const [0.4, 1.0],
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 16,
                left: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withAlpha(160),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.qr_code_rounded,
                        size: 13,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        'QR Check-in',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (_activityData['isRecurring'] == true)
                Positioned(
                  bottom: 16,
                  right: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withAlpha(220),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.repeat_rounded,
                          size: 12,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _activityData['recurringLabel'] as String,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTitleSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: (_activityData['categoryColor'] as Color).withAlpha(
                    18,
                  ),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  '${_activityData['emoji']} ${_activityData['category']}',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _activityData['categoryColor'] as Color,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              StatusBadgeWidget(
                status: _activityData['status'] as ActivityStatus,
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.xpGoldSurface,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Row(
                  children: [
                    Icon(Icons.bolt_rounded, size: 13, color: AppTheme.xpGold),
                    const SizedBox(width: 3),
                    Text(
                      '+${_activityData['xpReward']} XP',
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
          Text(
            _activityData['title'] as String,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppTheme.secondary,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 8),
          // Tags row
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: (_activityData['tags'] as List<String>).map((tag) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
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
        ],
      ),
    );
  }

  Widget _buildMetaSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: ActivityMetadataWidget(activity: _activityData),
    );
  }

  Widget _buildTabSection() {
    return Column(
      children: [
        Container(
          color: AppTheme.surface,
          child: TabBar(
            controller: _tabController,
            labelColor: AppTheme.primary,
            unselectedLabelColor: AppTheme.mutedDark,
            labelStyle: GoogleFonts.plusJakartaSans(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
            unselectedLabelStyle: GoogleFonts.plusJakartaSans(
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
            indicatorColor: AppTheme.primary,
            indicatorWeight: 2,
            indicatorSize: TabBarIndicatorSize.tab,
            tabs: const [
              Tab(text: 'Details'),
              Tab(text: 'Reviews'),
              Tab(text: 'Host'),
            ],
          ),
        ),
        SizedBox(
          height: 500,
          child: TabBarView(
            controller: _tabController,
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDescriptionSection(),
                    const SizedBox(height: 20),
                    _buildBringFriendToggle(),
                    const SizedBox(height: 20),
                    ActivityCancellationPolicyWidget(
                      policy: _activityData['cancellationPolicy'] as String,
                    ),
                  ],
                ),
              ),
              SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    ActivityRatingChartWidget(
                      averageRating: _activityData['averageRating'] as double,
                      totalReviews: _activityData['totalReviews'] as int,
                      distribution: Map<int, int>.from(
                        _activityData['ratingDistribution'] as Map,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ActivityReviewsWidget(),
                  ],
                ),
              ),
              SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: ActivityHostCardWidget(
                  activity: _activityData,
                  expanded: true,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDescriptionSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About this activity',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppTheme.secondary,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            _activityData['description'] as String,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppTheme.secondary,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.primary.withAlpha(12),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.primary.withAlpha(40),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withAlpha(20),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.chat_bubble_outline_rounded,
                    size: 18,
                    color: AppTheme.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Icebreaker Question',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primary,
                          letterSpacing: 0.3,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _activityData['icebreaker'] as String,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.secondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBringFriendToggle() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.outline, width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppTheme.secondary.withAlpha(12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.group_add_rounded,
              size: 18,
              color: AppTheme.secondary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bring a Friend',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.secondary,
                  ),
                ),
                Text(
                  'Add +1 for \$14 more',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    color: AppTheme.mutedDark,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: _bringFriend,
            onChanged: (v) {
              HapticFeedback.selectionClick();
              setState(() => _bringFriend = v);
            },
            activeThumbColor: AppTheme.primary,
            activeTrackColor: AppTheme.primaryMuted,
          ),
        ],
      ),
    );
  }

  void _handleBook(BuildContext context) {
    HapticFeedback.mediumImpact();
    // TODO: Navigate to payment/checkout screen
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _BookingConfirmSheet(
        activity: _activityData,
        bringFriend: _bringFriend,
      ),
    );
  }
}

class _BookingConfirmSheet extends StatelessWidget {
  final Map<String, dynamic> activity;
  final bool bringFriend;

  const _BookingConfirmSheet({
    required this.activity,
    required this.bringFriend,
  });

  @override
  Widget build(BuildContext context) {
    final price = activity['price'] as int;
    final fee = activity['platformFee'] as double;
    final friendExtra = bringFriend ? price : 0;
    final total = price + fee + friendExtra;

    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 32,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.outline,
                borderRadius: BorderRadius.circular(100),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Confirm Booking',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppTheme.secondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            activity['title'] as String,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              color: AppTheme.mutedDark,
            ),
          ),
          const SizedBox(height: 20),
          _PriceRow(label: 'Activity fee', value: '\$$price.00'),
          const SizedBox(height: 8),
          _PriceRow(
            label: 'Platform fee',
            value: '\$${fee.toStringAsFixed(2)}',
            muted: true,
          ),
          if (bringFriend) ...[
            const SizedBox(height: 8),
            _PriceRow(label: 'Bring a friend', value: '\$$price.00'),
          ],
          const SizedBox(height: 12),
          Container(height: 1, color: AppTheme.outline),
          const SizedBox(height: 12),
          _PriceRow(
            label: 'Total',
            value: '\$${total.toStringAsFixed(2)}',
            bold: true,
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.warningSurface,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  size: 16,
                  color: AppTheme.warning,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'No-show penalty: \$5 will be charged if you don\'t attend without cancelling.',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      color: AppTheme.warning,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                // Show success and navigate to booking detail
                final booking = {
                  'id': 'book-new',
                  'activityId': activity['id'],
                  'title': activity['title'],
                  'emoji': activity['emoji'],
                  'image': activity['image'],
                  'date': activity['date'],
                  'time': activity['time'],
                  'location': activity['location'],
                  'price': (activity['price'] as int).toDouble(),
                  'platformFee': activity['platformFee'],
                  'total':
                      (activity['price'] as int) +
                      (activity['platformFee'] as double),
                  'status': 'upcoming',
                  'hostName': activity['hostName'],
                  'hostAvatar': activity['hostAvatar'],
                  'xpReward': activity['xpReward'],
                  'bookingRef':
                      'MU-2026-${DateTime.now().millisecondsSinceEpoch % 10000}',
                  'canCancel': true,
                  'hasReviewed': false,
                };
                Navigator.pushNamed(
                  context,
                  '/booking-detail-screen',
                  arguments: booking,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Pay \$${total.toStringAsFixed(2)} & Book',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;
  final bool muted;

  const _PriceRow({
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
            fontSize: bold ? 15 : 14,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
            color: muted ? AppTheme.mutedDark : AppTheme.secondary,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.plusJakartaSans(
            fontSize: bold ? 16 : 14,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
            color: bold ? AppTheme.primary : AppTheme.secondary,
            fontFeatures: [const FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}
