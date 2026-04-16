import '../theme/app_theme.dart';
import 'package:flutter/material.dart';

class MockDataService {
  // ── Activities ──────────────────────────────────────────────────────────────
  static List<Map<String, dynamic>> get activities => [
    {
      'id': 'act-1',
      'title': 'Friday Night Board Game Night at Café Tempo',
      'category': 'Board Games',
      'emoji': '🎲',
      'categoryColor': AppTheme.boardGames,
      'image':
          'https://img.rocket.new/generatedImages/rocket_gen_img_11201f1e8-1767643916308.png',
      'imageSemantics':
          'Group of friends laughing and playing board games at a café table',
      'price': 14,
      'seatsLeft': 2,
      'totalSeats': 8,
      'distance': '0.8 km',
      'date': 'Friday, Apr 17',
      'time': '7:00 PM',
      'duration': '3 hrs',
      'location': 'Café Tempo, Valencia St, SF',
      'rating': 4.8,
      'reviewCount': 47,
      'xpReward': 50,
      'hostName': 'Priya S.',
      'hostAvatar':
          'https://img.rocket.new/generatedImages/rocket_gen_img_13b6a43aa-1776268835666.png',
      'tags': ['Recurring', 'All levels', 'Indoor'],
      'isSaved': false,
      'status': 'almost_full',
    },
    {
      'id': 'act-2',
      'title': 'Sunday Morning Hike — Twin Peaks',
      'category': 'Hiking',
      'emoji': '🥾',
      'categoryColor': AppTheme.hiking,
      'image':
          'https://images.unsplash.com/photo-1663512613492-2a0a205bf432',
      'imageSemantics':
          'Hikers on a scenic mountain trail with city views in the background',
      'price': 0,
      'seatsLeft': 7,
      'totalSeats': 12,
      'distance': '2.1 km',
      'date': 'Sunday, Apr 19',
      'time': '8:00 AM',
      'duration': '2.5 hrs',
      'location': 'Twin Peaks Blvd, SF',
      'rating': 4.9,
      'reviewCount': 62,
      'xpReward': 40,
      'hostName': 'Marcus T.',
      'hostAvatar':
          'https://img.rocket.new/generatedImages/rocket_gen_img_1c19c6325-1776268831776.png',
      'tags': ['Free', 'Outdoors', 'Moderate'],
      'isSaved': true,
      'status': 'open',
    },
    {
      'id': 'act-3',
      'title': 'Specialty Coffee Tasting & Brewing Workshop',
      'category': 'Coffee',
      'emoji': '☕',
      'categoryColor': AppTheme.coffee,
      'image':
          'https://images.unsplash.com/photo-1693682085177-1bc7790cbfdf',
      'imageSemantics':
          'Barista pouring latte art into a white ceramic cup on wooden table',
      'price': 22,
      'seatsLeft': 4,
      'totalSeats': 6,
      'distance': '1.3 km',
      'date': 'Saturday, Apr 18',
      'time': '10:00 AM',
      'duration': '2 hrs',
      'location': 'Ritual Coffee, Hayes Valley',
      'rating': 4.7,
      'reviewCount': 28,
      'xpReward': 35,
      'hostName': 'Yuki T.',
      'hostAvatar':
          'https://img.rocket.new/generatedImages/rocket_gen_img_17694aa5b-1764668669143.png',
      'tags': ['Workshop', 'Small group', 'Indoor'],
      'isSaved': false,
      'status': 'open',
    },
    {
      'id': 'act-4',
      'title': 'Pickup Basketball — Mission Dolores Park',
      'category': 'Sports',
      'emoji': '🏀',
      'categoryColor': AppTheme.sports,
      'image':
          'https://images.unsplash.com/photo-1662043872183-305fe041f185',
      'imageSemantics':
          'People playing basketball on an outdoor court on a sunny day',
      'price': 5,
      'seatsLeft': 3,
      'totalSeats': 10,
      'distance': '0.5 km',
      'date': 'Saturday, Apr 18',
      'time': '3:00 PM',
      'duration': '2 hrs',
      'location': 'Dolores Park Courts, SF',
      'rating': 4.6,
      'reviewCount': 33,
      'xpReward': 30,
      'hostName': 'DeShawn W.',
      'hostAvatar':
          'https://img.rocket.new/generatedImages/rocket_gen_img_108601ce2-1776268832150.png',
      'tags': ['Outdoors', 'All levels', 'Recurring'],
      'isSaved': false,
      'status': 'open',
    },
    {
      'id': 'act-5',
      'title': 'Watercolor Painting for Beginners',
      'category': 'Arts',
      'emoji': '🎨',
      'categoryColor': AppTheme.arts,
      'image':
          'https://images.unsplash.com/photo-1615339725569-80172615f345',
      'imageSemantics':
          'Person painting colorful watercolor flowers on white paper at a table',
      'price': 28,
      'seatsLeft': 5,
      'totalSeats': 8,
      'distance': '1.8 km',
      'date': 'Thursday, Apr 16',
      'time': '6:30 PM',
      'duration': '2.5 hrs',
      'location': 'The Canvas Studio, SOMA',
      'rating': 4.9,
      'reviewCount': 41,
      'xpReward': 45,
      'hostName': 'Isabelle F.',
      'hostAvatar':
          'https://images.unsplash.com/photo-1657049199451-d7c2c0d2b36a',
      'tags': ['Beginner friendly', 'Materials included', 'Indoor'],
      'isSaved': true,
      'status': 'open',
    },
    {
      'id': 'act-6',
      'title': 'Language Exchange — Spanish & English',
      'category': 'Social',
      'emoji': '🗣️',
      'categoryColor': AppTheme.social,
      'image':
          'https://img.rocket.new/generatedImages/rocket_gen_img_1af3ae005-1772099406204.png',
      'imageSemantics':
          'Two people having an animated conversation at a café table with notebooks',
      'price': 0,
      'seatsLeft': 8,
      'totalSeats': 16,
      'distance': '0.9 km',
      'date': 'Wednesday, Apr 15',
      'time': '6:00 PM',
      'duration': '2 hrs',
      'location': 'Philz Coffee, Mission',
      'rating': 4.5,
      'reviewCount': 55,
      'xpReward': 25,
      'hostName': 'Sofia M.',
      'hostAvatar':
          'https://img.rocket.new/generatedImages/rocket_gen_img_15c8a58a8-1770070987828.png',
      'tags': ['Free', 'Language', 'Social'],
      'isSaved': false,
      'status': 'open',
    },
  ];

