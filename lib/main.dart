import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_framework/responsive_framework.dart';

import 'core/theme/app_theme.dart';
import 'routing/app_router.dart';

void main() {
  runApp(const ProviderScope(child: SaboreApp()));
}

/// SABORÉ -- self-service kiosk ordering MVP. All data is mocked; see
/// `shared/mock` and `shared/repositories` for the backend swap point.
class SaboreApp extends ConsumerWidget {
  const SaboreApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);

    return MaterialApp.router(
      title: 'SABORÉ',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: router,
      builder: (context, child) => ResponsiveBreakpoints.builder(
        child: child!,
        breakpoints: const [
          Breakpoint(start: 0, end: 600, name: MOBILE),
          Breakpoint(start: 601, end: 1024, name: TABLET),
          Breakpoint(start: 1025, end: 1600, name: DESKTOP),
          Breakpoint(start: 1601, end: double.infinity, name: '4K'),
        ],
      ),
    );
  }
}
