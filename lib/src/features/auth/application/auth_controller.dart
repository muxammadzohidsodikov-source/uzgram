import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/auth_repository.dart';
import '../data/auth_user.dart';

final authControllerProvider =
    AsyncNotifierProvider<AuthController, AuthUser?>(AuthController.new);

class AuthController extends AsyncNotifier<AuthUser?> {
  AuthRepository get _repository => ref.read(authRepositoryProvider);

  @override
  Future<AuthUser?> build() async {
    ref.listenManual<AsyncValue<AuthUser?>>(
      authStateStreamProvider,
      (previous, next) {
        next.whenData((user) {
          state = AsyncData(user);
        });
      },
    );

    return _repository.getCurrentUser();
  }

  Future<void> signIn({
    required String identifier,
    required String password,
    required bool rememberMe,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => _repository.signIn(
        identifier: identifier,
        password: password,
        rememberMe: rememberMe,
      ),
    );
  }

  Future<void> register(RegisterRequest request) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final user = await _repository.register(request);
      await _repository.sendVerificationEmail();
      return user;
    });
  }

  Future<void> resendVerificationEmail() async {
    await _repository.sendVerificationEmail();
  }

  Future<void> confirmEmailForDemo() async {
    await _repository.markEmailVerified();
    state = AsyncData(await _repository.getCurrentUser());
  }

  Future<void> sendPasswordReset(String identifier) async {
    await _repository.sendPasswordReset(identifier);
  }

  Future<void> signOut() async {
    state = const AsyncLoading();
    await _repository.signOut();
    state = const AsyncData(null);
  }
}

final authStateStreamProvider = StreamProvider<AuthUser?>((ref) {
  return ref.watch(authRepositoryProvider).authStateChanges();
});

