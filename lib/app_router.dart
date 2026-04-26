import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'presentation/pages/landing_page.dart';
import 'presentation/pages/scan_page.dart';
import 'presentation/pages/processing_page.dart';
import 'presentation/pages/results_page.dart';
import 'presentation/pages/book_appointment_page.dart';

/// Route names for type-safe navigation
class AppRoutes {
  static const String landing = '/';
  static const String scan = '/scan';
  static const String processing = '/processing';
  static const String results = '/results';
  static const String bookAppointment = '/book-appointment';
}

/// Global navigation key for nested navigation
final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

/// App Router configuration
final GoRouter appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: AppRoutes.landing,
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      path: AppRoutes.landing,
      name: 'landing',
      builder: (context, state) => const LandingPage(),
    ),
    GoRoute(
      path: AppRoutes.scan,
      name: 'scan',
      builder: (context, state) => const ScanPage(),
    ),
    GoRoute(
      path: AppRoutes.processing,
      name: 'processing',
      builder: (context, state) {
        final imagePath = state.extra as String?;
        return ProcessingPage(imagePath: imagePath);
      },
    ),
    GoRoute(
      path: AppRoutes.results,
      name: 'results',
      builder: (context, state) => const ResultsPage(),
    ),
    GoRoute(
      path: AppRoutes.bookAppointment,
      name: 'bookAppointment',
      builder: (context, state) {
        final workshopName = state.uri.queryParameters['workshopName'] ?? '';
        return BookAppointmentPage(workshopName: workshopName);
      },
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    backgroundColor: const Color(0xFF0A0A12),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, color: Colors.redAccent, size: 64),
          const SizedBox(height: 16),
          const Text('Page not found', style: TextStyle(color: Colors.white, fontSize: 24)),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => context.go(AppRoutes.landing),
            child: const Text('Go to Home'),
          ),
        ],
      ),
    ),
  ),
);
