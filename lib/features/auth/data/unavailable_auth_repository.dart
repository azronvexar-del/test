import '../domain/auth_repository.dart';

/// Stand-in used when Firebase could not be initialised (no
/// `firebase_options.dart` / `google-services.json` yet). Every call fails
/// with `firebase-unavailable`, whose message tells the user exactly which
/// command to run, instead of crashing the app at launch.
class UnavailableAuthRepository implements AuthRepository {
  UnavailableAuthRepository(this.reason);

  final String reason;

  AuthFailure get _failure => AuthFailure('firebase-unavailable', reason);

  @override
  AuthUser? get currentUser => null;

  @override
  Stream<AuthUser?> authStateChanges() => Stream<AuthUser?>.value(null);

  @override
  Future<AuthUser> signIn({required String email, required String password}) =>
      Future.error(_failure);

  @override
  Future<AuthUser> createAccount({
    required String name,
    required String email,
    required String password,
  }) =>
      Future.error(_failure);

  @override
  Future<void> sendPasswordReset({required String email}) =>
      Future.error(_failure);

  @override
  Future<AuthUser> updateDisplayName(String name) => Future.error(_failure);

  @override
  Future<void> resendVerificationEmail() => Future.error(_failure);

  @override
  Future<AuthUser> reloadUser() => Future.error(_failure);

  @override
  Future<AuthUser> signInWithGoogle() => Future.error(_failure);

  @override
  Future<AuthUser> signInWithApple() => Future.error(_failure);

  @override
  Future<AuthUser> continueAsGuest() => Future.error(_failure);

  @override
  Future<void> signOut() async {}
}
