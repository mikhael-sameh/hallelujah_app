import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Reusable top bar row showing a user avatar + page title.
///
/// Used on Home, Events, Quizzes, and Profile screens.
class HallelujahTopBar extends StatelessWidget {
  final String title;
  final String? avatarUrl;

  const HallelujahTopBar({
    super.key,
    required this.title,
    this.avatarUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: AppColors.secondaryContainer,
          backgroundImage:
              avatarUrl != null ? NetworkImage(avatarUrl!) : null,
          child: avatarUrl == null
              ? const Icon(Icons.person, size: 20, color: AppColors.primaryDark)
              : null,
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w700,
              ),
        ),
      ],
    );
  }
}
