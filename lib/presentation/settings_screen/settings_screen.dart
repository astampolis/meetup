import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../routes/app_routes.dart';
import '../../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _emailNotifications = true;
  bool _activityReminders = true;
  bool _newMessages = true;
  bool _locationServices = true;
  bool _showDistance = true;
  String _distanceUnit = 'km';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Settings',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppTheme.secondary,
          ),
        ),
      ),
      body: ListView(
        children: [
          _SectionHeader('Account'),
          _SettingsTile(
            icon: Icons.person_outline_rounded,
            title: 'Edit Profile',
            onTap: () =>
                Navigator.pushNamed(context, AppRoutes.editProfileScreen),
          ),
          _SettingsTile(
            icon: Icons.lock_outline_rounded,
            title: 'Change Password',
            onTap: () => _showComingSoon(context),
          ),
          _SettingsTile(
            icon: Icons.email_outlined,
            title: 'Email Address',
            subtitle: 'alex.rivera@meetup.app',
            onTap: () => _showComingSoon(context),
          ),
          _SectionHeader('Notifications'),
          _ToggleTile(
            icon: Icons.notifications_outlined,
            title: 'Push Notifications',
            value: _pushNotifications,
            onChanged: (v) => setState(() => _pushNotifications = v),
          ),
          _ToggleTile(
            icon: Icons.email_outlined,
            title: 'Email Notifications',
            value: _emailNotifications,
            onChanged: (v) => setState(() => _emailNotifications = v),
          ),
          _ToggleTile(
            icon: Icons.alarm_outlined,
            title: 'Activity Reminders',
            value: _activityReminders,
            onChanged: (v) => setState(() => _activityReminders = v),
          ),
          _ToggleTile(
            icon: Icons.chat_bubble_outline_rounded,
            title: 'New Messages',
            value: _newMessages,
            onChanged: (v) => setState(() => _newMessages = v),
          ),
          _SectionHeader('Location & Discovery'),
          _ToggleTile(
            icon: Icons.location_on_outlined,
            title: 'Location Services',
            value: _locationServices,
            onChanged: (v) => setState(() => _locationServices = v),
          ),
          _ToggleTile(
            icon: Icons.near_me_outlined,
            title: 'Show Distance',
            value: _showDistance,
            onChanged: (v) => setState(() => _showDistance = v),
          ),
          _SettingsTile(
            icon: Icons.straighten_rounded,
            title: 'Distance Unit',
            subtitle: _distanceUnit == 'km' ? 'Kilometers' : 'Miles',
            onTap: () {
              setState(
                () => _distanceUnit = _distanceUnit == 'km' ? 'mi' : 'km',
              );
            },
          ),
          _SectionHeader('Privacy'),
          _SettingsTile(
            icon: Icons.visibility_outlined,
            title: 'Profile Visibility',
            subtitle: 'Public',
            onTap: () => _showComingSoon(context),
          ),
          _SettingsTile(
            icon: Icons.block_outlined,
            title: 'Blocked Users',
            onTap: () => _showComingSoon(context),
          ),
          _SectionHeader('Support'),
          _SettingsTile(
            icon: Icons.help_outline_rounded,
            title: 'Help Center',
            onTap: () => _showComingSoon(context),
          ),
          _SettingsTile(
            icon: Icons.star_outline_rounded,
            title: 'Rate the App',
            onTap: () => _showComingSoon(context),
          ),
          _SettingsTile(
            icon: Icons.info_outline_rounded,
            title: 'About MeetUp',
            subtitle: 'Version 1.0.0',
            onTap: () => _showComingSoon(context),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: OutlinedButton(
              onPressed: () => _showLogoutDialog(context),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: BorderSide(color: AppTheme.error),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Log Out',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.error,
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Coming soon!',
          style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600),
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Log Out?',
          style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700),
        ),
        content: Text(
          'Are you sure you want to log out?',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            color: AppTheme.mutedDark,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              'Cancel',
              style: GoogleFonts.plusJakartaSans(color: AppTheme.mutedDark),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.signUpLoginScreen,
                (_) => false,
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.error),
            child: Text(
              'Log Out',
              style: GoogleFonts.plusJakartaSans(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: GoogleFonts.plusJakartaSans(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: AppTheme.muted,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.surface,
      child: ListTile(
        leading: Icon(icon, color: AppTheme.secondary, size: 22),
        title: Text(
          title,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppTheme.secondary,
          ),
        ),
        subtitle: subtitle != null
            ? Text(
                subtitle!,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  color: AppTheme.mutedDark,
                ),
              )
            : null,
        trailing: Icon(
          Icons.chevron_right_rounded,
          color: AppTheme.muted,
          size: 20,
        ),
        onTap: onTap,
      ),
    );
  }
}

class _ToggleTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.surface,
      child: ListTile(
        leading: Icon(icon, color: AppTheme.secondary, size: 22),
        title: Text(
          title,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppTheme.secondary,
          ),
        ),
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: AppTheme.primary,
        ),
      ),
    );
  }
}
