import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../../core/theme/app_colors.dart';
import '../cubit/events_cubit.dart';
import '../cubit/events_state.dart';
import '../../domain/entities/event_entity.dart';

class LearnerEventsPage extends StatefulWidget {
  const LearnerEventsPage({super.key});

  @override
  State<LearnerEventsPage> createState() => _LearnerEventsPageState();
}

class _LearnerEventsPageState extends State<LearnerEventsPage> {
  @override
  void initState() {
    super.initState();
    context.read<EventsCubit>().fetchEvents();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primaryDark,
          onRefresh: () async {
            context.read<EventsCubit>().fetchEvents(forceRefresh: true);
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
                        'Upcoming Events',
                        style: textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.w800,color: AppColors.primaryDark
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Be ready',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.neutral,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ─── Events list ────────────────────────────
              BlocBuilder<EventsCubit, EventsState>(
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
                                  .read<EventsCubit>()
                                  .fetchEvents(forceRefresh: true),
                              icon: const Icon(Icons.refresh),
                              label: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    loaded: (events) {
                      if (events.isEmpty) {
                        return const SliverFillRemaining(
                          child: Center(child: Text('No upcoming events.')),
                        );
                      }
                      return SliverPadding(
                        padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
                        sliver: SliverList.separated(
                          itemCount: events.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 4),
                          itemBuilder: (context, index) {
                            final event = events[index];
                            // First event with a cover image gets a "featured" card
                            return _FeaturedEventCard(event: event);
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

// ─── Featured Event Card (with image) ─────────────────────────
class _FeaturedEventCard extends StatelessWidget {
  final EventEntity event;
  const _FeaturedEventCard({required this.event});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final dateParts = _parseDate(event.dateTime);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cover image with featured badge
          Stack(
            children: [
              CachedNetworkImage(
                imageUrl: event.imageUrl!,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                color: AppColors.primaryDark.withValues(alpha: 0.3),
                colorBlendMode: BlendMode.darken,
                placeholder: (context, url) => Container(
                  height: 180,
                  color: AppColors.surfaceContainerLow,
                ),
                errorWidget: (context, url, error) => Container(
                  height: 180,
                  color: AppColors.surfaceContainerLow,
                  child: const Center(
                    child: Icon(Icons.broken_image, size: 40),
                  ),
                ),
              ),
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primaryDark.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    'FEATURED',
                    style: textTheme.labelSmall?.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Date badge
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.primaryContainer.withValues(alpha: 0.25),
                    shape: BoxShape.circle,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        dateParts['day'] ?? '--',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppColors.primaryDark,
                          height: 1,
                        ),
                      ),
                      Text(
                        dateParts['month'] ?? '',
                        style: textTheme.labelSmall?.copyWith(
                          color: AppColors.primaryDark,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  event.title,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.access_time, size: 16, color: AppColors.neutral),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        '${dateParts['month']} ${dateParts['day']}, ${event.dateTime.year}',
                        style: textTheme.bodySmall
                            ?.copyWith(color: AppColors.neutral),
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

// ─── Helper ───────────────────────────────────────────────────
Map<String, String> _parseDate(DateTime dt) {
  const months = [
    'JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN',
    'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC',
  ];

  return {
    'day': dt.day.toString(),
    'month': months[dt.month - 1],
  };
}
