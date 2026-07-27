import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/hallelujah_top_bar.dart';
import '../cubit/lessons_cubit.dart';
import '../cubit/lessons_state.dart';
import '../cubit/profile_cubit.dart';
import '../cubit/profile_state.dart';
import '../../domain/entities/lesson_entity.dart';

class LearnerHomePage extends StatefulWidget {
  const LearnerHomePage({super.key});

  @override
  State<LearnerHomePage> createState() => _LearnerHomePageState();
}

class _LearnerHomePageState extends State<LearnerHomePage> {
  @override
  void initState() {
    super.initState();
    context.read<LessonsCubit>().fetchLessons();
    context.read<ProfileCubit>().fetchProfile();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primaryDark,
          onRefresh: () async {
            context.read<LessonsCubit>().fetchLessons(forceRefresh: true);
            context.read<ProfileCubit>().fetchProfile(forceRefresh: true);
          },
          child: CustomScrollView(
            slivers: [
              // ─── Top bar ─────────────────────────────────
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: Row(
                    children: [
                      BlocBuilder<ProfileCubit, ProfileState>(
                        builder: (context, state) {
                          final avatarUrl = state.maybeWhen(
                            loaded: (p) => p.imageUrl,
                            orElse: () => null,
                          );
                          final firstName = state.maybeWhen(
                            loaded: (p) => p.username,
                            orElse: () => '',
                          );
                          return HallelujahTopBar(
                            title: firstName,
                            avatarUrl: avatarUrl,
                          );
                        },
                      ),
                      const Spacer(),
                      // Stars badge
                      BlocBuilder<ProfileCubit, ProfileState>(
                        builder: (context, state) {
                          final points = state.maybeWhen(
                            loaded: (p) => p.points,
                            orElse: () => 0,
                          );
                          return Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: AppColors.primaryDark, width: 1.5),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.stars,
                                    color: AppColors.primary, size: 18),
                                const SizedBox(width: 4),
                                Text(
                                  '$points',
                                  style: textTheme.labelMedium?.copyWith(
                                    color: AppColors.primaryDark,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),

              // ─── Title ──────────────────────────────────
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                  child: Text(
                    'Hallelujah',
                    style: textTheme.displayMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppColors.onSurface,
                    ),
                  ),
                ),
              ),

              // ─── Search bar ─────────────────────────────
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search lessons, events or quizzes',
                        hintStyle: textTheme.bodyMedium?.copyWith(
                          color: AppColors.neutral,
                        ),
                        prefixIcon: const Icon(Icons.search,
                            color: AppColors.neutral),
                        filled: true,
                        fillColor: AppColors.surfaceContainerLow,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(28),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(28),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(28),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ),
              ),

              // ─── Lessons list ───────────────────────────
              BlocBuilder<LessonsCubit, LessonsState>(
                builder: (context, state) {
                  return state.when(
                    initial: () => const SliverFillRemaining(
                      child: SizedBox.shrink(),
                    ),
                    loading: () => const SliverFillRemaining(
                      child: Center(child: CircularProgressIndicator(
                        color: AppColors.primaryDark,
                      )),
                    ),
                    error: (failure) => SliverFillRemaining(
                      child: _ErrorView(
                        message: failure.message,
                        onRetry: () => context
                            .read<LessonsCubit>()
                            .fetchLessons(forceRefresh: true),
                      ),
                    ),
                    loaded: (lessons) {
                      if (lessons.isEmpty) {
                        return const SliverFillRemaining(
                          child: Center(
                            child: Text('No lessons available.'),
                          ),
                        );
                      }
                      return SliverPadding(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                        sliver: SliverList.separated(
                          itemCount: lessons.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 4),
                          itemBuilder: (context, index) =>
                              _LessonCard(lesson: lessons[index]),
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

// ─── Lesson Card ──────────────────────────────────────────────
class _LessonCard extends StatelessWidget {
  final LessonEntity lesson;
  const _LessonCard({required this.lesson});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          context.push('/learner/lesson/${lesson.id}', extra: lesson);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover image
            if (lesson.imageUrl != null)
              CachedNetworkImage(
                imageUrl: lesson.imageUrl!,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  height: 180,
                  color: AppColors.surfaceContainerLow,
                  child: const Center(
                    child: Icon(Icons.image, size: 40, color: AppColors.neutral),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  height: 180,
                  color: AppColors.surfaceContainerLow,
                  child: const Center(
                    child: Icon(Icons.broken_image, size: 40, color: AppColors.neutral),
                  ),
                ),
              )
            else
              Container(
                height: 180,
                width: double.infinity,
                color: AppColors.surfaceContainerLow,
                child: const Center(
                  child: Icon(Icons.book, size: 48, color: AppColors.neutral),
                ),
              ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Duration badge
                  Row(
                    children: [
                      Icon(Icons.timer_outlined , color: AppColors.primaryDark,size:18,),
                      SizedBox(width: 4,),
                      Text(
                        '30 min',
                        style: textTheme.labelSmall?.copyWith(
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  // Title
                  Text(
                    lesson.title,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (lesson.description != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      lesson.description!,
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.neutral,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Error view ───────────────────────────────────────────────
class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: AppColors.error),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
