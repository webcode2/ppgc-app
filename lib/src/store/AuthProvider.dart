import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ppgc/src/store/models.dart';

const user = AppUser(
  id: 'user123',
  email: 'test@example.com',
  token: 'mockToken123',
  firstName: 'Peon',
  lastName: 'Watson',
  username: 'PertWat',
);

// Auth State

class AuthState {
  final AppUser? user;

  const AuthState({this.user});

  bool get isLoggedIn => user != null;
}

// Auth State ends Here

final authProvider = StateNotifierProvider<AuthController, AuthState>((ref) {
  return AuthController(initialState: AuthState(user: user));
});

class AuthController extends StateNotifier<AuthState> {
  AuthController({AuthState? initialState})
    : super(initialState ?? const AuthState());

  void login(String email, String password) {
    // Simulate fetching user data
    state = AuthState(user: user);
  }

  void logout() {
    state = const AuthState();
  }
}
