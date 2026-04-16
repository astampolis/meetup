import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

// V2 Search Integrated AppBar — AnimatedContainer expands inline — LOCKED
class HomeAppBarWidget extends StatelessWidget {
  final bool isSearchExpanded;
  final TextEditingController searchController;
  final VoidCallback onSearchToggle;
  final VoidCallback onNotificationTap;

  const HomeAppBarWidget({
    super.key,
    required this.isSearchExpanded,
    required this.searchController,
    required this.onSearchToggle,
    required this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.surface,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          if (!isSearchExpanded) ...[
            _buildLogo(),
            const SizedBox(width: 8),
            _buildLocationPill(),
            const Spacer(),
          ],
          _buildSearchArea(context),
          if (!isSearchExpanded) ...[
            const SizedBox(width: 8),
            _buildNotificationButton(),
            const SizedBox(width: 8),
            _buildAvatar(),
          ],
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: AppTheme.primary,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.explore_rounded,
            color: Colors.white,
            size: 18,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          'MeetUp',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: AppTheme.secondary,
          ),
        ),
      ],
    );
  }

  Widget _buildLocationPill() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.surfaceVariant,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.location_on_rounded, size: 12, color: AppTheme.primary),
          const SizedBox(width: 3),
          Text(
            'San Francisco',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppTheme.secondary,
            ),
          ),
          const SizedBox(width: 2),
          Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 14,
            color: AppTheme.mutedDark,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchArea(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutQuart,
      width: isSearchExpanded ? MediaQuery.of(context).size.width - 32 : 36,
      height: 36,
      decoration: BoxDecoration(
        color: isSearchExpanded
            ? AppTheme.surfaceVariant
            : AppTheme.surfaceVariant,
        borderRadius: BorderRadius.circular(100),
        border: isSearchExpanded
            ? Border.all(color: AppTheme.primary, width: 1.5)
            : null,
      ),
      child: isSearchExpanded
          ? Row(
              children: [
                const SizedBox(width: 12),
                Icon(Icons.search_rounded, size: 18, color: AppTheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: searchController,
                    autofocus: true,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      color: AppTheme.secondary,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Search activities, hosts...',
                      hintStyle: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        color: AppTheme.muted,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
                InkWell(
                  onTap: onSearchToggle,
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Icon(
                      Icons.close_rounded,
                      size: 18,
                      color: AppTheme.mutedDark,
                    ),
                  ),
                ),
              ],
            )
          : InkWell(
              onTap: onSearchToggle,
              borderRadius: BorderRadius.circular(100),
              child: Center(
                child: Icon(
                  Icons.search_rounded,
                  size: 20,
                  color: AppTheme.secondary,
                ),
              ),
            ),
    );
  }

  Widget _buildNotificationButton() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        InkWell(
          onTap: onNotificationTap,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppTheme.surfaceVariant,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.notifications_outlined,
              size: 20,
              color: AppTheme.secondary,
            ),
          ),
        ),
        Positioned(
          right: 4,
          top: 4,
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: AppTheme.primary,
              shape: BoxShape.circle,
              border: Border.all(color: AppTheme.surface, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAvatar() {
    return GestureDetector(
      onTap: () {
        // Navigate to profile from context
      },
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppTheme.primary, width: 2),
          image: const DecorationImage(
            image: NetworkImage(
              'https://images.pexels.com/photos/1681010/pexels-photo-1681010.jpeg',
            ),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
