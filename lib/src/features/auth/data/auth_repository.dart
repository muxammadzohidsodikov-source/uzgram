import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'auth_user.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return InMemoryAuthRepository();
});

class RegisterRequest {
  const RegisterRequest({
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.phone,
    required this.email,
    required this.birthDate,
    required this.password,
    this.gender,
  });

  final String firstName;
  final String lastName;
  final String username;
  final String phone;
  final String email;
  final DateTime birthDate;
  final String password;
  final String? gender;
}

abstract class AuthRepository {
  Stream<AuthUser?> authStateChanges();

  Future<AuthUser?> getCurrentUser();

  Future<AuthUser> signIn({
    required String identifier,
    required String password,
    required bool rememberMe,
  });

  Future<AuthUser> register(RegisterRequest request);

  Future<void> sendVerificationEmail();

  Future<void> markEmailVerified();

  Future<void> sendPasswordReset(String identifier);

  Future<void> signOut();
}

class InMemoryAuthRepository implements AuthRepository {
  final StreamController<AuthUser?> _controller =
      StreamController<AuthUser?>.broadcast();

  AuthUser? _currentUser;
  String? _password;

  @override
  Stream<AuthUser?> authStateChanges() => _controller.stream;

  @override
  Future<AuthUser?> getCurrentUser() async => _currentUser;

  @override
  Future<AuthUser> register(RegisterRequest request) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));

    final normalizedEmail = request.email.trim().toLowerCase();
    final normalizedUsername = request.username.trim().toLowerCase();
    final normalizedPhone = request.phone.trim();

    _currentUser = AuthUser(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      firstName: request.firstName.trim(),
      lastName: request.lastName.trim(),
      username: normalizedUsername,
      phone: normalizedPhone,
      email: normalizedEmail,
      birthDate: request.birthDate,
      gender: request.gender,
      isEmailVerified: false,
      isPrivateAccount: false,
    );
    _password = request.password;
    _controller.add(_currentUser);
    return _currentUser!;
  }

  @override
  Future<AuthUser> signIn({
    required String identifier,
    required String password,
    required bool rememberMe,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));

    if (_currentUser == null || _password != password) {
      throw Exception('Email, telefon yoki parol noto‘g‘ri');
    }

    final value = identifier.trim().toLowerCase();
    final matchesEmail = _currentUser!.email == value;
    final matchesPhone = _currentUser!.phone == identifier.trim();

    if (!matchesEmail && !matchesPhone) {
      throw Exception('Email, telefon yoki parol noto‘g‘ri');
    }

    _controller.add(_currentUser);
    return _currentUser!;
  }

  @override
  Future<void> sendVerificationEmail() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
  }

  @override
  Future<void> markEmailVerified() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    if (_currentUser == null) return;
    _currentUser = _currentUser!.copyWith(isEmailVerified: true);
    _controller.add(_currentUser);
  }

  @override
  Future<void> sendPasswordReset(String identifier) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));

    if (_currentUser == null) {
      throw Exception('Bunday foydalanuvchi topilmadi');
    }

    final value = identifier.trim().toLowerCase();
    final matchesEmail = _currentUser!.email == value;
    final matchesPhone = _currentUser!.phone == identifier.trim();

    if (!matchesEmail && !matchesPhone) {
      throw Exception('Bunday foydalanuvchi topilmadi');
    }
  }

  @override
  Future<void> signOut() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    _controller.add(null);
  }
}