  // ── Conversations ────────────────────────────────────────────────────────────
  static List<Map<String, dynamic>> get conversations => [
    {
      'id': 'conv-1',
      'activityId': 'act-1',
      'activityTitle': 'Board Game Night',
      'activityEmoji': '🎲',
      'isGroup': true,
      'name': 'Board Game Night Group',
      'avatar':
          'https://images.pexels.com/photos/3165335/pexels-photo-3165335.jpeg',
      'lastMessage': 'Priya: See you all Friday! 🎉',
      'time': '2m ago',
      'unread': 3,
      'members': 6,
      'messages': [
        {
          'sender': 'Priya S.',
          'text': 'Hey everyone! Excited for Friday 🎲',
          'time': '10:30 AM',
          'isMe': false,
          'avatar':
              'https://images.unsplash.com/photo-1516038307846-32bb396b58d9',
        },
        {
          'sender': 'Carlos M.',
          'text': 'Can\'t wait! Should I bring Catan?',
          'time': '10:32 AM',
          'isMe': false,
          'avatar':
              'https://images.pexels.com/photos/1681010/pexels-photo-1681010.jpeg',
        },
        {
          'sender': 'Me',
          'text': 'Yes please! And maybe Codenames too?',
          'time': '10:35 AM',
          'isMe': true,
          'avatar': '',
        },
        {
          'sender': 'Priya S.',
          'text': 'Great idea! I\'ll have Ticket to Ride ready too',
          'time': '10:40 AM',
          'isMe': false,
          'avatar':
              'https://images.pexels.com/photos/1239291/pexels-photo-1239291.jpeg',
        },
        {
          'sender': 'Yuki T.',
          'text': 'I\'m bringing snacks 🍕',
          'time': '11:00 AM',
          'isMe': false,
          'avatar':
              'https://images.pexels.com/photos/1130626/pexels-photo-1130626.jpeg',
        },
        {
          'sender': 'Priya S.',
          'text': 'See you all Friday! 🎉',
          'time': '2m ago',
          'isMe': false,
          'avatar':
              'https://img.rocket.new/generatedImages/rocket_gen_img_199101474-1772254250901.png',
        },
      ],
    },
    {
      'id': 'conv-2',
      'activityId': 'act-2',
      'activityTitle': 'Twin Peaks Hike',
      'activityEmoji': '🥾',
      'isGroup': false,
      'name': 'Marcus T.',
      'avatar':
          'https://images.pexels.com/photos/1681010/pexels-photo-1681010.jpeg',
      'lastMessage': 'Meet at the trailhead at 7:45?',
      'time': '1h ago',
      'unread': 1,
      'members': 2,
      'messages': [
        {
          'sender': 'Marcus T.',
          'text': 'Hey! Looking forward to the hike Sunday',
          'time': '9:00 AM',
          'isMe': false,
          'avatar':
              'https://images.unsplash.com/photo-1568202211337-4a9e60768c3f',
        },
        {
          'sender': 'Me',
          'text': 'Same! What should I bring?',
          'time': '9:15 AM',
          'isMe': true,
          'avatar': '',
        },
        {
          'sender': 'Marcus T.',
          'text': 'Water, snacks, and good shoes. It\'s a moderate trail',
          'time': '9:20 AM',
          'isMe': false,
          'avatar':
              'https://images.pexels.com/photos/1681010/pexels-photo-1681010.jpeg',
        },
        {
          'sender': 'Marcus T.',
          'text': 'Meet at the trailhead at 7:45?',
          'time': '1h ago',
          'isMe': false,
          'avatar':
              'https://images.unsplash.com/photo-1634335826894-84923fd192ea',
        },
      ],
    },
    {
      'id': 'conv-3',
      'activityId': 'act-3',
      'activityTitle': 'Coffee Workshop',
      'activityEmoji': '☕',
      'isGroup': true,
      'name': 'Coffee Tasting Group',
      'avatar':
          'https://images.unsplash.com/photo-1550353992-0b7685563a4c',
      'lastMessage': 'Yuki: Bring your favorite mug!',
      'time': '3h ago',
      'unread': 0,
      'members': 5,
      'messages': [
        {
          'sender': 'Yuki T.',
          'text': 'Welcome to the coffee workshop group! ☕',
          'time': '8:00 AM',
          'isMe': false,
          'avatar':
              'https://img.rocket.new/generatedImages/rocket_gen_img_17694aa5b-1764668669143.png',
        },
        {
          'sender': 'Me',
          'text': 'So excited for this!',
          'time': '8:05 AM',
          'isMe': true,
          'avatar': '',
        },
        {
          'sender': 'Yuki T.',
          'text': 'Bring your favorite mug!',
          'time': '3h ago',
          'isMe': false,
          'avatar':
              'https://images.unsplash.com/photo-1619019302140-d83360b65dbe',
        },
      ],
    },
  ];

