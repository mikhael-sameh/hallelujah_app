import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/hallelujah_top_bar.dart';
import '../cubit/admin_ban_management_cubit.dart';
import '../cubit/admin_ban_management_state.dart';

class AdminBansPage extends StatefulWidget {
  const AdminBansPage({super.key});

  @override
  State<AdminBansPage> createState() => _AdminBansPageState();
}

class _AdminBansPageState extends State<AdminBansPage> {
  @override
  void initState() {
    super.initState();
    context.read<AdminBanManagementCubit>().fetchBans();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primaryDark,
          onRefresh: () async {
            context.read<AdminBanManagementCubit>().fetchBans();
          },
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: const HallelujahTopBar(title: 'Active Bans'),
                ),
              ),
              BlocBuilder<AdminBanManagementCubit, AdminBanManagementState>(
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
                              onPressed: () => context.read<AdminBanManagementCubit>().fetchBans(),
                              icon: const Icon(Icons.refresh),
                              label: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    loaded: (bans) {
                      if (bans.isEmpty) {
                        return const SliverFillRemaining(
                          child: Center(child: Text('No active bans found.')),
                        );
                      }
                      return SliverPadding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                        sliver: SliverList.separated(
                          itemCount: bans.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 8),
                          itemBuilder: (context, index) {
                            final ban = bans[index];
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
                                      width: 56,
                                      height: 56,
                                      decoration: BoxDecoration(
                                        color: AppColors.errorContainer.withValues(alpha: 0.5),
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(color: AppColors.error.withValues(alpha: 0.5)),
                                      ),
                                      child: const Icon(Icons.block, color: AppColors.error, size: 28),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            ban.username,
                                            style: textTheme.titleMedium?.copyWith(
                                              fontWeight: FontWeight.w800,
                                              color: AppColors.onSurface,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            children: [
                                              const Icon(Icons.info_outline, size: 14, color: AppColors.neutral),
                                              const SizedBox(width: 4),
                                              Expanded(
                                                child: Text(
                                                  ban.reason,
                                                  style: textTheme.bodySmall?.copyWith(color: AppColors.neutral),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 2),
                                          Row(
                                            children: [
                                              const Icon(Icons.schedule, size: 14, color: AppColors.neutral),
                                              const SizedBox(width: 4),
                                              Expanded(
                                                child: Text(
                                                  'Expires: ${ban.expiresAt}',
                                                  style: textTheme.bodySmall?.copyWith(color: AppColors.neutral),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    OutlinedButton.icon(
                                      onPressed: () {
                                        context.read<AdminBanManagementCubit>().unbanUser(ban.id);
                                      },
                                      icon: const Icon(Icons.undo, size: 18),
                                      label: const Text('Unban'),
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: AppColors.primary,
                                        side: const BorderSide(color: AppColors.primary),
                                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                        minimumSize: const Size(0, 36),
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
