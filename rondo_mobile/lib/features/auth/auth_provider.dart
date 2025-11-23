import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rondo_mobile/features/auth/auth_service.dart';

// State class for Auth
class AuthState {
  final bool isLoading;
  final bool isAuthenticated;
  final Map<String, dynamic>? user;
  final String? error;

  AuthState({
    this.isLoading = false,
    this.isAuthenticated = false,
    this.user,
    this.error,
  });

  AuthState copyWith({
    bool? isLoading,
    bool? isAuthenticated,
    Map<String, dynamic>? user,
    String? error,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      user: user ?? this.user,
      error: error, // Nullable, so if passed as null it clears error
    );
  }
}

// Controller
class AuthController extends StateNotifier<AuthState> {
  final AuthService _authService;

  AuthController(this._authService) : super(AuthState());

  Future<bool> register(String username, String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _authService.register(username, email, password);

    if (result['success']) {
      state = state.copyWith(
        isLoading: false,
        isAuthenticated: true,
        user: result['user'],
      );
      return true;
    } else {
      state = state.copyWith(
        isLoading: false,
        error: result['message'],
      );
      return false;
    }
  }

  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _authService.login(email, password);

    if (result['success']) {
      state = state.copyWith(
        isLoading: false,
        isAuthenticated: true,
        user: result['user'],
      );
      return true;
    } else {
      state = state.copyWith(
        isLoading: false,
        error: result['message'],
      );
      return false;
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    state = AuthState(); // Reset state
  }
}

// Providers
final authServiceProvider = Provider((ref) => AuthService());

final authProvider = StateNotifierProvider<AuthController, AuthState>((ref) {
  final authService = ref.watch(authServiceProvider);
  return AuthController(authService);
});
