import '../domain/auth_repository.dart';

/// In-memory double used by widget tests (and offline demos).
///
/// The app itself talks to Firebase through `FirebaseAuthRepository`; this
/// class never touches the network and accepts any well-formed input, so the
/// UI flow can be exercised without a Firebase project.
class MockAuthRepository implements AuthRepository {
  AuthUser? _user;

  @override
  AuthUser? get currentUser => _user;

  @override
  Stream<AuthUser?> authStateChanges() => Stream<AuthUser?>.value(_user);

  @override
  Future<AuthUser> signIn({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _user = AuthUser(
      uid: 'mock-uid',
      email: email,
      displayName: 'Alexandra',
      isEmailVerified: true,
    );
  }

  @override
  Future<AuthUser> createAccount({
    required String name,
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _user = AuthUser(
      uid: 'mock-uid',
      email: email,
      displayName: name,
      isEmailVerified: false,
    );
  }

  @override
  Future<void> sendPasswordReset({required String email}) async {
    await Future.delayed(const Duration(milliseconds: 100));
  }

  @override
  Future<AuthUser> updateDisplayName(String name) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final user = _user;
    if (user == null) throw const AuthFailure('no-current-user');
    return _user = AuthUser(
      uid: user.uid,
      email: user.email,
      displayName: name,
      isEmailVerified: user.isEmailVerified,
      isAnonymous: user.isAnonymous,
      photoUrl: user.photoUrl,
    );
  }

  @override
  Future<void> resendVerificationEmail() async {
    await Future.delayed(const Duration(milliseconds: 100));
  }

  @override
  Future<AuthUser> reloadUser() async {
    await Future.delayed(const Duration(milliseconds: 100));
    final user = _user;
    if (user == null) throw const AuthFailure('no-current-user');
    return _user = AuthUser(
      uid: user.uid,
      email: user.email,
      displayName: user.displayName,
      isEmailVerified: true,
      isAnonymous: user.isAnonymous,
    );
  }

  @override
  Future<AuthUser> signInWithGoogle() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _user = const AuthUser(
      uid: 'mock-google-uid',
      email: 'alexandra@gmail.com',
      displayName: 'Alexandra',
      isEmailVerified: true,
    );
  }

  @override
  Future<AuthUser> signInWithApple() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _user = const AuthUser(
      uid: 'mock-apple-uid',
      email: 'alexandra@privaterelay.appleid.com',
      displayName: 'Alexandra',
      isEmailVerified: true,
    );
  }

  @override
  Future<AuthUser> continueAsGuest() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _user = const AuthUser(uid: 'mock-guest-uid', isAnonymous: true);
  }

  @override
  Future<void> signOut() async {
    await Future.delayed(const Duration(milliseconds: 100));
    _user = null;
  }
}
