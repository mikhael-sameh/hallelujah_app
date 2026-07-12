import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/hallelujah_top_bar.dart';
import '../cubit/learner_management_cubit.dart';
import '../cubit/learner_management_state.dart';
import '../../domain/entities/teacher_learner_entity.dart';

class TeacherLearnersPage extends StatefulWidget {
  const TeacherLearnersPage({super.key});

  @override
  State<TeacherLearnersPage> createState() => _TeacherLearnersPageState();
}

class _TeacherLearnersPageState extends State<TeacherLearnersPage> {
  @override
  void initState() {
    super.initState();
    context.read<LearnerManagementCubit>().fetchLearners();
  }

  void _showAwardPointsDialog(TeacherLearnerEntity learner) {
    final pointsController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Award Points to ${learner.username}'),
        content: TextField(
          controller: pointsController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Points to award'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final points = int.tryParse(pointsController.text) ?? 0;
              if (points > 0) {
                context.read<LearnerManagementCubit>().awardPoints(learner.id, points);
              }
              Navigator.pop(ctx);
            },
            child: const Text('Award'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primaryDark,
          onRefresh: () async {
            context.read<LearnerManagementCubit>().fetchLearners();
          },
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: const HallelujahTopBar(title: 'My Church Learners'),
                ),
              ),
              BlocBuilder<LearnerManagementCubit, LearnerManagementState>(
                builder: (context, state) {
                  return state.when(
                    initial: () => const SliverFillRemaining(child: SizedBox.shrink()),
                    loading: () => const SliverFillRemaining(
                      child: Center(child: CircularProgressIndicator(color: AppColors.primaryDark)),
                    ),
                    error: (failure) => SliverFillRemaining(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.error_outline, size: 48, color: AppColors.error),
                            const SizedBox(height: 16),
                            Text(failure.message),
                            const SizedBox(height: 16),
                            OutlinedButton.icon(
                              onPressed: () => context.read<LearnerManagementCubit>().fetchLearners(),
                              icon: const Icon(Icons.refresh),
                              label: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    loaded: (learners) {
                      if (learners.isEmpty) {
                        return const SliverFillRemaining(
                          child: Center(child: Text('No learners found in your church.')),
                        );
                      }
                      return SliverPadding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                        sliver: SliverList.separated(
                          itemCount: learners.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 8),
                          itemBuilder: (context, index) {
                            final learner = learners[index];
                            return Card(
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                                side: BorderSide(color: AppColors.outlineVariant.withValues(alpha: 0.5)),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(color: AppColors.primary, width: 2),
                                      ),
                                      padding: const EdgeInsets.all(2),
                                      child: CircleAvatar(
                                        radius: 26,
                                        backgroundColor: AppColors.surfaceContainerLow,
                                        backgroundImage: learner.profileImageUrl != null
                                            ? NetworkImage(learner.profileImageUrl!)
                                            : null,
                                        child: learner.profileImageUrl == null
                                            ? const Icon(Icons.person, color: AppColors.neutral)
                                            : null,
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            learner.username,
                                            style: textTheme.titleMedium?.copyWith(
                                              fontWeight: FontWeight.w800,
                                              color: AppColors.onSurface,
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Row(
                                            children: [
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                decoration: BoxDecoration(
                                                  color: AppColors.primaryContainer.withValues(alpha: 0.3),
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                                child: Row(
                                                  children: [
                                                    const Icon(Icons.stars, size: 14, color: AppColors.primaryDark),
                                                    const SizedBox(width: 4),
                                                    Text(
                                                      '${learner.totalPoints} pts',
                                                      style: textTheme.labelSmall?.copyWith(color: AppColors.primaryDark, fontWeight: FontWeight.bold),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                decoration: BoxDecoration(
                                                  color: AppColors.tertiaryContainer.withValues(alpha: 0.3),
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                                child: Row(
                                                  children: [
                                                    const Icon(Icons.local_fire_department, size: 14, color: AppColors.tertiary),
                                                    const SizedBox(width: 4),
                                                    Text(
                                                      '${learner.currentStreak} days',
                                                      style: textTheme.labelSmall?.copyWith(color: AppColors.tertiary, fontWeight: FontWeight.bold),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    OutlinedButton.icon(
                                      onPressed: () => _showAwardPointsDialog(learner),
                                      icon: const Icon(Icons.add_circle, size: 18),
                                      label: const Text('Award'),
                                      style: OutlinedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                        minimumSize: const Size(0, 36),
                                        side: const BorderSide(color: AppColors.primary),
                                        foregroundColor: AppColors.primary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
