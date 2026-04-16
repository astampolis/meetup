import 'package:flutter/material.dart';

import '../presentation/activity_detail_screen/activity_detail_screen.dart';
import '../presentation/booking_detail_screen/booking_detail_screen.dart';
import '../presentation/chat_detail_screen/chat_detail_screen.dart';
import '../presentation/edit_profile_screen/edit_profile_screen.dart';
import '../presentation/explore_screen/explore_screen.dart';
import '../presentation/home_discover_screen/home_discover_screen.dart';
import '../presentation/host_event_screen/host_event_screen.dart';
import '../presentation/messages_screen/messages_screen.dart';
import '../presentation/notifications_screen/notifications_screen.dart';
import '../presentation/profile_screen/profile_screen.dart';
import '../presentation/saved_screen/saved_screen.dart';
import '../presentation/settings_screen/settings_screen.dart';
import '../presentation/sign_up_login_screen/sign_up_login_screen.dart';

class AppRoutes {
  static const String initial = '/';
  static const String signUpLoginScreen = '/sign-up-login-screen';
  static const String homeDiscoverScreen = '/home-discover-screen';
  static const String activityDetailScreen = '/activity-detail-screen';
  static const String exploreScreen = '/explore-screen';
  static const String messagesScreen = '/messages-screen';
  static const String chatDetailScreen = '/chat-detail-screen';
  static const String notificationsScreen = '/notifications-screen';
  static const String profileScreen = '/profile-screen';
  static const String editProfileScreen = '/edit-profile-screen';
  static const String settingsScreen = '/settings-screen';
  static const String hostEventScreen = '/host-event-screen';
  static const String savedScreen = '/saved-screen';
  static const String bookingDetailScreen = '/booking-detail-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SignUpLoginScreen(),
    signUpLoginScreen: (context) => const SignUpLoginScreen(),
    homeDiscoverScreen: (context) => const HomeDiscoverScreen(),
    activityDetailScreen: (context) => const ActivityDetailScreen(),
    exploreScreen: (context) => const ExploreScreen(),
    messagesScreen: (context) => const MessagesScreen(),
    chatDetailScreen: (context) => const ChatDetailScreen(),
    notificationsScreen: (context) => const NotificationsScreen(),
    profileScreen: (context) => const ProfileScreen(),
    editProfileScreen: (context) => const EditProfileScreen(),
    settingsScreen: (context) => const SettingsScreen(),
    hostEventScreen: (context) => const HostEventScreen(),
    savedScreen: (context) => const SavedScreen(),
    bookingDetailScreen: (context) => const BookingDetailScreen(),
  };
}
