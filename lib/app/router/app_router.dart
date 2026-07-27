import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../core/utils/go_router_refresh_stream.dart';
import '../di/injection.dart';

import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/auth/presentation/cubit/auth_state.dart';
import '../../features/auth/domain/entities/user_session.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/signup_page.dart';
import '../../features/auth/presentation/pages/splash_page.dart';

import '../../features/learner/presentation/pages/learner_shell.dart';
import '../../features/learner/presentation/pages/learner_home_page.dart';
import '../../features/learner/presentation/pages/learner_events_page.dart';
import '../../features/learner/presentation/pages/learner_quizzes_page.dart';
import '../../features/learner/presentation/pages/learner_profile_page.dart';
import '../../features/learner/presentation/pages/lesson_content_page.dart';
import '../../features/learner/presentation/pages/active_quiz_page.dart';

import '../../features/learner/presentation/cubit/profile_cubit.dart';
import '../../features/learner/presentation/cubit/lessons_cubit.dart';
import '../../features/learner/presentation/cubit/events_cubit.dart';
import '../../features/learner/presentation/cubit/quizzes_cubit.dart';
import '../../features/learner/presentation/cubit/church_cubit.dart';
import '../../features/learner/presentation/cubit/points_cubit.dart';
import '../../features/learner/presentation/cubit/lesson_content_cubit.dart';
import '../../features/learner/presentation/cubit/active_quiz_cubit.dart';
import '../../features/learner/domain/entities/lesson_entity.dart';
import '../../features/learner/domain/entities/quiz_entity.dart';

import '../../features/teacher/presentation/cubit/lesson_management_cubit.dart';
import '../../features/teacher/presentation/cubit/learner_management_cubit.dart';
import '../../features/teacher/presentation/cubit/event_management_cubit.dart';
import '../../features/teacher/presentation/cubit/quiz_management_cubit.dart';
import '../../features/teacher/presentation/pages/teacher_shell.dart';
import '../../features/teacher/presentation/pages/teacher_lessons_page.dart';
import '../../features/teacher/presentation/pages/teacher_learners_page.dart';
import '../../features/teacher/presentation/pages/teacher_events_page.dart';
import '../../features/teacher/presentation/pages/teacher_quizzes_page.dart';

import '../../features/admin/presentation/pages/admin_shell.dart';
import '../../features/admin/presentation/pages/admin_churches_page.dart';
import '../../features/admin/presentation/pages/admin_users_page.dart';
import '../../features/admin/presentation/pages/admin_bans_page.dart';
import '../../features/admin/presentation/pages/admin_profile_page.dart';
import '../../features/admin/presentation/cubit/admin_church_management_cubit.dart';
import '../../features/admin/presentation/cubit/admin_user_management_cubit.dart';
import '../../features/admin/presentation/cubit/admin_ban_management_cubit.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();
final learnerShellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'learnerShell');
final teacherShellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'teacherShell');
final adminShellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'adminShell');

final appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/splash',
  refreshListenable: GoRouterRefreshStream(sl<AuthCubit>().stream),
  redirect: (context, state) {
    final authState = sl<AuthCubit>().state;
    final isGoingToLogin = state.matchedLocation == '/login';
    final isGoingToSignup = state.matchedLocation == '/signup';
    final isGoingToSplash = state.matchedLocation == '/splash';
    final isAuthPage = isGoingToLogin || isGoingToSignup;

    return authState.when(
      initial: () => isGoingToSplash ? null : '/splash',
      loading: () => isGoingToSplash ? null : '/splash',
      unauthenticated: () => isAuthPage ? null : '/login',
      failure: (_) => isAuthPage ? null : '/login',
      authenticated: (session) {
        if (isAuthPage || isGoingToSplash) {
          // If already logged in, redirect to correct shell
          switch (session.role) {
            case UserRole.learner: return '/learner';
            case UserRole.teacher: return '/teacher';
            case UserRole.admin: return '/admin';
          }
        }

        // Role-based route guards
        final path = state.matchedLocation;
        if (path.startsWith('/admin') && session.role != UserRole.admin) {
          return '/'; // Fallback
        }
        if (path.startsWith('/teacher') && session.role == UserRole.learner) {
          return '/learner';
        }
        
        return null; // Allowed
      },
    );
  },
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignupPage(),
    ),

    // ─── Lesson Content (full-screen, no bottom nav) ─────────
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: '/learner/lesson/:id',
      builder: (context, state) {
        final lesson = state.extra as LessonEntity;
        return BlocProvider(
          create: (_) => sl<LessonContentCubit>(),
          child: LessonContentPage(lesson: lesson),
        );
      },
    ),

    // ─── Active Quiz (full-screen, no bottom nav) ────────────
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: '/learner/quizzes/active/:id',
      pageBuilder: (context, state) {
        final quiz = state.extra as QuizEntity;
        return MaterialPage(
          key: state.pageKey,
          fullscreenDialog: true,
          child: BlocProvider(
            create: (_) => sl<ActiveQuizCubit>(),
            child: ActiveQuizPage(quiz: quiz),
          ),
        );
      },
    ),
    
    // Redirect root to role-based path if accessed directly
    GoRoute(
      path: '/',
      redirect: (context, state) {
        final authState = sl<AuthCubit>().state;
        return authState.maybeWhen(
          authenticated: (session) {
            switch (session.role) {
              case UserRole.learner: return '/learner';
              case UserRole.teacher: return '/teacher';
              case UserRole.admin: return '/admin';
            }
          },
          orElse: () => '/login',
        );
      },
    ),

    // LEARNER SHELL
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => sl<ProfileCubit>()),
          BlocProvider(create: (_) => sl<LessonsCubit>()),
          BlocProvider(create: (_) => sl<EventsCubit>()),
          BlocProvider(create: (_) => sl<QuizzesCubit>()),
          BlocProvider(create: (_) => sl<ChurchCubit>()),
          BlocProvider(create: (_) => sl<PointsCubit>()),
        ],
        child: LearnerShell(navigationShell: navigationShell),
      ),
      branches: [
        StatefulShellBranch(
          navigatorKey: GlobalKey<NavigatorState>(debugLabel: 'learnerBranch1'),
          routes: [
            GoRoute(
              path: '/learner',
              builder: (context, state) => const LearnerHomePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: GlobalKey<NavigatorState>(debugLabel: 'learnerBranch2'),
          routes: [
            GoRoute(
              path: '/learner/events',
              builder: (context, state) => const LearnerEventsPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: GlobalKey<NavigatorState>(debugLabel: 'learnerBranch3'),
          routes: [
            GoRoute(
              path: '/learner/quizzes',
              builder: (context, state) => const LearnerQuizzesPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: GlobalKey<NavigatorState>(debugLabel: 'learnerBranch4'),
          routes: [
            GoRoute(
              path: '/learner/profile',
              builder: (context, state) => const LearnerProfilePage(),
            ),
          ],
        ),
      ],
    ),

    // TEACHER SHELL
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => sl<LessonManagementCubit>()),
          BlocProvider(create: (_) => sl<LearnerManagementCubit>()),
        ],
        child: TeacherShell(navigationShell: navigationShell),
      ),
      branches: [
        StatefulShellBranch(
          navigatorKey: GlobalKey<NavigatorState>(debugLabel: 'teacherBranch1'),
          routes: [
            GoRoute(
              path: '/teacher',
              builder: (context, state) => const TeacherLessonsPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: GlobalKey<NavigatorState>(debugLabel: 'teacherBranch2'),
          routes: [
            GoRoute(
              path: '/teacher/events',
              builder: (context, state) => BlocProvider(
                create: (context) => sl<EventManagementCubit>()..fetchEvents(),
                child: const TeacherEventsPage(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: GlobalKey<NavigatorState>(debugLabel: 'teacherBranch3'),
          routes: [
            GoRoute(
              path: '/teacher/learners',
              builder: (context, state) => const TeacherLearnersPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: GlobalKey<NavigatorState>(debugLabel: 'teacherBranch4'),
          routes: [
            GoRoute(
              path: '/teacher/quizzes',
              builder: (context, state) => BlocProvider(
                create: (context) => sl<QuizManagementCubit>()..fetchQuizzes(),
                child: const TeacherQuizzesPage(),
              ),
            ),
          ],
        ),
      ],
    ),

    // ADMIN SHELL
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return AdminShell(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          navigatorKey: GlobalKey<NavigatorState>(debugLabel: 'adminBranch1'),
          routes: [
            GoRoute(
              path: '/admin/churches',
              builder: (context, state) => BlocProvider(
                create: (context) => sl<AdminChurchManagementCubit>()..fetchChurches(),
                child: const AdminChurchesPage(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: GlobalKey<NavigatorState>(debugLabel: 'adminBranch2'),
          routes: [
            GoRoute(
              path: '/admin/users',
              builder: (context, state) => BlocProvider(
                create: (context) => sl<AdminUserManagementCubit>()..fetchUsers(),
                child: const AdminUsersPage(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: GlobalKey<NavigatorState>(debugLabel: 'adminBranch3'),
          routes: [
            GoRoute(
              path: '/admin/bans',
              builder: (context, state) => BlocProvider(
                create: (context) => sl<AdminBanManagementCubit>()..fetchBans(),
                child: const AdminBansPage(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: GlobalKey<NavigatorState>(debugLabel: 'adminBranch4'),
          routes: [
            GoRoute(
              path: '/admin/profile',
              builder: (context, state) => const AdminProfilePage(),
            ),
          ],
        ),
      ],
    ),
  ],
);