  // ── Notifications ────────────────────────────────────────────────────────────
  static List<Map<String, dynamic>> get notifications => [
    {
      'id': 'notif-1',
      'type': 'booking_confirmed',
      'title': 'Booking Confirmed! 🎉',
      'body': 'Your spot at Board Game Night is confirmed. See you Friday!',
      'time': '2 min ago',
      'isRead': false,
      'icon': Icons.check_circle_rounded,
      'iconColor': AppTheme.success,
      'activityId': 'act-1',
    },
    {
      'id': 'notif-2',
      'type': 'xp_earned',
      'title': 'You earned 50 XP! ⭐',
      'body': 'You attended Coffee Tasting Workshop. Keep it up!',
      'time': '1h ago',
      'isRead': false,
      'icon': Icons.star_rounded,
      'iconColor': AppTheme.xpGold,
      'activityId': null,
    },
    {
      'id': 'notif-3',
      'type': 'new_message',
      'title': 'New message from Priya S.',
      'body': 'See you all Friday! 🎉',
      'time': '2h ago',
      'isRead': false,
      'icon': Icons.chat_bubble_rounded,
      'iconColor': AppTheme.primary,
      'activityId': 'act-1',
    },
    {
      'id': 'notif-4',
      'type': 'activity_reminder',
      'title': 'Reminder: Hike tomorrow 🥾',
      'body': 'Twin Peaks Hike starts at 8:00 AM. Don\'t forget your water!',
      'time': '5h ago',
      'isRead': true,
      'icon': Icons.notifications_rounded,
      'iconColor': AppTheme.warning,
      'activityId': 'act-2',
    },
    {
      'id': 'notif-5',
      'type': 'new_follower',
      'title': 'Marcus T. followed you',
      'body': 'You have a new follower on MeetUp.',
      'time': '1d ago',
      'isRead': true,
      'icon': Icons.person_add_rounded,
      'iconColor': AppTheme.secondary,
      'activityId': null,
    },
    {
      'id': 'notif-6',
      'type': 'level_up',
      'title': 'Level Up! You\'re now a Connector 🏆',
      'body': 'You\'ve reached 500 XP. New badge unlocked!',
      'time': '2d ago',
      'isRead': true,
      'icon': Icons.emoji_events_rounded,
      'iconColor': AppTheme.xpGold,
      'activityId': null,
    },
    {
      'id': 'notif-7',
      'type': 'seat_alert',
      'title': 'Last 2 seats! ⚡',
      'body': 'Watercolor Painting is almost full. Book now!',
      'time': '3d ago',
      'isRead': true,
      'icon': Icons.bolt_rounded,
      'iconColor': AppTheme.error,
      'activityId': 'act-5',
    },
  ];

