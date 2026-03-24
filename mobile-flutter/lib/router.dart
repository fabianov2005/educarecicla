import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'services/api_service.dart';
import 'screens/login_screen.dart';
import 'screens/shell_screen.dart';
import 'screens/identify_screen.dart';
import 'screens/contents_screen.dart';
import 'screens/community_screen.dart';
import 'screens/leaderboard_screen.dart';
import 'screens/impact_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/identify',
  redirect: (context, state) async {
    final loggedIn = await ApiService.isLoggedIn();
    final isLogin = state.matchedLocation == '/login';
    if (!loggedIn && !isLogin) return '/login';
    if (loggedIn && isLogin) return '/identify';
    return null;
  },
  routes: [
    GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
    ShellRoute(
      builder: (context, state, child) => ShellScreen(child: child, location: state.matchedLocation),
      routes: [
        GoRoute(path: '/contents',    builder: (_, __) => const ContentsScreen()),
        GoRoute(path: '/identify',    builder: (_, __) => const IdentifyScreen()),
        GoRoute(path: '/community',   builder: (_, __) => const CommunityScreen()),
        GoRoute(path: '/leaderboard', builder: (_, __) => const LeaderboardScreen()),
        GoRoute(path: '/impact',      builder: (_, __) => const ImpactScreen()),
      ],
    ),
  ],
);
