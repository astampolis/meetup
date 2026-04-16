import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../routes/app_routes.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_navigation.dart';
import './widgets/ai_match_banner_widget.dart';
import './widgets/featured_activity_widget.dart';
import './widgets/happening_now_widget.dart';
import './widgets/home_app_bar_widget.dart';
import './widgets/mood_filter_widget.dart';
import './widgets/near_you_list_widget.dart';

// TODO: Replace with Riverpod/Bloc for production state management
class HomeDiscoverScreen extends StatefulWidget {
  const HomeDiscoverScreen({super.key});

  @override
  State<HomeDiscoverScreen> createState() => _HomeDiscoverScreenState();
}

class _HomeDiscoverScreenState extends State<HomeDiscoverScreen>
    with TickerProviderStateMixin {
  int _currentNavIndex = 0;
  bool _isRefreshing = false;
  String _selectedMood = 'All';
  bool _isSearchExpanded = false;
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  late AnimationController _fabController;
  late Animation<double> _fabAnimation;

  @override
  void initState() {
    super.initState();
    _fabController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _fabAnimation = CurvedAnimation(
      parent: _fabController,
      curve: Curves.easeOutBack,
    );
    _fabController.forward();

    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.offset > 100 && _fabAnimation.value == 1.0) {
      // FAB stays visible
    }
  }

  @override
  void dispose() {
    _fabController.dispose();
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    setState(() => _isRefreshing = true);
    // TODO: Replace with real API refresh call
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) setState(() => _isRefreshing = false);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width >= 600;

    return Scaffold(
      backgroundColor: AppTheme.background,
      extendBody: true,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            HomeAppBarWidget(
              isSearchExpanded: _isSearchExpanded,
              searchController: _searchController,
              onSearchToggle: () {
                HapticFeedback.lightImpact();
                setState(() => _isSearchExpanded = !_isSearchExpanded);
                if (!_isSearchExpanded) {
                  _searchController.clear();
                } else {
                  // Navigate to explore when search is tapped
                  Future.delayed(const Duration(milliseconds: 100), () {
                    if (mounted) {
                      Navigator.pushNamed(context, AppRoutes.exploreScreen);
                    }
                    setState(() => _isSearchExpanded = false);
                  });
                }
              },
              onNotificationTap: () {
                Navigator.pushNamed(context, AppRoutes.notificationsScreen);
              },
            ),
            Expanded(
              child: isTablet ? _buildTabletLayout() : _buildPhoneLayout(),
            ),
          ],
        ),
      ),
      floatingActionButton: ScaleTransition(
        scale: _fabAnimation,
        child: FloatingActionButton.extended(
          onPressed: () {
            HapticFeedback.mediumImpact();
            Navigator.pushNamed(context, AppRoutes.hostEventScreen);
          },
          icon: const Icon(Icons.add_rounded, size: 20),
          label: Text(
            'Host Activity',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          backgroundColor: AppTheme.secondary,
          foregroundColor: Colors.white,
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: _currentNavIndex,
        onTap: (index) {
          HapticFeedback.selectionClick();
          setState(() => _currentNavIndex = index);
          if (index == 1) Navigator.pushNamed(context, AppRoutes.savedScreen);
          if (index == 2) {
            Navigator.pushNamed(context, AppRoutes.messagesScreen);
          }
          if (index == 3) Navigator.pushNamed(context, AppRoutes.profileScreen);
        },
      ),
    );
  }

  Widget _buildPhoneLayout() {
    return RefreshIndicator(
      onRefresh: _onRefresh,
      color: AppTheme.primary,
      child: CustomScrollView(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: MoodFilterWidget(
                selectedMood: _selectedMood,
                onMoodChanged: (mood) => setState(() => _selectedMood = mood),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: FeaturedActivityWidget(
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.activityDetailScreen,
                ),
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
          SliverToBoxAdapter(
            child: HappeningNowWidget(
              onActivityTap: () =>
                  Navigator.pushNamed(context, AppRoutes.activityDetailScreen),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: AiMatchBannerWidget(
                onTap: () {
                  // TODO: Navigate to AI match results
                },
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Near You',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.secondary,
                    ),
                  ),
                  TextButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.exploreScreen),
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
          ),
          SliverPadding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 120),
            sliver: NearYouListWidget(
              onActivityTap: () =>
                  Navigator.pushNamed(context, AppRoutes.activityDetailScreen),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabletLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 6,
          child: RefreshIndicator(
            onRefresh: _onRefresh,
            color: AppTheme.primary,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: MoodFilterWidget(
                      selectedMood: _selectedMood,
                      onMoodChanged: (mood) =>
                          setState(() => _selectedMood = mood),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: FeaturedActivityWidget(
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.activityDetailScreen,
                      ),
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 20)),
                SliverPadding(
                  padding: const EdgeInsets.only(
                    left: 16,
                    right: 16,
                    bottom: 120,
                  ),
                  sliver: NearYouListWidget(
                    onActivityTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.activityDetailScreen,
                    ),
                    isTablet: true,
                  ),
                ),
              ],
            ),
          ),
        ),
        Container(
          width: 300,
          decoration: BoxDecoration(
            color: AppTheme.surface,
            border: Border(
              left: BorderSide(color: AppTheme.outlineVariant, width: 1),
            ),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: AiMatchBannerWidget(onTap: () {}, compact: true),
              ),
              Expanded(
                child: HappeningNowWidget(
                  onActivityTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.activityDetailScreen,
                  ),
                  vertical: true,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
