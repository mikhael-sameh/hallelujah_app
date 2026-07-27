
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../cubit/quizzes_cubit.dart';
import '../cubit/quizzes_state.dart';
import '../../domain/entities/quiz_entity.dart';

class LearnerQuizzesPage extends StatefulWidget {
  const LearnerQuizzesPage({super.key});

  @override
  State<LearnerQuizzesPage> createState() => _LearnerQuizzesPageState();
}

class _LearnerQuizzesPageState extends State<LearnerQuizzesPage> {
  @override
  void initState() {
    super.initState();
    context.read<QuizzesCubit>().fetchQuizzes();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primaryDark,
          onRefresh: () async {
            context.read<QuizzesCubit>().fetchQuizzes(forceRefresh: true);
          },
          child: CustomScrollView(
            slivers: [
              // ─── Header ─────────────────────────────────
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quizzes',
                        style: textTheme.headlineLarge?.copyWith(
                            fontWeight: FontWeight.w800,color: AppColors.primaryDark
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'What is your grade',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.neutral,
                        ),
                      ),
                    ],
                  ),
                ),
              ),


              // ─── Content ────────────────────────────────
              BlocBuilder<QuizzesCubit, QuizzesState>(
                builder: (context, state) {
                  return state.when(
                    initial: () =>
                        const SliverFillRemaining(child: SizedBox.shrink()),
                    loading: () => const SliverFillRemaining(
                      child: Center(
                          child: CircularProgressIndicator(
                              color: AppColors.primaryDark)),
                    ),
                    error: (failure) => SliverFillRemaining(
                      child: Center(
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
                                  .read<QuizzesCubit>()
                                  .fetchQuizzes(forceRefresh: true),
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
                          child: Center(child: Text('No quizzes available.')),
                        );
                      }

                      return SliverPadding(
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
                        sliver: SliverList(
                          delegate: SliverChildListDelegate([
                            const SizedBox(height: 20),

                            // Quiz cards
                            ...quizzes.map((quiz) => Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: _QuizCard(quiz: quiz),
                                )),
                          ]),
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



// ─── Quiz Card ────────────────────────────────────────────────
class _QuizCard extends StatelessWidget {
  final QuizEntity quiz;
  const _QuizCard({required this.quiz});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          context.push('/learner/quizzes/active/${quiz.id}', extra: quiz);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Placeholder image area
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
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppColors.primaryDark.withValues(alpha: 0.85),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star,
                                color: AppColors.white, size: 14),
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
                  Text(
                    quiz.title,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Bottom row
                  Row(
                    children: [
                      const Icon(Icons.quiz,
                          size: 18, color: AppColors.neutral),
                      const SizedBox(width: 4),
                      Text(
                        '20 Qs',
                        style: textTheme.labelSmall
                            ?.copyWith(color: AppColors.neutral),
                      ),
                      const SizedBox(width: 16),
                      const Icon(Icons.schedule,
                          size: 18, color: AppColors.neutral),
                      const SizedBox(width: 4),
                      Text(
                        '15 min',
                        style: textTheme.labelSmall
                            ?.copyWith(color: AppColors.neutral),
                      ),
                      const Spacer(),
                      ElevatedButton(
                        onPressed: () {
                          context.push(
                            '/learner/quizzes/active/${quiz.id}',
                            extra: quiz,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(100, 40),
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                        ),
                        child: const Text('Start Quiz'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
