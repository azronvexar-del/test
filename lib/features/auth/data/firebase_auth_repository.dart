import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../domain/auth_repository.dart';

/// Real authentication backed by Firebase Auth.
///
/// Email/password, email verification, password reset, Google, Apple and
/// anonymous (guest) sign-in all go through Firebase. Every platform error is
/// converted to an [AuthFailure] so the UI has one table of messages.
class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository({FirebaseAuth? auth, GoogleSignIn? googleSignIn})
      : _auth = auth ?? FirebaseAuth.instance,
        _googleSignIn = googleSignIn ?? GoogleSignIn(scopes: const ['email']);

  final FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;

  @override
  AuthUser? get currentUser {
    final user = _auth.currentUser;
    return user == null ? null : _toAuthUser(user);
  }

  @override
  Stream<AuthUser?> authStateChanges() => _auth
      .authStateChanges()
      .map((user) => user == null ? null : _toAuthUser(user));

  @override
  Future<AuthUser> signIn({
    required String email,
    required String password,
  }) async {
    final credential = await _guard(
      () => _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      ),
    );
    final user = credential.user;
    if (user == null) throw const AuthFailure('no-current-user');
    return _toAuthUser(user);
  }

  @override
  Future<AuthUser> createAccount({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await _guard(
      () => _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      ),
    );
    final user = credential.user;
    if (user == null) throw const AuthFailure('no-current-user');

    final trimmedName = name.trim();
    if (trimmedName.isNotEmpty) {
      await _guard(() => user.updateDisplayName(trimmedName));
    }
    // Firebase verifies addresses with a link, not a code: send it right away
    // so the verification screen has something to point at.
    await _guard(() => user.sendEmailVerification());
    return _toAuthUser(user);
  }

  @override
  Future<void> sendPasswordReset({required String email}) => _guard(
        () => _auth.sendPasswordResetEmail(email: email.trim()),
      );

  @override
  Future<AuthUser> updateDisplayName(String name) async {
    final user = _auth.currentUser;
    if (user == null) throw const AuthFailure('no-current-user');
    await _guard(() => user.updateDisplayName(name.trim()));
    await _guard(() => user.reload());
    return _toAuthUser(_auth.currentUser ?? user);
  }

  @override
  Future<void> resendVerificationEmail() async {
    final user = _auth.currentUser;
    if (user == null) throw const AuthFailure('no-current-user');
    await _guard(() => user.sendEmailVerification());
  }

  @override
  Future<AuthUser> reloadUser() async {
    final user = _auth.currentUser;
    if (user == null) throw const AuthFailure('no-current-user');
    await _guard(() => user.reload());
    final refreshed = _auth.currentUser;
    if (refreshed == null) throw const AuthFailure('no-current-user');
    return _toAuthUser(refreshed);
  }

  @override
  Future<AuthUser> signInWithGoogle() async {
    // On the web the Firebase popup flow needs no extra client id: it uses the
    // project's Google provider and the page's authorized domains.
    if (kIsWeb) {
      try {
        final result = await _guard(
          () => _auth.signInWithPopup(GoogleAuthProvider()),
        );
        final user = result.user;
        if (user == null) throw const AuthFailure('no-current-user');
        return _toAuthUser(user);
      } catch (e) {
        if (e is AuthFailure && e.code == 'cancelled') rethrow;
        throw _socialFailure(
          e,
          'google-sign-in-failed',
          'google-sign-in-unavailable',
        );
      }
    }

    final GoogleSignInAccount? googleUser;
    try {
      googleUser = await _googleSignIn.signIn();
    } catch (e) {
      throw _socialFailure(
        e,
        'google-sign-in-failed',
        'google-sign-in-unavailable',
      );
    }
    if (googleUser == null) throw const AuthFailure('cancelled');

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );
    final result = await _guard(
      () => _auth.signInWithCredential(credential),
    );
    final user = result.user;
    if (user == null) throw const AuthFailure('no-current-user');
    return _toAuthUser(user);
  }

  @override
  Future<AuthUser> signInWithApple() async {
    final AuthorizationCredentialAppleID appleCredential;
    try {
      appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: const [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );
    } catch (e) {
      throw _socialFailure(
        e,
        'apple-sign-in-failed',
        'apple-sign-in-unavailable',
      );
    }

    final oauthCredential = OAuthProvider('apple.com').credential(
      idToken: appleCredential.identityToken,
      accessToken: appleCredential.authorizationCode,
    );
    final result = await _guard(
      () => _auth.signInWithCredential(oauthCredential),
    );
    final user = result.user;
    if (user == null) throw const AuthFailure('no-current-user');
    return _toAuthUser(user);
  }

  @override
  Future<AuthUser> continueAsGuest() async {
    final credential = await _guard(() => _auth.signInAnonymously());
    final user = credential.user;
    if (user == null) throw const AuthFailure('no-current-user');
    return _toAuthUser(user);
  }

  @override
  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
    } catch (_) {
      // Nothing to sign out of on this platform; the Firebase sign-out below
      // is what matters.
    }
    await _guard(() => _auth.signOut());
  }

  AuthUser _toAuthUser(User user) => AuthUser(
        uid: user.uid,
        email: user.email,
        displayName: user.displayName,
        isEmailVerified: user.emailVerified,
        isAnonymous: user.isAnonymous,
        photoUrl: user.photoURL,
      );

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(e.code, e.message);
    } on AuthFailure {
      rethrow;
    } catch (e) {
      throw AuthFailure('unknown', e.toString());
    }
  }

  /// Turns a Google/Apple platform exception into an [AuthFailure], keeping
  /// the "user closed the sheet" case silent.
  AuthFailure _socialFailure(
    Object error,
    String fallbackCode,
    String unavailableCode,
  ) {
    final text = error.toString().toLowerCase();
    if (text.contains('cancel')) return const AuthFailure('cancelled');
    if (text.contains('not supported') ||
        text.contains('unsupported') ||
        text.contains('not available')) {
      return AuthFailure(unavailableCode, error.toString());
    }
    return AuthFailure(fallbackCode, error.toString());
  }
}
