import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/hallelujah_top_bar.dart';
import '../cubit/admin_user_management_cubit.dart';
import '../cubit/admin_user_management_state.dart';

class AdminUsersPage extends StatefulWidget {
  const AdminUsersPage({super.key});

  @override
  State<AdminUsersPage> createState() => _AdminUsersPageState();
}

class _AdminUsersPageState extends State<AdminUsersPage> {
  @override
  void initState() {
    super.initState();
    context.read<AdminUserManagementCubit>().fetchUsers();
  }

  void _showRoleDialog(BuildContext context, int userId, String currentRole) {
    final roles = ['learner', 'teacher', 'admin'];
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Assign Role'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: roles
              .map((r) => ListTile(
                    title: Text(r.toUpperCase()),
                    leading: Radio<String>(
                      value: r,
                      // ignore: deprecated_member_use
                      groupValue: currentRole,
                      // ignore: deprecated_member_use
                      onChanged: (val) {
                        if (val != null) {
                          context.read<AdminUserManagementCubit>().assignRole(userId, val);
                          Navigator.pop(ctx);
                        }
                      },
                    ),
                  ))
              .toList(),
        ),
      ),
    );
  }

  void _showBanDialog(BuildContext context, int userId) {
    final reasonController = TextEditingController();
    final durationController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Ban User'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: reasonController,
              decoration: const InputDecoration(labelText: 'Reason for ban'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: durationController,
              decoration: const InputDecoration(labelText: 'Duration (e.g., 7 days)'),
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
              context.read<AdminUserManagementCubit>().banUser(
                    userId,
                    reasonController.text,
                    durationController.text,
                  );
              Navigator.pop(ctx);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.errorContainer,
              foregroundColor: AppColors.onErrorContainer,
            ),
            child: const Text('Confirm Ban'),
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
            context.read<AdminUserManagementCubit>().fetchUsers();
          },
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: const HallelujahTopBar(title: 'Manage Users'),
                ),
              ),
              BlocBuilder<AdminUserManagementCubit, AdminUserManagementState>(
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
                              onPressed: () => context.read<AdminUserManagementCubit>().fetchUsers(),
                              icon: const Icon(Icons.refresh),
                              label: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    loaded: (users) {
                      if (users.isEmpty) {
                        return const SliverFillRemaining(
                          child: Center(child: Text('No users found on the platform.')),
                        );
                      }
                      return SliverPadding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                        sliver: SliverList.separated(
                          itemCount: users.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 8),
                          itemBuilder: (context, index) {
                            final user = users[index];
                            return Card(
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                                side: BorderSide(color: AppColors.outlineVariant.withValues(alpha: 0.5)),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            border: Border.all(color: AppColors.primary, width: 2),
                                          ),
                                          padding: const EdgeInsets.all(2),
                                          child: CircleAvatar(
                                            radius: 22,
                                            backgroundColor: AppColors.surfaceContainerLow,
                                            child: Text(
                                              user.username[0].toUpperCase(),
                                              style: textTheme.titleMedium?.copyWith(
                                                color: AppColors.primary,
                                                fontWeight: FontWeight.w800,
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 16),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                user.username,
                                                style: textTheme.titleMedium?.copyWith(
                                                  fontWeight: FontWeight.w800,
                                                  color: AppColors.onSurface,
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                user.email,
                                                style: textTheme.bodySmall?.copyWith(color: AppColors.neutral),
                                              ),
                                            ],
                                          ),
                                        ),
                                        // Role Badge
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                          decoration: BoxDecoration(
                                            color: AppColors.primaryContainer.withValues(alpha: 0.3),
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: Text(
                                            user.role.toUpperCase(),
                                            style: textTheme.labelSmall?.copyWith(
                                              color: AppColors.primaryDark,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    const Divider(height: 1, color: AppColors.outlineVariant),
                                    const SizedBox(height: 12),
                                    Row(
                                      children: [
                                        OutlinedButton.icon(
                                          onPressed: () => _showRoleDialog(context, user.id, user.role),
                                          icon: const Icon(Icons.manage_accounts, size: 18),
                                          label: const Text('Role'),
                                          style: OutlinedButton.styleFrom(
                                            minimumSize: const Size(0, 36),
                                            padding: const EdgeInsets.symmetric(horizontal: 16),
                                            side: const BorderSide(color: AppColors.primary),
                                            foregroundColor: AppColors.primary,
                                          ),
                                        ),
                                        const Spacer(),
                                        if (user.isBanned)
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                            decoration: BoxDecoration(
                                              color: AppColors.errorContainer,
                                              borderRadius: BorderRadius.circular(20),
                                            ),
                                            child: Text(
                                              'BANNED',
                                              style: textTheme.labelSmall?.copyWith(color: AppColors.onErrorContainer, fontWeight: FontWeight.bold),
                                            ),
                                          )
                                        else
                                          ElevatedButton.icon(
                                            onPressed: () => _showBanDialog(context, user.id),
                                            icon: const Icon(Icons.block, size: 18),
                                            label: const Text('Ban'),
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: AppColors.errorContainer,
                                              foregroundColor: AppColors.onErrorContainer,
                                              elevation: 0,
                                              padding: const EdgeInsets.symmetric(horizontal: 16),
                                              minimumSize: const Size(0, 36),
                                            ),
                                          ),
                                      ],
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
