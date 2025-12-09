import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ppgc/src/components/appBar.dart';
import 'package:ppgc/src/routes/routeConstant.dart';
import 'package:ppgc/src/screens/auth/forget_password_screen.dart';
import 'package:ppgc/src/screens/auth/login_screen.dart';
import 'package:ppgc/src/screens/auth/new_password_screen.dart';
import 'package:ppgc/src/screens/auth/otp_verification_screen.dart';
import 'package:ppgc/src/screens/auth/password_changed_succes_screen.dart';
import 'package:ppgc/src/screens/auth/register.dart';
import 'package:ppgc/src/screens/booking_screen.dart';
import 'package:ppgc/src/screens/default_screen.dart';
import 'package:ppgc/src/screens/home_screen.dart';
import 'package:ppgc/src/screens/investment_screen.dart';
import 'package:ppgc/src/screens/onBoarding/onBoarding.dart';
import 'package:ppgc/src/screens/properties/propertyBookAppointmentScreen.dart';
import 'package:ppgc/src/screens/properties/singlePropertyScreenWidget.dart';
import 'package:ppgc/src/screens/saving_screen.dart';
import 'package:ppgc/src/screens/successScreen.dart';
import 'package:ppgc/src/screens/terms_and_conditions_screen.dart';
import 'package:ppgc/src/store/AuthProvider.dart';

// lib/routes.dart

extension BottomTabExtension on BottomTab {
  String get path {
    switch (this) {
      case BottomTab.home:
        return AppRoutes.home;
      case BottomTab.investment:
        return AppRoutes.investment;
      case BottomTab.booking:
        return AppRoutes.booking;
      case BottomTab.saving:
        return AppRoutes.saving;
    }
  }

  String get title {
    switch (this) {
      case BottomTab.home:
        return 'Home';
      case BottomTab.investment:
        return 'Investments';
      case BottomTab.booking:
        return 'Bookings';
      case BottomTab.saving:
        return 'Savings';
    }
  }

  static BottomTab fromPath(String path) {
    if (path.contains('booking')) return BottomTab.booking;
    if (path.contains('saving')) return BottomTab.saving;
    if (path.contains('home')) return BottomTab.home;
    return BottomTab.investment;
  }
}

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);
  final bool isFirstLaunch = false;

  return GoRouter(
    initialLocation: '/onboarding',
    redirect: (context, state) {
      final isOnboarding = state.fullPath == '/onboarding';
      final isLoggingIn = state.fullPath == '/auth/login';
      final isOtpScreen = state.fullPath == AppRoutes.otpRecovery;
      final isNewPasswordScreen = state.fullPath == AppRoutes.newPassword;
      final isPasswordResetSuccessScreen =
          state.fullPath == AppRoutes.passwordResetSuccess;
      final isRegistrationScreen = state.fullPath == AppRoutes.register;
      final isForgotPassword = state.fullPath == '/auth/forgot-password';
      final isLoggedIn = authState.isLoggedIn;
      print(state.fullPath);
      print(isLoggedIn);
      print(isLoggingIn);

      if (!isLoggedIn &&
          !(isLoggingIn ||
              isForgotPassword ||
              isOnboarding ||
              isOtpScreen ||
              isPasswordResetSuccessScreen ||
              isNewPasswordScreen ||
              isRegistrationScreen)) {
        return '/auth/login';
      }
      // TODO uncoent the below  to automaticaly redirect to home
      // if (isLoggedIn && isLoggingIn) {
      //   return '/home';
      // }
      return null;
    },
    routes: [
      // Onboarding Screen
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => OnboardingScreen(),
      ),

      // Authentication route for users
      GoRoute(path: '/auth/login', builder: (context, state) => LoginScreen()),
      GoRoute(
        path: '/auth/forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.otpRecovery,
        builder: (context, state) {
          final email = state.extra as String;
          return OTPVerificationScreen(email: email);
        },
      ),
      GoRoute(
        path: AppRoutes.newPassword,
        builder: (context, state) {
          final email = state.extra as String;
          return NewPassword(email: email);
        },
      ),
      GoRoute(
        path: AppRoutes.passwordResetSuccess,
        builder: (context, state) {
          return PasswordChangedSuccesScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) {
          return RegisterScreen();
        },
      ),
      // TERm and condition screen view
      GoRoute(
        path: AppRoutes.terms_condition,
        builder: (context, state) {
          final url = state.extra as String;

          return PrivacyPolicyPage(url: url);
        },
      ),

      // ShellRoute with bottom nav wrapper for the entire app
      ShellRoute(
        builder: (context, state, child) {
          final path = state.fullPath ?? '';
          PreferredSizeWidget? appBar;

          if (path.startsWith('/home')) {
            appBar = buildDynamicAppBar(path, context);
          }
          if (path.startsWith(AppRoutes.booking)) {
            appBar = AppBar();
          }

          return DefaultScreen(appBar: appBar, child: child);
        },
        routes: [
          /// Home (Index) Screen - default tab
          GoRoute(path: '/home', builder: (context, state) => HomeScreen()),

          /// Investment Tab
          GoRoute(
            path: '/investment',
            builder: (context, state) => InvestmentScreen(),
          ),

          /// Booking Tab
          GoRoute(
            path: '/booking',
            builder: (context, state) => BookingScreen(),
          ),

          /// Saving Tab
          GoRoute(path: '/saving', builder: (context, state) => SavingScreen()),
        ],
      ),

      // system route
      GoRoute(
        path: AppRoutes.done,
        builder: (context, state) {
          final message = state.extra as String;
          return SystemSucces(message: message);
        },
      ),

      //   Property routes
      GoRoute(
        path: AppRoutes.singleProperty,

        builder: (context, state) {
          final propertyId = state.extra as String;
          return SinglePropertyScreen(propertyId: propertyId);
        },
      ),
      GoRoute(
        path: AppRoutes.inspect_property,

        builder: (context, state) {
          final propertyId = state.extra as String;
          return BookInspectionScreen(propertyId: propertyId);
        },
      ),
    ],
  );
});
