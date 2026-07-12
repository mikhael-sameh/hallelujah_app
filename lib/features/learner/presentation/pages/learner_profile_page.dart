import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../cubit/profile_cubit.dart';
import '../cubit/profile_state.dart';
import '../cubit/church_cubit.dart';
import '../cubit/church_state.dart';
import '../cubit/points_cubit.dart';
import '../cubit/points_state.dart';

class LearnerProfilePage extends StatefulWidget {
  const LearnerProfilePage({super.key});

  @override
  State<LearnerProfilePage> createState() => _LearnerProfilePageState();
}

class _LearnerProfilePageState extends State<LearnerProfilePage> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().fetchProfile();
    context.read<ChurchCubit>().fetchMyChurch();
  }

  void _showJoinChurchDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Join Church'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'Invite Code'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              context.read<ChurchCubit>().joinChurch(controller.text);
              Navigator.pop(ctx);
            },
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(80, 40),
            ),
            child: const Text('Join'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return MultiBlocListener(
      listeners: [
        BlocListener<ChurchCubit, ChurchState>(
          listener: (context, state) {
            state.maybeWhen(
              error: (f) => ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(f.message))),
              joinedSuccess: (c) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text('Joined ${c.name}')));
                context.read<ProfileCubit>().fetchProfile(forceRefresh: true);
              },
              orElse: () {},
            );
          },
        ),
        BlocListener<PointsCubit, PointsState>(
          listener: (context, state) {
            state.maybeWhen(
              error: (f) => ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(f.message))),
              success: () {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Points Claimed!')));
                context.read<ProfileCubit>().fetchProfile(forceRefresh: true);
              },
              orElse: () {},
            );
          },
        ),
      ],
      child: Scaffold(
        body: SafeArea(
          child: BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, profileState) {
              return profileState.when(
                initial: () => const SizedBox.shrink(),
                loading: () => const Center(
                    child: CircularProgressIndicator(
                        color: AppColors.primaryDark)),
                error: (failure) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline,
                          size: 48, color: AppColors.error),
                      const SizedBox(height: 16),
                      Text(failure.message),
                      const SizedBox(height: 16),
                      OutlinedButton.icon(
                        onPressed: () => context
                            .read<ProfileCubit>()
                            .fetchProfile(forceRefresh: true),
                        icon: const Icon(Icons.refresh),
                        label: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
                loaded: (profile) {
                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        // ─── Avatar ───────────────────────
                        const SizedBox(height: 24),
                        Center(
                          child: Stack(
                            children: [
                              Container(
                                width: 110,
                                height: 110,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                child: CircleAvatar(
                                  radius: 52,
                                  backgroundColor: AppColors.surfaceContainerLow,
                                  backgroundImage: profile.imageUrl != null
                                      ? NetworkImage(profile.imageUrl!)
                                      : null,
                                  child: profile.imageUrl == null
                                      ? const Icon(Icons.person,
                                          size: 50, color: AppColors.neutral)
                                      : null,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),

                        // ─── Name & info ──────────────────
                        Text(
                          profile.username,
                          style: textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.primaryContainer.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            profile.role.toUpperCase(),
                            style: textTheme.labelSmall?.copyWith(
                              color: AppColors.primaryDark,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // ─── Edit Profile button ──────────
                        ElevatedButton(
                          onPressed: () {
                            // TODO: Navigate to edit profile
                          },
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(160, 44),
                          ),
                          child: const Text('Edit Profile'),
                        ),
                        const SizedBox(height: 28),

                        // ─── Stats row ────────────────────
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                vertical: 20),
                            decoration: BoxDecoration(
                              color: AppColors.tertiary
                                  .withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              children: [
                                const Icon(Icons.auto_awesome,
                                    color: AppColors.tertiary),
                                const SizedBox(height: 8),
                                Text(
                                  '${profile.points}',
                                  style:
                                      textTheme.headlineMedium?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  'points',
                                  style:
                                      textTheme.labelSmall?.copyWith(
                                    color: AppColors.neutral,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 28),

                        // ─── Settings menu ────────────────
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: AppColors.outlineVariant
                                    .withValues(alpha: 0.5),
                              ),
                            ),
                            child: Column(
                              children: [
                                _SettingsTile(
                                  icon: Icons.settings_outlined,
                                  title: 'Account Settings',
                                  onTap: () {
                                    // TODO
                                  },
                                ),
                                const Divider(height: 1, indent: 56),
                                _SettingsTile(
                                  icon: Icons.notifications_outlined,
                                  title: 'Notifications',
                                  onTap: () {
                                    // TODO
                                  },
                                ),
                                const Divider(height: 1, indent: 56),
                                _SettingsTile(
                                  icon: Icons.shield_outlined,
                                  title: 'Privacy & Security',
                                  onTap: () {
                                    // TODO
                                  },
                                ),
                                const Divider(height: 1, indent: 56),
                                _SettingsTile(
                                  icon: Icons.logout,
                                  title: 'Logout',
                                  isDestructive: true,
                                  showChevron: false,
                                  onTap: () {
                                    context.read<AuthCubit>().logout();
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),

                        // ─── Church section ───────────────
                        const SizedBox(height: 20),
                        BlocBuilder<ChurchCubit, ChurchState>(
                          builder: (context, churchState) {
                            return churchState.maybeWhen(
                              loading: () => const Padding(
                                padding: EdgeInsets.all(16),
                                child: Center(
                                    child: CircularProgressIndicator(
                                        color: AppColors.primaryDark)),
                              ),
                              loaded: (church) => Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20),
                                child: Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: AppColors.outlineVariant
                                          .withValues(alpha: 0.5),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.church,
                                          color: AppColors.primaryDark),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'My Church',
                                              style: textTheme.labelMedium
                                                  ?.copyWith(
                                                color: AppColors.neutral,
                                              ),
                                            ),
                                            Text(
                                              church.name,
                                              style: textTheme.titleMedium
                                                  ?.copyWith(
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              orElse: () => Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20),
                                child: OutlinedButton.icon(
                                  onPressed: () =>
                                      _showJoinChurchDialog(context),
                                  icon: const Icon(Icons.church),
                                  label: const Text('Join a Church'),
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 100),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

// ─── Settings tile ────────────────────────────────────────────
class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isDestructive;
  final bool showChevron;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.isDestructive = false,
    this.showChevron = true,
  });

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? AppColors.error : AppColors.onSurface;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: color,
                      fontWeight:
                          isDestructive ? FontWeight.w700 : FontWeight.w500,
                    ),
              ),
            ),
            if (showChevron)
              Icon(Icons.chevron_right, color: AppColors.neutral, size: 22),
          ],
        ),
      ),
    );
  }
}
