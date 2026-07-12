import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/hallelujah_top_bar.dart';
import '../cubit/quiz_management_cubit.dart';
import '../cubit/quiz_management_state.dart';
import '../../domain/entities/teacher_quiz_entity.dart';

class TeacherQuizzesPage extends StatefulWidget {
  const TeacherQuizzesPage({super.key});

  @override
  State<TeacherQuizzesPage> createState() => _TeacherQuizzesPageState();
}

class _TeacherQuizzesPageState extends State<TeacherQuizzesPage> {
  @override
  void initState() {
    super.initState();
    context.read<QuizManagementCubit>().fetchQuizzes();
  }

  void _showQuizDialog({TeacherQuizEntity? quiz}) {
    final isEditing = quiz != null;
    final titleController = TextEditingController(text: quiz?.title ?? '');
    final descController = TextEditingController(text: quiz?.description ?? '');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(isEditing ? 'Modify Quiz' : 'Create Quiz'),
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
                context.read<QuizManagementCubit>().updateQuiz(
                      quiz.id,
                      titleController.text,
                      descController.text,
                    );
              } else {
                context.read<QuizManagementCubit>().createQuiz(
                      titleController.text,
                      descController.text,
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
            context.read<QuizManagementCubit>().fetchQuizzes();
          },
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: const HallelujahTopBar(title: 'Manage Quizzes'),
                ),
              ),
              BlocBuilder<QuizManagementCubit, QuizManagementState>(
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
                              onPressed: () => context.read<QuizManagementCubit>().fetchQuizzes(),
                              icon: const Icon(Icons.refresh),
                              label: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    loaded: (quizzes) {
                      if (quizzes.isEmpty) {
                        return const SliverFillRemaining(
                          child: Center(child: Text('You have not created any quizzes yet.')),
                        );
                      }
                      return SliverPadding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                        sliver: SliverList.separated(
                          itemCount: quizzes.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final quiz = quizzes[index];
                            return _TeacherQuizCard(
                              quiz: quiz,
                              onModify: () => _showQuizDialog(quiz: quiz),
                              onDelete: () {
                                context.read<QuizManagementCubit>().deleteQuiz(quiz.id);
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
        onPressed: () => _showQuizDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _TeacherQuizCard extends StatelessWidget {
  final TeacherQuizEntity quiz;
  final VoidCallback onModify;
  final VoidCallback onDelete;

  const _TeacherQuizCard({
    required this.quiz,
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
          Container(
            height: 160,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withValues(alpha: 0.15),
                  AppColors.tertiary.withValues(alpha: 0.15),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Stack(
              children: [
                const Center(
                  child: Icon(Icons.quiz, size: 48, color: AppColors.neutral),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.primaryDark.withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star, color: AppColors.white, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          'Featured',
                          style: textTheme.labelSmall?.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        quiz.title,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryDark,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                if (quiz.description != null && quiz.description!.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    quiz.description!,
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
                    const Icon(Icons.quiz, size: 18, color: AppColors.neutral),
                    const SizedBox(width: 4),
                    Text(
                      '${quiz.totalQuestions} Qs',
                      style: textTheme.labelSmall?.copyWith(color: AppColors.neutral),
                    ),
                    const Spacer(),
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
