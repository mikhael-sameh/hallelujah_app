import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/hallelujah_top_bar.dart';
import '../cubit/event_management_cubit.dart';
import '../cubit/event_management_state.dart';
import '../../domain/entities/teacher_event_entity.dart';

class TeacherEventsPage extends StatefulWidget {
  const TeacherEventsPage({super.key});

  @override
  State<TeacherEventsPage> createState() => _TeacherEventsPageState();
}

class _TeacherEventsPageState extends State<TeacherEventsPage> {
  @override
  void initState() {
    super.initState();
    context.read<EventManagementCubit>().fetchEvents();
  }

  void _showEventDialog({TeacherEventEntity? event}) {
    final isEditing = event != null;
    final titleController = TextEditingController(text: event?.title ?? '');
    final descController = TextEditingController(text: event?.description ?? '');
    final dateController = TextEditingController(text: event?.eventDate ?? '');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(isEditing ? 'Modify Event' : 'Create Event'),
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
              maxLines: 2,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: dateController,
              decoration: const InputDecoration(labelText: 'Date (YYYY-MM-DD)'),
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
                context.read<EventManagementCubit>().updateEvent(
                      event.id,
                      titleController.text,
                      descController.text,
                      dateController.text,
                    );
              } else {
                context.read<EventManagementCubit>().createEvent(
                      titleController.text,
                      descController.text,
                      dateController.text,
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
            context.read<EventManagementCubit>().fetchEvents();
          },
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: const HallelujahTopBar(title: 'Manage Events'),
                ),
              ),
              BlocBuilder<EventManagementCubit, EventManagementState>(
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
                              onPressed: () => context.read<EventManagementCubit>().fetchEvents(),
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
                          child: Center(child: Text('No events created yet.')),
                        );
                      }
                      return SliverPadding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                        sliver: SliverList.separated(
                          itemCount: events.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final event = events[index];
                            return _TeacherEventCard(
                              event: event,
                              onModify: () => _showEventDialog(event: event),
                              onDelete: () {
                                context.read<EventManagementCubit>().deleteEvent(event.id);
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
        onPressed: () => _showEventDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _TeacherEventCard extends StatelessWidget {
  final TeacherEventEntity event;
  final VoidCallback onModify;
  final VoidCallback onDelete;

  const _TeacherEventCard({
    required this.event,
    required this.onModify,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final dateParts = _parseDate(event.eventDate);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              if (event.coverImageUrl != null)
                CachedNetworkImage(
                  imageUrl: event.coverImageUrl!,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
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
                )
              else
                Container(
                  height: 180,
                  width: double.infinity,
                  color: AppColors.surfaceContainerLow,
                  child: const Center(
                    child: Icon(Icons.event, size: 48, color: AppColors.neutral),
                  ),
                ),
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primaryDark.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    'EVENT',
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
                Row(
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
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            event.title,
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          if (event.description != null && event.description!.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(
                              event.description!,
                              style: textTheme.bodySmall?.copyWith(color: AppColors.neutral),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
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

Map<String, String> _parseDate(String dateStr) {
  const months = [
    'JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN',
    'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC',
  ];
  try {
    final dt = DateTime.parse(dateStr);
    return {
      'day': dt.day.toString(),
      'month': months[dt.month - 1],
    };
  } catch (_) {
    final parts = dateStr.split(RegExp(r'[\s\-/]'));
    if (parts.length >= 2) {
      return {'day': parts.last, 'month': parts.first.substring(0, 3).toUpperCase()};
    }
    return {'day': '--', 'month': ''};
  }
}
