import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:job_sync/core/routes/route_path.dart';
import 'package:job_sync/features/authentication/presentation/views/forgot_password_screen.dart';
import 'package:job_sync/features/authentication/presentation/views/reset_password_screen.dart';
import 'package:job_sync/features/authentication/presentation/views/sign_in_screen.dart';
import 'package:job_sync/features/authentication/presentation/views/sign_up_screen.dart';
import 'package:job_sync/features/authentication/presentation/views/verify_screen.dart';
import 'package:job_sync/features/bottom_nav/presentation/views/bottom_nav_screen.dart';
import 'package:job_sync/features/create/presentation/views/create_screen.dart';
import 'package:job_sync/features/home/presentation/views/home_screen.dart';
import 'package:job_sync/features/home/presentation/views/categories_screen.dart';
import 'package:job_sync/features/home/presentation/views/service_provider_screen.dart';
import 'package:job_sync/features/home/presentation/views/provider_details_screen.dart';
import 'package:job_sync/features/home/presentation/views/job_details_screen.dart';
import 'package:job_sync/features/home/presentation/views/review_summary_screen.dart';
import 'package:job_sync/features/notification/presentation/views/notification_screen.dart';
import 'package:job_sync/features/onboarding/presentation/views/onboarding_screen.dart';
import 'package:job_sync/features/onboarding/presentation/views/user_role_screen.dart';
import 'package:job_sync/features/splash/presentation/views/splash_screen.dart';

/// App router configuration
/// Provides centralized routing with GoRouter
class AppRouter {
  AppRouter._(); // Private constructor to prevent instantiation

  /// Create and configure the router
  static GoRouter get router => _router;

  static final GoRouter _router = GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: false,
    routes: [
      GoRoute(
        path: '/',
        name: RoutePath.splashScreen,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboardingScreen',
        name: RoutePath.onboardingScreen,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/userRoleScreen',
        name: RoutePath.userRoleScreen,
        builder: (context, state) => const UserRoleScreen(),
      ),
      GoRoute(
        path: '/signInScreen',
        name: RoutePath.signInScreen,
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: '/signUpScreen',
        name: RoutePath.signUpScreen,
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: '/forgotPasswordScreen',
        name: RoutePath.forgotPasswordScreen,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/verifyScreen',
        name: RoutePath.verifyScreen,
        builder: (context, state) => const VerifyScreen(),
      ),
      GoRoute(
        path: '/resetPasswordScreen',
        name: RoutePath.resetPasswordScreen,
        builder: (context, state) => const ResetPasswordScreen(),
      ),
      GoRoute(
        path: '/bottomNavScreen',
        name: RoutePath.bottomNavScreen,
        builder: (context, state) => const BottomNavScreen(),
      ),
      GoRoute(
        path: '/mainNavigation',
        name: RoutePath.mainNavigation,
        builder: (context, state) => const BottomNavScreen(),
      ),
      GoRoute(
        path: '/homeScreen',
        name: RoutePath.homeScreen,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/categoriesScreen',
        name: RoutePath.categoriesScreen,
        builder: (context, state) => const CategoriesScreen(),
      ),
      GoRoute(
        path: '/serviceProviderScreen',
        name: RoutePath.serviceProviderScreen,
        builder: (context, state) => const ServiceProviderScreen(),
      ),
      GoRoute(
        path: '/notificationScreen',
        name: RoutePath.notificationScreen,
        builder: (context, state) => const NotificationScreen(),
      ),
      GoRoute(
        path: '/providerDetailsScreen',
        name: RoutePath.providerDetailsScreen,
        builder: (context, state) => const ProviderDetailsScreen(),
      ),
      GoRoute(
        path: '/jobDetailsScreen',
        name: RoutePath.jobDetailsScreen,
        builder: (context, state) => const JobDetailsScreen(),
      ),
      GoRoute(
        path: '/reviewSummaryScreen',
        name: RoutePath.reviewSummaryScreen,
        builder: (context, state) => const ReviewSummaryScreen(),
      ),
      GoRoute(
        path: '/createScreen',
        name: RoutePath.createScreen,
        builder: (context, state) => const CreateScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Error: ${state.error}'),
      ),
    ),
  );

  /// Navigate to a route by path
  static void go(String path) {
    _router.go(path);
  }

  /// Navigate to a route by name
  static void goNamed(
    String name, {
    Map<String, String> pathParameters = const {},
    Map<String, dynamic> queryParameters = const {},
    Object? extra,
  }) {
    _router.goNamed(
      name,
      pathParameters: pathParameters,
      queryParameters: queryParameters,
      extra: extra,
    );
  }

  /// Push a route
  static Future<T?> push<T extends Object?>(
    String path, {
    Object? extra,
  }) {
    return _router.push<T>(path, extra: extra);
  }

  /// Push a named route
  static Future<T?> pushNamed<T extends Object?>(
    String name, {
    Map<String, String> pathParameters = const {},
    Map<String, dynamic> queryParameters = const {},
    Object? extra,
  }) {
    return _router.pushNamed<T>(
      name,
      pathParameters: pathParameters,
      queryParameters: queryParameters,
      extra: extra,
    );
  }

  /// Pop the current route
  static void pop<T extends Object?>([T? result]) {
    _router.pop<T>(result);
  }

  /// Check if can pop
  static bool canPop() {
    return _router.canPop();
  }
}

/// Placeholder HomePage - replace with your actual home page
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: const Center(
        child: Text('Home Page'),
      ),
    );
  }
}
