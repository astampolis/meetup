import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../routes/app_routes.dart';
import '../../services/mock_data_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_navigation.dart';
import '../../widgets/custom_image_widget.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';
  String _selectedSort = 'Nearest';
  double _maxPrice = 50;
  bool _freeOnly = false;
  bool _showFilters = false;
  List<Map<String, dynamic>> _results = [];
  int _currentNavIndex = 0;

  final List<String> _sortOptions = [
    'Nearest',
    'Soonest',
    'Top Rated',
    'Price ↑',
    'Price ↓',
  ];

  @override
  void initState() {
    super.initState();
    _results = List.from(MockDataService.activities);
    _searchController.addListener(_onSearch);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearch() {
    final q = _searchController.text.toLowerCase();
    setState(() {
      _results = MockDataService.activities.where((a) {
        final matchesQuery =
            q.isEmpty ||
            (a['title'] as String).toLowerCase().contains(q) ||
            (a['category'] as String).toLowerCase().contains(q) ||
            (a['location'] as String).toLowerCase().contains(q);
        final matchesCategory =
            _selectedCategory == 'All' || a['category'] == _selectedCategory;
        final matchesPrice = !_freeOnly || (a['price'] as int) == 0;
        return matchesQuery && matchesCategory && matchesPrice;
      }).toList();
    });
  }

  void _applyFilters() {
    setState(() {
      _results = MockDataService.activities.where((a) {
        final q = _searchController.text.toLowerCase();
        final matchesQuery =
            q.isEmpty ||
            (a['title'] as String).toLowerCase().contains(q) ||
            (a['category'] as String).toLowerCase().contains(q);
        final matchesCategory =
            _selectedCategory == 'All' || a['category'] == _selectedCategory;
        final matchesPrice = _freeOnly
            ? (a['price'] as int) == 0
            : (a['price'] as int) <= _maxPrice;
        return matchesQuery && matchesCategory && matchesPrice;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildSearchBar(),
            _buildCategoryChips(),
            if (_showFilters) _buildFilterPanel(),
            Expanded(
              child: _results.isEmpty
                  ? _buildEmptyState()
                  : _buildResultsGrid(),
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
          if (i == 2) {
            Navigator.pushReplacementNamed(context, AppRoutes.messagesScreen);
          }
          if (i == 3) {
            Navigator.pushReplacementNamed(context, AppRoutes.profileScreen);
          }
        },
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      color: AppTheme.surface,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: AppTheme.surfaceVariant,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.outline),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 12),
                  Icon(Icons.search_rounded, color: AppTheme.muted, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        color: AppTheme.secondary,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Search activities, places...',
                        hintStyle: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          color: AppTheme.muted,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                        isDense: true,
                      ),
                    ),
                  ),
                  if (_searchController.text.isNotEmpty)
                    GestureDetector(
                      onTap: () {
                        _searchController.clear();
                        _applyFilters();
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Icon(
                          Icons.close_rounded,
                          size: 16,
                          color: AppTheme.muted,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              setState(() => _showFilters = !_showFilters);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: _showFilters
                    ? AppTheme.primary
                    : AppTheme.surfaceVariant,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _showFilters ? AppTheme.primary : AppTheme.outline,
                ),
              ),
              child: Icon(
                Icons.tune_rounded,
                size: 20,
                color: _showFilters ? Colors.white : AppTheme.secondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChips() {
    final cats = [
      'All',
      ...MockDataService.categories.map((c) => c['label'] as String),
    ];
    return Container(
      color: AppTheme.surface,
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: cats.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final cat = cats[i];
          final isSelected = _selectedCategory == cat;
          final catData = MockDataService.categories.firstWhere(
            (c) => c['label'] == cat,
            orElse: () => {'emoji': '✨', 'color': AppTheme.primary},
          );
          return GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              setState(() => _selectedCategory = cat);
              _applyFilters();
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.primary : AppTheme.surfaceVariant,
                borderRadius: BorderRadius.circular(100),
                border: Border.all(
                  color: isSelected ? AppTheme.primary : AppTheme.outline,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (cat != 'All') ...[
                    Text(
                      catData['emoji'] as String,
                      style: const TextStyle(fontSize: 13),
                    ),
                    const SizedBox(width: 4),
                  ],
                  Text(
                    cat,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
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

  Widget _buildFilterPanel() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      color: AppTheme.surface,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(height: 1),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Sort by',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.secondary,
                ),
              ),
              DropdownButton<String>(
                value: _selectedSort,
                underline: const SizedBox(),
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primary,
                ),
                items: _sortOptions
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => setState(() => _selectedSort = v!),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Free only',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.secondary,
                ),
              ),
              Switch(
                value: _freeOnly,
                onChanged: (v) {
                  setState(() => _freeOnly = v);
                  _applyFilters();
                },
                activeThumbColor: AppTheme.primary,
              ),
            ],
          ),
          if (!_freeOnly) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Max price',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.secondary,
                  ),
                ),
                Text(
                  '\$${_maxPrice.toInt()}',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.primary,
                  ),
                ),
              ],
            ),
            Slider(
              value: _maxPrice,
              min: 0,
              max: 100,
              divisions: 20,
              activeColor: AppTheme.primary,
              onChanged: (v) {
                setState(() => _maxPrice = v);
                _applyFilters();
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildResultsGrid() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            children: [
              Text(
                '${_results.length} activities found',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.mutedDark,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
            itemCount: _results.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, i) => _ActivityCard(
              activity: _results[i],
              onTap: () =>
                  Navigator.pushNamed(context, AppRoutes.activityDetailScreen),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('🔍', style: const TextStyle(fontSize: 48)),
          const SizedBox(height: 16),
          Text(
            'No activities found',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppTheme.secondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your filters or search',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              color: AppTheme.mutedDark,
            ),
          ),
          const SizedBox(height: 24),
          TextButton(
            onPressed: () {
              _searchController.clear();
              setState(() {
                _selectedCategory = 'All';
                _freeOnly = false;
                _maxPrice = 50;
                _results = List.from(MockDataService.activities);
              });
            },
            child: Text(
              'Clear filters',
              style: GoogleFonts.plusJakartaSans(
                color: AppTheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  final Map<String, dynamic> activity;
  final VoidCallback onTap;

  const _ActivityCard({required this.activity, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final price = activity['price'] as int;
    final color = activity['categoryColor'] as Color;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.outlineVariant),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(16),
              ),
              child: CustomImageWidget(
                imageUrl: activity['image'] as String,
                width: 100,
                height: 110,
                fit: BoxFit.cover,
                semanticLabel: activity['imageSemantics'] as String,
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
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: color.withAlpha(25),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Text(
                            '${activity['emoji']} ${activity['category']}',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: color,
                            ),
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.star_rounded,
                          size: 13,
                          color: AppTheme.xpGold,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          '${activity['rating']}',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.secondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      activity['title'] as String,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.secondary,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          Icons.schedule_rounded,
                          size: 12,
                          color: AppTheme.muted,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          '${activity['date']} · ${activity['time']}',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11,
                            color: AppTheme.mutedDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_rounded,
                              size: 12,
                              color: AppTheme.muted,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              activity['distance'] as String,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 11,
                                color: AppTheme.mutedDark,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          price == 0 ? 'Free' : '\$$price',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: price == 0
                                ? AppTheme.success
                                : AppTheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
