import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/quiz_entity.dart';
import '../../domain/entities/quiz_question_entity.dart';
import '../cubit/active_quiz_cubit.dart';
import '../cubit/active_quiz_state.dart';

class ActiveQuizPage extends StatefulWidget {
  final QuizEntity quiz;

  const ActiveQuizPage({super.key, required this.quiz});

  @override
  State<ActiveQuizPage> createState() => _ActiveQuizPageState();
}

class _ActiveQuizPageState extends State<ActiveQuizPage> {
  @override
  void initState() {
    super.initState();
    context.read<ActiveQuizCubit>().loadQuiz(widget.quiz);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4FCF0), // surface from design
      body: BlocConsumer<ActiveQuizCubit, ActiveQuizState>(
        listener: (context, state) {
          if (state is ActiveQuizSubmitted) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (context.mounted) {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                    builder: (_) => _QuizResultView(
                      answeredCount: state.answeredCount,
                      totalQuestions: state.totalQuestions,
                    ),
                  ),
                );
              }
            });
          }
        },
        builder: (context, state) {
          if (state is ActiveQuizLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primaryDark),
            );
          }

          if (state is ActiveQuizSubmitting) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: AppColors.primaryDark),
                  SizedBox(height: 16),
                  Text('Submitting your answers...'),
                ],
              ),
            );
          }

          if (state is ActiveQuizError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 48,
                      color: AppColors.error,
                    ),
                    const SizedBox(height: 16),
                    Text(state.failure.message, textAlign: TextAlign.center),
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Go Back'),
                    ),
                  ],
                ),
              ),
            );
          }

          if (state is ActiveQuizLoaded) {
            return _QuizBody(state: state);
          }

          return Center(
            child: Text(
              'Unhandled state: ${state.runtimeType}',
              style: const TextStyle(color: Colors.red, fontSize: 18),
            ),
          );
        },
      ),
    );
  }
}

// ─── Quiz Body (Loaded State) ─────────────────────────────────
class _QuizBody extends StatelessWidget {
  final ActiveQuizLoaded state;

  const _QuizBody({required this.state});

  @override
  Widget build(BuildContext context) {
    final question = state.currentQuestion;
    final selectedAnswer = state.answers[question.id];

    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            // ── Header Row: Close button + Timer pill ────
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        size: 26,
                        color: AppColors.primaryDark,
                      ),
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                    _TimerPill(
                      formattedTime: state.formattedTime,
                      isCritical: state.isTimeCritical,
                    ),
                    const SizedBox(width: 48), // Balance close button spacing
                  ],
                ),
              ],
            ),
            // ── Progress tracker ───────────────────────
            Column(
              children: [
                const SizedBox(height: 20),
            _ProgressTracker(
              currentIndex: state.currentIndex,
              totalQuestions: state.totalQuestions,
              progressFraction: state.progressFraction,
            ),
            const SizedBox(height: 28),
              ],
            ),


            // ── Scrollable question area ──────────────────
            Column(
              children: [
                _QuestionCard(
                  question: question,
                  selectedAnswer: selectedAnswer,
                  onAnswerSelected: (answer) {
                    context.read<ActiveQuizCubit>().selectAnswer(
                      question.id,
                      answer,
                    );
                  },
                ),
                const SizedBox(height: 28),

                // ── Navigation buttons ─────────────────────
                _NavigationButtons(
                  isFirst: state.isFirstQuestion,
                  isLast: state.isLastQuestion,
                  onPrevious: () =>
                      context.read<ActiveQuizCubit>().previousQuestion(),
                  onNext: () =>
                      context.read<ActiveQuizCubit>().nextQuestion(),
                  onSubmit: () => _confirmSubmit(context),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _confirmSubmit(BuildContext context) {
    final unanswered = state.totalQuestions - state.answers.length;
    if (unanswered > 0) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Submit Quiz?'),
          content: Text(
            'You have $unanswered unanswered question${unanswered > 1 ? 's' : ''}. '
            'Submit anyway?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Review'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  context.read<ActiveQuizCubit>().submitQuiz();
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryDark,
                foregroundColor: Colors.white,
              ),
              child: const Text('Submit'),
            ),
          ],
        ),
      );
    } else {
      context.read<ActiveQuizCubit>().submitQuiz();
    }
  }

  void _openQuestionMap(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _QuestionMapSheet(
        state: state,
        onQuestionTap: (index) {
          Navigator.of(context).pop();
          WidgetsBinding.instance.addPostFrameCallback((_) {
            context.read<ActiveQuizCubit>().goToQuestion(index);
          });
        },
      ),
    );
  }
}

