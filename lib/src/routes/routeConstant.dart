/// String-based route constants
class AppRoutes {
  static const onboarding = '/onboarding';
  static const home = '/home';
  static const investment = '/investment';
  static const booking = '/booking';
  static const saving = '/saving';

  //   Authentication
  static const otpRecovery = '/auth/otp-token';
  static const newPassword = '/auth/new-password';
  static const passwordResetSuccess = '/auth/done-reset';
  static const register = '/auth/register';
  static const terms_condition = '/service/terms-and-conditions';

  // system
  static const done = "/success";
  static const error = "/error";

  // Propertes Routes
  static const singleProperty = "/single-property";
  static const inspect_property = "/inspect-property";
}

/// Optional enum for navigation tabs
enum BottomTab { home, investment, booking, saving }
