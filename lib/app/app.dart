import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'router/app_router.dart';
import 'di/injection.dart';
import '../features/auth/presentation/cubit/auth_cubit.dart';
import '../core/theme/app_theme.dart';

class HallelujahApp extends StatelessWidget {
  const HallelujahApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<AuthCubit>()..checkSession(),
      child: MaterialApp.router(
        title: 'Hallelujah',
        theme: appTheme,
        debugShowCheckedModeBanner: false,
        routerConfig: appRouter,
      ),
    );
  }
}

