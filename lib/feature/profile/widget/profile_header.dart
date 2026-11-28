import 'package:flutter/material.dart';
import 'package:confect_app/feature/profile/domain/profile_model.dart';
import 'package:confect_app/feature/profile/widget/profile_stats_row.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.profile,
    required this.postCount,
  });

  final ProfileModel profile;
  final int postCount;

  @override
  Widget build(BuildContext context) {
    final initials = profile.name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .take(2)
        .map((part) => part[0].toUpperCase())
        .join();
    return Column(
      children: [
        Row(
          children: [
            Container(
              width: 66,
              height: 66,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white24),
              ),
              child: CircleAvatar(
                backgroundColor: const Color(0xFF29242F),
                backgroundImage: profile.avatarUrl.isEmpty
                    ? null
                    : NetworkImage(profile.avatarUrl),
                child: profile.avatarUrl.isEmpty
                    ? initials.isEmpty
                          ? const Icon(Icons.person, color: Colors.white)
                          : Text(
                              initials,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                    : null,
              ),
            ),
            const SizedBox(width: 8),
            ProfileStatsRow(
              followers: profile.followers >= 1000
                  ? '${profile.followers ~/ 1000}k'
                  : '${profile.followers}',
              following: '${profile.following}',
              posts: postCount.toString().padLeft(2, '0'),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profile.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    profile.bio,
                    style: const TextStyle(
                      color: Color(0xFF6E6E73),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                backgroundColor: const Color(0xFF202024),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 9,
                ),
                shape: const StadiumBorder(),
              ),
              child: const Text(
                'Edit',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