// ─── Timer Pill ───────────────────────────────────────────────
class _TimerPill extends StatelessWidget {
  final String formattedTime;
  final bool isCritical;

  const _TimerPill({required this.formattedTime, required this.isCritical});

  @override
  Widget build(BuildContext context) {
    final bgColor = isCritical
        ? AppColors.errorContainer
        : AppColors.secondaryContainer;
    final textColor = isCritical
        ? AppColors.onErrorContainer
        : AppColors.onSecondaryContainer;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(50),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDark.withValues(alpha: 0.15),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.timer_outlined, size: 20, color: textColor),
          const SizedBox(width: 8),
          Text(
            formattedTime,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: textColor,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Progress Tracker ─────────────────────────────────────────
class _ProgressTracker extends StatelessWidget {
  final int currentIndex;
  final int totalQuestions;
  final double progressFraction;

  const _ProgressTracker({
    required this.currentIndex,
    required this.totalQuestions,
    required this.progressFraction,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Question ${currentIndex + 1} of $totalQuestions',
          style: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.primaryDark,
          ),
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: LinearProgressIndicator(
            value: progressFraction,
            minHeight: 10,
            backgroundColor: AppColors.surfaceContainerHigh,
            valueColor: const AlwaysStoppedAnimation<Color>(
              AppColors.primaryDark,
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Question Card ────────────────────────────────────────────
class _QuestionCard extends StatelessWidget {
  final QuizQuestionEntity question;
  final String? selectedAnswer;
  final ValueChanged<String> onAnswerSelected;

  const _QuestionCard({
    required this.question,
    this.selectedAnswer,
    required this.onAnswerSelected,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF4FCF0).withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Question text
          Text(
            question.text,
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.onSurface,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 24),

          // Answer options
          ...question.options.map((option) {
            final isSelected = selectedAnswer == option;

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _OptionTile(
                text: option,
                isSelected: isSelected,
                onTap: () => onAnswerSelected(option),
              ),
            );
          }),
        ],
      ),
    );
  }
}

// ─── Option Tile ──────────────────────────────────────────────
class _OptionTile extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const _OptionTile({
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? AppColors.primaryDark
                : AppColors.outlineVariant,
            width: isSelected ? 2 : 1,
          ),
          color: isSelected
              ? AppColors.surfaceContainerLow
              : Colors.transparent,
        ),
        child: Row(
          children: [
            // Radio indicator
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? AppColors.primaryDark
                      : AppColors.outlineVariant,
                  width: 2,
                ),
                color: isSelected ? AppColors.primaryDark : Colors.transparent,
              ),
              child: isSelected
                  ? const Center(
                      child: CircleAvatar(
                        radius: 5,
                        backgroundColor: Colors.white,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 16),

            // Option text
            Expanded(
              child: Text(
                text,
                style: textTheme.bodyLarge?.copyWith(
                  color: isSelected
                      ? AppColors.primaryDark
                      : AppColors.onSurfaceVariant,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Navigation Buttons ───────────────────────────────────────
class _NavigationButtons extends StatelessWidget {
  final bool isFirst;
  final bool isLast;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onSubmit;

  const _NavigationButtons({
    required this.isFirst,
    required this.isLast,
    required this.onPrevious,
    required this.onNext,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Previous button
        if (!isFirst)
          OutlinedButton.icon(
            onPressed: onPrevious,
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primaryDark,
              side: const BorderSide(color: AppColors.primaryDark),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.arrow_back, size: 20),
            label: const Text(
              'Previous',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          )
        else
          const SizedBox(width: 120),

        // Next / Submit button
        ElevatedButton.icon(
          onPressed: isLast ? onSubmit : onNext,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryDark,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 4,
            shadowColor: AppColors.primaryDark.withValues(alpha: 0.3),
          ),
          label: Text(
            isLast ? 'Submit' : 'Next',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          icon: Icon(isLast ? Icons.check : Icons.arrow_forward, size: 20),
        ),
      ],
    );
  }
}

// ─── Sidebar Toggle ───────────────────────────────────────────
class _SidebarToggle extends StatelessWidget {
  final VoidCallback onTap;

  const _SidebarToggle({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 10, 6, 10),
        decoration: BoxDecoration(
          color: AppColors.secondaryContainer,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(50),
            bottomLeft: Radius.circular(50),
          ),
          border: Border.all(color: AppColors.outlineVariant),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(-2, 0),
            ),
          ],
        ),
        child: Icon(
          Icons.grid_view_rounded,
          color: AppColors.onSecondaryContainer,
          size: 22,
        ),
      ),
    );
  }
}

