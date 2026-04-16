import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_image_widget.dart';

class ActivityReviewsWidget extends StatelessWidget {
  const ActivityReviewsWidget({super.key});

  static final List<Map<String, dynamic>> _reviewMaps = [
    {
      'id': 'r1',
      'authorName': 'Carlos Mendez',
      'authorAvatar':
          'https://img.rocket.new/generatedImages/rocket_gen_img_16e9fec76-1763300265954.png',
      'authorAvatarSemantics': 'Latino man with short dark hair and warm smile',
      'rating': 5,
      'date': 'Apr 11, 2026',
      'text':
          'Priya is an amazing host! Great game selection, super welcoming atmosphere. Already booked next week.',
      'attended': true,
    },
    {
      'id': 'r2',
      'authorName': 'Yuki Tanaka',
      'authorAvatar':
          'https://images.pixabay.com/photo/2017/11/02/14/26/model-2911330_1280.jpg',
      'authorAvatarSemantics':
          'Japanese woman with short black hair in casual setting',
      'rating': 5,
      'date': 'Apr 4, 2026',
      'text':
          'Went solo and felt completely at ease within 10 minutes. The icebreaker questions really work — met 3 new people I\'m still texting.',
      'attended': true,
    },
    {
      'id': 'r3',
      'authorName': 'Marcus Chen',
      'authorAvatar':
          'https://img.rocket.new/generatedImages/rocket_gen_img_183fc715d-1763301362797.png',
      'authorAvatarSemantics':
          'Asian man with glasses in professional attire smiling',
      'rating': 4,
      'date': 'Mar 28, 2026',
      'text':
          'Really good vibes and the coffee at Café Tempo is excellent. Could start on time — we waited 15 min for latecomers.',
      'attended': true,
    },
    {
      'id': 'r4',
      'authorName': 'Amara Okafor',
      'authorAvatar':
          'https://img.rocket.new/generatedImages/rocket_gen_img_151d5cedf-1768562812874.png',
      'authorAvatarSemantics':
          'African woman with natural hair smiling outdoors',
      'rating': 5,
      'date': 'Mar 21, 2026',
      'text':
          'This is my third time coming and it only gets better. The group is so diverse and welcoming. 10/10 recommend.',
      'attended': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: _reviewMaps.map((review) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _ReviewCard(review: review),
        );
      }).toList(),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final Map<String, dynamic> review;

  const _ReviewCard({required this.review});

  @override
  Widget build(BuildContext context) {
    final rating = review['rating'] as int;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipOval(
                child: CustomImageWidget(
                  imageUrl: review['authorAvatar'] as String,
                  width: 36,
                  height: 36,
                  fit: BoxFit.cover,
                  semanticLabel: review['authorAvatarSemantics'] as String,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review['authorName'] as String,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.secondary,
                      ),
                    ),
                    Row(
                      children: [
                        ...List.generate(
                          5,
                          (i) => Icon(
                            i < rating
                                ? Icons.star_rounded
                                : Icons.star_outline_rounded,
                            size: 12,
                            color: AppTheme.xpGold,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          review['date'] as String,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11,
                            color: AppTheme.muted,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (review['attended'] == true)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.successSurface,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_circle_rounded,
                        size: 10,
                        color: AppTheme.success,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        'Attended',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.success,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            review['text'] as String,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13,
              color: AppTheme.secondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