  // ── Bookings ─────────────────────────────────────────────────────────────────
  static List<Map<String, dynamic>> get bookings => [
    {
      'id': 'book-1',
      'activityId': 'act-1',
      'title': 'Friday Night Board Game Night',
      'emoji': '🎲',
      'image':
          'https://img.rocket.new/generatedImages/rocket_gen_img_199101474-1772254250901.png',
      'date': 'Friday, Apr 17, 2026',
      'time': '7:00 PM',
      'location': 'Café Tempo, Valencia St',
      'price': 14.0,
      'platformFee': 1.50,
      'total': 15.50,
      'status': 'upcoming',
      'hostName': 'Priya S.',
      'hostAvatar':
          'https://images.pexels.com/photos/1239291/pexels-photo-1239291.jpeg',
      'xpReward': 50,
      'bookingRef': 'MU-2026-4471',
      'canCancel': true,
      'hasReviewed': false,
    },
    {
      'id': 'book-2',
      'activityId': 'act-3',
      'title': 'Specialty Coffee Tasting Workshop',
      'emoji': '☕',
      'image':
          'https://img.rocket.new/generatedImages/rocket_gen_img_17a093859-1776268831283.png',
      'date': 'Saturday, Apr 5, 2026',
      'time': '10:00 AM',
      'location': 'Ritual Coffee, Hayes Valley',
      'price': 22.0,
      'platformFee': 2.20,
      'total': 24.20,
      'status': 'completed',
      'hostName': 'Yuki T.',
      'hostAvatar':
          'https://images.unsplash.com/photo-1657049199451-d7c2c0d2b36a',
      'xpReward': 35,
      'bookingRef': 'MU-2026-3892',
      'canCancel': false,
      'hasReviewed': false,
    },
    {
      'id': 'book-3',
      'activityId': 'act-5',
      'title': 'Watercolor Painting for Beginners',
      'emoji': '🎨',
      'image':
          'https://images.unsplash.com/photo-1657049199451-d7c2c0d2b36a',
      'date': 'Thursday, Mar 28, 2026',
      'time': '6:30 PM',
      'location': 'The Canvas Studio, SOMA',
      'price': 28.0,
      'platformFee': 2.80,
      'total': 30.80,
      'status': 'completed',
      'hostName': 'Isabelle F.',
      'hostAvatar':
          'https://images.pexels.com/photos/1130626/pexels-photo-1130626.jpeg',
      'xpReward': 45,
      'bookingRef': 'MU-2026-3201',
      'canCancel': false,
      'hasReviewed': true,
    },
  ];

