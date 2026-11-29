import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/auth_error_messages.dart';
import '../domain/auth_repository.dart';

enum AuthStatus {
  idle,
  submitting,
  authenticated,
  guest,
  verificationRequired,
  resetSent,
  failure,
}

class AuthState extends Equatable {
  const AuthState({
    this.status = AuthStatus.idle,
    this.message,
    this.messageAr,
    this.user,
  });

  final AuthStatus status;

  /// English copy for the last failure (see [authMessageFor]).
  final String? message;

  /// Arabic copy for the last failure.
  final String? messageAr;

  final AuthUser? user;

  @override
  List<Object?> get props => [status, message, messageAr, user?.uid];
}

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(AuthRepository repo)
      : _repo = repo,
        // Firebase restores the session on launch, so the profile screens
        // already have the real account before anyone signs in again.
        super(AuthState(user: repo.currentUser));

  final AuthRepository _repo;

  Future<void> signIn(String email, String password) =>
      _run(() => _repo.signIn(email: email, password: password));

  Future<void> createAccount(String name, String email, String password) =>
      _run(() => _repo.createAccount(
            name: name,
            email: email,
            password: password,
          ));

  Future<void> signInWithGoogle() => _run(_repo.signInWithGoogle);

  Future<void> signInWithApple() => _run(_repo.signInWithApple);

  Future<void> continueAsGuest() => _run(_repo.continueAsGuest, guest: true);

  /// Renames the signed-in account (Edit Profile). Keeps the current status so
  /// a guest stays a guest.
  Future<void> updateDisplayName(String name) async {
    try {
      final user = await _repo.updateDisplayName(name.trim());
      emit(AuthState(status: state.status, user: user));
    } catch (e) {
      _emitFailure(e);
    }
  }

  Future<void> sendPasswordReset(String email) async {
    emit(const AuthState(status: AuthStatus.submitting));
    try {
      await _repo.sendPasswordReset(email: email.trim());
      emit(const AuthState(status: AuthStatus.resetSent));
    } catch (e) {
      _emitFailure(e);
    }
  }

  Future<void> resendVerificationEmail() async {
    emit(const AuthState(status: AuthStatus.submitting));
    try {
      await _repo.resendVerificationEmail();
      emit(const AuthState(status: AuthStatus.verificationRequired));
    } catch (e) {
      _emitFailure(e);
    }
  }

  /// Re-reads the account from Firebase and lets it in once the email link
  /// has been clicked.
  Future<void> checkEmailVerified() async {
    emit(const AuthState(status: AuthStatus.submitting));
    try {
      final user = await _repo.reloadUser();
      if (user.isAnonymous || user.isEmailVerified) {
        emit(AuthState(status: AuthStatus.authenticated, user: user));
      } else {
        _emitFailure(const AuthFailure('email-not-verified'));
      }
    } catch (e) {
      _emitFailure(e);
    }
  }

  Future<void> signOut() async {
    try {
      await _repo.signOut();
    } catch (_) {
      // Signing out locally already dropped the session; nothing else to do.
    }
    emit(const AuthState());
  }

  Future<void> _run(
    Future<AuthUser> Function() action, {
    bool guest = false,
  }) async {
    emit(const AuthState(status: AuthStatus.submitting));
    try {
      final user = await action();
      if (guest) {
        emit(AuthState(status: AuthStatus.guest, user: user));
      } else if (user.needsEmailVerification) {
        emit(AuthState(status: AuthStatus.verificationRequired, user: user));
      } else {
        emit(AuthState(status: AuthStatus.authenticated, user: user));
      }
    } catch (e) {
      _emitFailure(e);
    }
  }

  void _emitFailure(Object error) {
    // Closing the Google/Apple sheet is not an error worth shouting about.
    if (error is AuthFailure && error.code == 'cancelled') {
      emit(const AuthState());
      return;
    }
    final message = authMessageFor(error);
    emit(AuthState(
      status: AuthStatus.failure,
      message: message.en,
      messageAr: message.ar,
    ));
  }
}
