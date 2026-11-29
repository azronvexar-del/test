/// Domain contract for authentication.
///
/// The app talks to Firebase Auth through this interface
/// (`FirebaseAuthRepository` in `data/`). Tests and offline demos can plug a
/// different implementation (`MockAuthRepository`).
class AuthUser {
  const AuthUser({
    required this.uid,
    this.email,
    this.displayName,
    this.isEmailVerified = false,
    this.isAnonymous = false,
    this.photoUrl,
  });

  final String uid;
  final String? email;
  final String? displayName;
  final bool isEmailVerified;
  final bool isAnonymous;

  /// Provider photo (Google/Apple), when the account has one.
  final String? photoUrl;

  /// True when the account still has to confirm its email address before the
  /// app lets it in. Anonymous (guest) sessions never need verification.
  bool get needsEmailVerification =>
      !isAnonymous && email != null && email!.isNotEmpty && !isEmailVerified;
}

/// Failure raised by an [AuthRepository].
///
/// [code] uses Firebase Auth's error codes (`wrong-password`,
/// `email-already-in-use`, ...) plus a few of our own (`cancelled`,
/// `email-not-verified`, `firebase-unavailable`), so the UI can map one table
/// of codes to localised copy (see `data/auth_error_messages.dart`).
class AuthFailure implements Exception {
  const AuthFailure(this.code, [this.rawMessage]);

  final String code;
  final String? rawMessage;

  @override
  String toString() =>
      'AuthFailure($code${rawMessage == null ? '' : ': $rawMessage'})';
}

abstract class AuthRepository {
  AuthUser? get currentUser;

  Stream<AuthUser?> authStateChanges();

  Future<AuthUser> signIn({required String email, required String password});

  Future<AuthUser> createAccount({
    required String name,
    required String email,
    required String password,
  });

  /// Sends the Firebase password-reset email.
  Future<void> sendPasswordReset({required String email});

  /// Renames the signed-in account and returns the refreshed user.
  Future<AuthUser> updateDisplayName(String name);

  /// Re-sends the "verify your email" link to the signed-in account.
  Future<void> resendVerificationEmail();

  /// Refreshes the signed-in account from the server and returns it, so the
  /// UI can see whether the email link has been clicked.
  Future<AuthUser> reloadUser();

  Future<AuthUser> signInWithGoogle();

  Future<AuthUser> signInWithApple();

  Future<AuthUser> continueAsGuest();

  Future<void> signOut();
}