// ─── Question Map Bottom Sheet ────────────────────────────────
class _QuestionMapSheet extends StatelessWidget {
  final ActiveQuizLoaded state;
  final ValueChanged<int> onQuestionTap;

  const _QuestionMapSheet({required this.state, required this.onQuestionTap});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Color(0xFFF4FCF0),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: AppColors.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Title
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Question Map',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryDark,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(
                    Icons.close,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Grid of question buttons
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: state.totalQuestions,
              itemBuilder: (context, index) {
                final isCurrent = index == state.currentIndex;
                final isAnswered = state.isAnswered(index);

                Color bgColor;
                Color textColor;
                Color borderColor;
                double borderWidth;

                if (isCurrent) {
                  bgColor = AppColors.primaryDark;
                  textColor = Colors.white;
                  borderColor = AppColors.primaryDark;
                  borderWidth = 2;
                } else if (isAnswered) {
                  bgColor = AppColors.secondaryContainer;
                  textColor = AppColors.onSecondaryContainer;
                  borderColor = AppColors.primaryDark;
                  borderWidth = 2;
                } else {
                  bgColor = Colors.transparent;
                  textColor = AppColors.onSurfaceVariant;
                  borderColor = AppColors.outline;
                  borderWidth = 1;
                }

                return GestureDetector(
                  onTap: () => onQuestionTap(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: borderColor,
                        width: borderWidth,
                      ),
                      boxShadow: isCurrent
                          ? [
                              BoxShadow(
                                color: AppColors.primaryDark.withValues(
                                  alpha: 0.3,
                                ),
                                blurRadius: 8,
                              ),
                            ]
                          : null,
                    ),
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: textColor,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),

            // Legend
            const Divider(color: AppColors.outlineVariant),
            const SizedBox(height: 12),
            Row(
              children: [
                _LegendDot(
                  color: AppColors.secondaryContainer,
                  borderColor: AppColors.primaryDark,
                  label: 'Answered',
                ),
                const SizedBox(width: 20),
                _LegendDot(
                  color: AppColors.primaryDark,
                  borderColor: AppColors.primaryDark,
                  label: 'Current',
                ),
                const SizedBox(width: 20),
                _LegendDot(
                  color: Colors.transparent,
                  borderColor: AppColors.outline,
                  label: 'Unvisited',
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// ─── Legend Dot ────────────────────────────────────────────────
class _LegendDot extends StatelessWidget {
  final Color color;
  final Color borderColor;
  final String label;

  const _LegendDot({
    required this.color,
    required this.borderColor,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(color: borderColor),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.labelSmall?.copyWith(color: AppColors.outline),
        ),
      ],
    );
  }
}

// ─── Quiz Result View ─────────────────────────────────────────
class _QuizResultView extends StatelessWidget {
  final int answeredCount;
  final int totalQuestions;

  const _QuizResultView({
    required this.answeredCount,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: const Color(0xFFF4FCF0),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Success icon
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.secondaryContainer,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryDark.withValues(alpha: 0.2),
                        blurRadius: 20,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.check_circle,
                    size: 56,
                    color: AppColors.primaryDark,
                  ),
                ),
                const SizedBox(height: 32),

                Text(
                  'Quiz Submitted!',
                  style: textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.primaryDark,
                  ),
                ),
                const SizedBox(height: 12),

                Text(
                  'You answered $answeredCount out of $totalQuestions questions.',
                  textAlign: TextAlign.center,
                  style: textTheme.bodyLarge?.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 40),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryDark,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Back to Quizzes',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
