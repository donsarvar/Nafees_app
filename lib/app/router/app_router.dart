import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/couple/presentation/couple_screen.dart';
import '../../features/cycle/presentation/cycle_screen.dart';
import '../../features/discover/presentation/discover_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/learn/presentation/learn_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../shared/components/nafees_bottom_nav.dart';
import '../../shared/components/nafees_page_backdrop.dart';
import '../theme/nafees_tokens.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/home',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return _AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => HomeScreen(
                  scrollController: _AppShell.homeScrollController,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/discover',
                builder: (context, state) => const DiscoverScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/learn',
                builder: (context, state) => const LearnScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/couple',
                builder: (context, state) => const CoupleScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(path: '/cycle', builder: (context, state) => const CycleScreen()),
    ],
  );
});

class _AppShell extends StatelessWidget {
  const _AppShell({required this.navigationShell});

  static final ScrollController homeScrollController = ScrollController();
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final colors = context.nafeesColors;
    final width = MediaQuery.sizeOf(context).width;
    final isWidePreview = width >= 640;

    final phoneBody = Scaffold(
      backgroundColor: colors.background,
      body: NafeesPageBackdrop(
        child: Stack(
          children: [
            navigationShell,
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: NafeesBottomNav(
                currentIndex: navigationShell.currentIndex,
                onSelect: (index) {
                  if (index == 0 && navigationShell.currentIndex == 0) {
                    if (homeScrollController.hasClients) {
                      homeScrollController.animateTo(
                        0,
                        duration: const Duration(milliseconds: 350),
                        curve: Curves.easeOutCubic,
                      );
                    }
                    return;
                  }
                  navigationShell.goBranch(
                    index,
                    initialLocation: index == navigationShell.currentIndex,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );

    if (!isWidePreview) {
      return phoneBody;
    }

    // Centered 402x874 mobile frame on desktop/tablet preview screens.
    return ColoredBox(
      color: colors.stage,
      child: Center(
        child: Container(
          width: 402,
          height: 874,
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height - 64,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(52),
            border: Border.all(
              color: colors.plum.withValues(alpha: 0.80),
              width: 8,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color.fromRGBO(0, 0, 0, 0.25),
                blurRadius: 48,
                offset: Offset(0, 24),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(44),
            child: phoneBody,
          ),
        ),
      ),
    );
  }
}