  // ── User Profile ─────────────────────────────────────────────────────────────
  static Map<String, dynamic> get currentUser => {
    'id': 'user-me',
    'name': 'Alex Rivera',
    'username': '@alex.rivera',
    'avatar':
        'https://images.unsplash.com/photo-1500677404910-8a5f28009d75',
    'avatarSemantics':
        'Young man with dark hair smiling in casual outdoor setting',
    'bio': 'SF local • Board game enthusiast • Always down for a hike ☀️',
    'location': 'San Francisco, CA',
    'joinedDate': 'March 2025',
    'xp': 520,
    'level': 'Connector',
    'nextLevel': 'Explorer',
    'xpToNextLevel': 1000,
    'reliability': 96,
    'activitiesAttended': 12,
    'activitiesHosted': 3,
    'followers': 47,
    'following': 38,
    'badges': [
      {'id': 'b1', 'emoji': '🎲', 'label': 'Game Master', 'earned': true},
      {'id': 'b2', 'emoji': '🥾', 'label': 'Trail Blazer', 'earned': true},
      {'id': 'b3', 'emoji': '☕', 'label': 'Coffee Snob', 'earned': true},
      {'id': 'b4', 'emoji': '🏆', 'label': 'Connector', 'earned': true},
      {'id': 'b5', 'emoji': '🌟', 'label': 'Super Host', 'earned': false},
      {'id': 'b6', 'emoji': '🎯', 'label': 'Streak 30', 'earned': false},
    ],
    'interests': ['Board Games', 'Hiking', 'Coffee', 'Photography', 'Music'],
  };

  // ── Saved Activities ─────────────────────────────────────────────────────────
  static List<Map<String, dynamic>> get savedActivities =>
      activities.where((a) => a['isSaved'] == true).toList();

  // ── Categories ───────────────────────────────────────────────────────────────
  static List<Map<String, dynamic>> get categories => [
    {'label': 'Board Games', 'emoji': '🎲', 'color': AppTheme.boardGames},
    {'label': 'Hiking', 'emoji': '🥾', 'color': AppTheme.hiking},
    {'label': 'Coffee', 'emoji': '☕', 'color': AppTheme.coffee},
    {'label': 'Sports', 'emoji': '🏀', 'color': AppTheme.sports},
    {'label': 'Arts', 'emoji': '🎨', 'color': AppTheme.arts},
    {'label': 'Social', 'emoji': '🗣️', 'color': AppTheme.social},
    {'label': 'Music', 'emoji': '🎵', 'color': const Color(0xFF7C3AED)},
    {'label': 'Food', 'emoji': '🍜', 'color': const Color(0xFFB45309)},
    {'label': 'Yoga', 'emoji': '🧘', 'color': const Color(0xFF065F46)},
    {'label': 'Photography', 'emoji': '📸', 'color': const Color(0xFF1D4ED8)},
  ];
}
