import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/hallelujah_top_bar.dart';
import '../cubit/lesson_management_cubit.dart';
import '../cubit/lesson_management_state.dart';
import '../../domain/entities/teacher_lesson_entity.dart';

class TeacherLessonsPage extends StatefulWidget {
  const TeacherLessonsPage({super.key});

  @override
  State<TeacherLessonsPage> createState() => _TeacherLessonsPageState();
}

class _TeacherLessonsPageState extends State<TeacherLessonsPage> {
  @override
  void initState() {
    super.initState();
    context.read<LessonManagementCubit>().fetchLessons();
  }

  void _showLessonDialog({TeacherLessonEntity? lesson}) {
    final isEditing = lesson != null;
    final titleController = TextEditingController(text: lesson?.title ?? '');
    final descController = TextEditingController(text: lesson?.description ?? '');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(isEditing ? 'Modify Lesson' : 'Create Lesson'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descController,
              decoration: const InputDecoration(labelText: 'Description'),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (isEditing) {
                context.read<LessonManagementCubit>().updateLesson(
                      lesson.id,
                      titleController.text,
                      descController.text,
                      lesson.coverImageUrl,
                    );
              } else {
                context.read<LessonManagementCubit>().createLesson(
                      titleController.text,
                      descController.text,
                      null,
                    );
              }
              Navigator.pop(ctx);
            },
            child: Text(isEditing ? 'Save Changes' : 'Create'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primaryDark,
          onRefresh: () async {
            context.read<LessonManagementCubit>().fetchLessons();
          },
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: const HallelujahTopBar(title: 'Manage Lessons'),
                ),
              ),
              BlocBuilder<LessonManagementCubit, LessonManagementState>(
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
                              onPressed: () => context.read<LessonManagementCubit>().fetchLessons(),
                              icon: const Icon(Icons.refresh),
                              label: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    loaded: (lessons) {
                      if (lessons.isEmpty) {
                        return const SliverFillRemaining(
                          child: Center(child: Text('You have not created any lessons yet.')),
                        );
                      }
                      return SliverPadding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                        sliver: SliverList.separated(
                          itemCount: lessons.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final lesson = lessons[index];
                            return _TeacherLessonCard(
                              lesson: lesson,
                              onModify: () => _showLessonDialog(lesson: lesson),
                              onDelete: () {
                                context.read<LessonManagementCubit>().deleteLesson(lesson.id);
                              },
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
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showLessonDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _TeacherLessonCard extends StatelessWidget {
  final TeacherLessonEntity lesson;
  final VoidCallback onModify;
  final VoidCallback onDelete;

  const _TeacherLessonCard({
    required this.lesson,
    required this.onModify,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cover image
          if (lesson.coverImageUrl != null)
            CachedNetworkImage(
              imageUrl: lesson.coverImageUrl!,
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
                // Title and Watcher count
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        lesson.title,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.primaryContainer.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.visibility, size: 14, color: AppColors.primaryDark),
                          const SizedBox(width: 4),
                          Text(
                            '${lesson.watcherCount}',
                            style: textTheme.labelSmall?.copyWith(color: AppColors.primaryDark),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (lesson.description != null && lesson.description!.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    lesson.description!,
                    style: textTheme.bodySmall?.copyWith(color: AppColors.neutral),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                const SizedBox(height: 16),
                const Divider(height: 1, color: AppColors.outlineVariant),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton.icon(
                      onPressed: onModify,
                      icon: const Icon(Icons.edit, size: 18),
                      label: const Text('Modify'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        minimumSize: const Size(0, 36),
                        side: const BorderSide(color: AppColors.primary),
                        foregroundColor: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton.icon(
                      onPressed: onDelete,
                      icon: const Icon(Icons.delete_outline, size: 18),
                      label: const Text('Delete'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.errorContainer,
                        foregroundColor: AppColors.onErrorContainer,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        minimumSize: const Size(0, 36),
                        elevation: 0,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
