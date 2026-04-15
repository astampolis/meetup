import 'package:flutter/foundation.dart';

import 'mock_data.dart';
import 'models.dart';

class AppState extends ChangeNotifier {
  final List<Activity> _activities = [...sampleActivities];
  final List<Booking> _bookings = [];

  UserProfile currentUser = demoUser;
  MoodTag? selectedMood;
  String search = '';

  List<Activity> get activities {
    final normalized = search.toLowerCase();
    return _activities.where((activity) {
      final moodMatch = selectedMood == null || activity.moodTags.contains(selectedMood);
      final textMatch =
          normalized.isEmpty ||
          activity.title.toLowerCase().contains(normalized) ||
          activity.location.toLowerCase().contains(normalized);
      return moodMatch && textMatch;
    }).toList();
  }

  List<Activity> get upcoming =>
      _activities.where((a) => a.startsAt.isAfter(DateTime.now())).toList()
        ..sort((a, b) => a.startsAt.compareTo(b.startsAt));

  List<Booking> get myBookings => _bookings.where((b) => b.userId == currentUser.id).toList();

  void setMood(MoodTag? mood) {
    selectedMood = mood;
    notifyListeners();
  }

  void setSearch(String value) {
    search = value;
    notifyListeners();
  }

  void addActivity(Activity activity) {
    _activities.insert(0, activity);
    notifyListeners();
  }

  Booking bookActivity(Activity activity) {
    final commission = activity.price * 0.12;
    final booking = Booking(
      id: 'b${_bookings.length + 1}',
      activityId: activity.id,
      userId: currentUser.id,
      status: activity.instantJoin ? BookingStatus.confirmed : BookingStatus.pending,
      total: activity.price + commission + activity.deposit,
      platformFee: commission,
      createdAt: DateTime.now(),
      qrCode: 'QR-${activity.id}-${currentUser.id}',
    );
    _bookings.add(booking);
    notifyListeners();
    return booking;
  }

  List<AiSuggestion> aiSuggestions() {
    return [
      const AiSuggestion(
        title: "You're free tonight: 3-person coffee walk group",
        reason: 'Matches chill mood, short transit, and your Friday pattern.',
        confidence: 0.93,
        autoCreate: true,
      ),
      const AiSuggestion(
        title: 'Language exchange micro-circle',
        reason: 'You and 4 nearby users share Spanish + startup interests.',
        confidence: 0.87,
      ),
      const AiSuggestion(
        title: 'Re-match with last week\'s board game table',
        reason: 'High mutual ratings and aligned availability at 7:30 PM.',
        confidence: 0.8,
      ),
    ];
  }
}
