import 'package:flutter/material.dart';

enum ActivityCategory { boardGames, coffee, walk, sports, social, language, skills }

enum BookingStatus { pending, confirmed, waitlisted, rejected, cancelled }

enum MoodTag { chill, social, focused, adventurous, reflective }

class PersonalityVector {
  const PersonalityVector({
    required this.extroversion,
    required this.openness,
    required this.agreeableness,
    required this.conscientiousness,
  });

  final double extroversion;
  final double openness;
  final double agreeableness;
  final double conscientiousness;
}

class UserProfile {
  const UserProfile({
    required this.id,
    required this.name,
    required this.bio,
    required this.interests,
    required this.personality,
    required this.reliabilityScore,
    required this.rating,
    required this.xp,
    required this.streak,
    required this.badges,
    this.anonymousMode = false,
  });

  final String id;
  final String name;
  final String bio;
  final List<String> interests;
  final PersonalityVector personality;
  final int reliabilityScore;
  final double rating;
  final int xp;
  final int streak;
  final List<String> badges;
  final bool anonymousMode;
}

class Activity {
  const Activity({
    required this.id,
    required this.title,
    required this.category,
    required this.location,
    required this.startsAt,
    required this.price,
    required this.seats,
    required this.bookedSeats,
    required this.hostId,
    required this.moodTags,
    required this.interests,
    required this.languages,
    required this.instantJoin,
    required this.timeLimited,
    required this.description,
    required this.bringAFriendAllowed,
    required this.voiceIntroRequired,
    required this.deposit,
    this.recurringRule,
  });

  final String id;
  final String title;
  final ActivityCategory category;
  final String location;
  final DateTime startsAt;
  final double price;
  final int seats;
  final int bookedSeats;
  final String hostId;
  final List<MoodTag> moodTags;
  final List<String> interests;
  final List<String> languages;
  final bool instantJoin;
  final bool timeLimited;
  final String description;
  final bool bringAFriendAllowed;
  final bool voiceIntroRequired;
  final double deposit;
  final String? recurringRule;

  int get remainingSeats => seats - bookedSeats;

  Color get categoryColor {
    switch (category) {
      case ActivityCategory.boardGames:
        return Colors.purple;
      case ActivityCategory.coffee:
        return Colors.brown;
      case ActivityCategory.walk:
        return Colors.green;
      case ActivityCategory.sports:
        return Colors.orange;
      case ActivityCategory.social:
        return Colors.blue;
      case ActivityCategory.language:
        return Colors.teal;
      case ActivityCategory.skills:
        return Colors.indigo;
    }
  }
}

class Booking {
  const Booking({
    required this.id,
    required this.activityId,
    required this.userId,
    required this.status,
    required this.total,
    required this.platformFee,
    required this.createdAt,
    this.qrCode,
  });

  final String id;
  final String activityId;
  final String userId;
  final BookingStatus status;
  final double total;
  final double platformFee;
  final DateTime createdAt;
  final String? qrCode;
}

class CancellationPolicy {
  const CancellationPolicy({
    required this.freeUntilHours,
    required this.refundRate,
    required this.noShowPenalty,
  });

  final int freeUntilHours;
  final double refundRate;
  final double noShowPenalty;
}

class AiSuggestion {
  const AiSuggestion({
    required this.title,
    required this.reason,
    required this.confidence,
    this.autoCreate = false,
  });

  final String title;
  final String reason;
  final double confidence;
  final bool autoCreate;
}
