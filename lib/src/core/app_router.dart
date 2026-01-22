import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/src/core/main_scaffold.dart';
import 'package:myapp/src/features/auth/login_screen.dart';
import 'package:myapp/src/features/booking/booking_model.dart';
import 'package:myapp/src/features/booking/booking_summary_screen.dart';
import 'package:myapp/src/features/booking/business_inquiry_screen.dart';
import 'package:myapp/src/features/booking/luggage_storage_screen.dart';
import 'package:myapp/src/features/booking/nearby_locations_screen.dart';
import 'package:myapp/src/features/booking/personal_storage_screen.dart';
import 'package:myapp/src/features/bookings/booking_status_screen.dart';
import 'package:myapp/src/features/bookings/bookings_screen.dart';
import 'package:myapp/src/features/chatbot/chatbot_screen.dart';
import 'package:myapp/src/features/home/home_screen.dart';
import 'package:myapp/src/features/onboarding/onboarding_screen.dart';
import 'package:myapp/src/features/onboarding/splash_screen.dart';
import 'package:myapp/src/features/payment/payment_screen.dart';
import 'package:myapp/src/features/profile/profile_screen.dart';

class AppRouter {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    navigatorKey: _rootNavigatorKey,
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) {
          return MainScaffold(child: child);
        },
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/bookings',
            builder: (context, state) => const BookingsScreen(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/book-luggage',
        builder: (context, state) => const LuggageStorageScreen(),
      ),
      GoRoute(
        path: '/book-personal',
        builder: (context, state) => const PersonalStorageScreen(),
      ),
      GoRoute(
        path: '/book-business',
        builder: (context, state) => const BusinessInquiryScreen(),
      ),
      GoRoute(
        path: '/nearby-locations',
        builder: (context, state) {
          final booking = state.extra as BookingModel?;
          return NearbyLocationsScreen(booking: booking);
        },
      ),
      GoRoute(
        path: '/booking-summary',
        builder: (context, state) {
          final booking = state.extra as BookingModel?;
          return BookingSummaryScreen(booking: booking);
        },
      ),
      GoRoute(
        path: '/payment',
        builder: (context, state) => const PaymentScreen(),
      ),
      GoRoute(
        path: '/booking-status',
        builder: (context, state) => const BookingStatusScreen(),
      ),
      GoRoute(
        path: '/chatbot',
        builder: (context, state) => const ChatbotScreen(),
      ),
    ],
  );
}
