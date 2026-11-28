import 'package:flutter/material.dart';
import 'package:confect_app/feature/auth/data/mock_auth_repository.dart';
import 'package:confect_app/feature/auth/domain/user_model.dart';

class FeedHeader extends StatelessWidget {
  const FeedHeader({super.key, required this.onProfileTap});

  final VoidCallback onProfileTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ValueListenableBuilder<UserModel?>(
              valueListenable: MockAuthRepository.currentUserNotifier,
              builder: (context, user, _) {
                final signedInUser = user ?? MockAuthRepository.currentUser;
                final isDark = Theme.of(context).brightness == Brightness.dark;
                return InkWell(
                  onTap: onProfileTap,
                  customBorder: const CircleBorder(),
                  child: Container(
                    width: 44,
                    height: 44,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF242426)
                          : const Color(0xFFEDEDED),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isDark
                            ? const Color(0xFF3A3A3D)
                            : const Color(0xFFD6D6D6),
                      ),
                    ),
                    child: Text(
                      _initials(signedInUser?.fullName ?? ''),
                      style: TextStyle(
                        color: isDark
                            ? const Color(0xFFF4F4F5)
                            : const Color(0xFF303036),
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        letterSpacing: .3,
                      ),
                    ),
                  ),
                );
              },
            ),
            const Spacer(),
            Stack(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.notifications_none_rounded,
                    color: Colors.white,
                    size: 26,
                  ),
                ),
                Positioned(
                  right: 9,
                  top: 8,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Color(0xFFEF4444),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text(
          'Explore',
          style: TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  String _initials(String fullName) {
    final nameParts = fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (nameParts.isEmpty) return '';
    if (nameParts.length == 1) return nameParts.first[0].toUpperCase();
    return '${nameParts.first[0]}${nameParts.last[0]}'.toUpperCase();
  }
}
