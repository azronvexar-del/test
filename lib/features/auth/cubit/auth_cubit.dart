import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/auth_repository.dart';

enum AuthStatus { idle, submitting, authenticated, guest, failure }

class AuthState extends Equatable {
  const AuthState({this.status = AuthStatus.idle, this.message});
  final AuthStatus status;
  final String? message;

  @override
  List<Object?> get props => [status, message];
}

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repo) : super(const AuthState());
  final AuthRepository _repo;

  Future<void> signIn(String email, String password) => _run(
        () => _repo.signIn(email: email, password: password),
        AuthStatus.authenticated,
      );

  Future<void> createAccount(String name, String email, String password) => _run(
        () => _repo.createAccount(name: name, email: email, password: password),
        AuthStatus.authenticated,
      );

  Future<void> sendPasswordReset(String email) => _run(
        () => _repo.sendPasswordReset(email: email),
        AuthStatus.idle,
      );

  Future<void> verifyEmailCode(String code) => _run(
        () => _repo.verifyEmailCode(code: code),
        AuthStatus.authenticated,
      );

  Future<void> continueAsGuest() => _run(_repo.continueAsGuest, AuthStatus.guest);

  Future<void> _run(Future<void> Function() action, AuthStatus done) async {
    emit(const AuthState(status: AuthStatus.submitting));
    try {
      await action();
      emit(AuthState(status: done));
    } catch (e) {
      emit(AuthState(status: AuthStatus.failure, message: e.toString()));
    }
  }
}
