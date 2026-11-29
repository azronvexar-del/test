import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuthException;

import '../domain/auth_repository.dart';

/// One localised pair of strings for an auth failure.
class AuthMessage {
  const AuthMessage(this.en, this.ar);

  final String en;
  final String ar;
}

/// Maps a Firebase Auth error (or one of our [AuthFailure] codes) to copy the
/// user can act on, in both app languages.
AuthMessage authMessageFor(Object error) {
  String? code;
  if (error is FirebaseAuthException) code = error.code;
  if (error is AuthFailure) code = error.code;

  switch (code) {
    case 'invalid-email':
      return const AuthMessage(
        'That email address does not look right.',
        'البريد الإلكتروني ده مش صحيح.',
      );
    case 'user-not-found':
    case 'wrong-password':
    case 'invalid-credential':
      return const AuthMessage(
        'Email or password is incorrect.',
        'البريد الإلكتروني أو كلمة المرور غير صحيحة.',
      );
    case 'email-already-in-use':
      return const AuthMessage(
        'An account already exists with this email. Try logging in.',
        'يوجد حساب مسجّل بالبريد ده بالفعل. جرّب تسجيل الدخول.',
      );
    case 'weak-password':
      return const AuthMessage(
        'Password is too weak. Use at least 6 characters.',
        'كلمة المرور ضعيفة. استخدم ٦ أحرف على الأقل.',
      );
    case 'user-disabled':
      return const AuthMessage(
        'This account has been disabled.',
        'الحساب ده متوقف.',
      );
    case 'too-many-requests':
      return const AuthMessage(
        'Too many attempts. Wait a minute and try again.',
        'محاولات كتير. استنى دقيقة وجرّب تاني.',
      );
    case 'network-request-failed':
      return const AuthMessage(
        'No internet connection. Check your network and try again.',
        'مفيش اتصال بالإنترنت. اتأكد من الشبكة وجرّب تاني.',
      );
    case 'operation-not-allowed':
      return const AuthMessage(
        'This sign-in method is not enabled in Firebase yet.',
        'طريقة الدخول دي مش مفعّلة في Firebase لسه.',
      );
    case 'requires-recent-login':
      return const AuthMessage(
        'Please log in again to continue.',
        'سجّل الدخول تاني عشان تكمل.',
      );
    case 'email-not-verified':
      return const AuthMessage(
        'Email not verified yet. Open the link we emailed you, then try again.',
        'البريد لسه مش متحقق منه. افتح اللينك اللي بعتناه في الإيميل وجرّب تاني.',
      );
    case 'google-sign-in-failed':
      return const AuthMessage(
        'Google sign-in failed. Check that Google is enabled in Firebase and try again.',
        'تسجيل الدخول بـ Google فشل. اتأكد إن Google مفعّل في Firebase وجرّب تاني.',
      );
    case 'apple-sign-in-failed':
      return const AuthMessage(
        'Apple sign-in failed. Check that Apple is enabled in Firebase and try again.',
        'تسجيل الدخول بـ Apple فشل. اتأكد إن Apple مفعّل في Firebase وجرّب تاني.',
      );
    case 'google-sign-in-unavailable':
      return const AuthMessage(
        'Google sign-in works on Android, iOS and web only. Open the app in Chrome, or on your phone.',
        'تسجيل الدخول بـ Google متاح على أندرويد وiOS والويب بس. افتح التطبيق في Chrome أو على الموبايل.',
      );
    case 'apple-sign-in-unavailable':
      return const AuthMessage(
        'Apple sign-in works on iPhone, iPad and macOS only.',
        'تسجيل الدخول بـ Apple متاح على iPhone وiPad وmacOS بس.',
      );
    case 'firebase-unavailable':
      return const AuthMessage(
        'Firebase is not configured yet. Run "flutterfire configure --project=styliq-c33aa" in the project folder, then rebuild the app.',
        'Firebase مش متظبط لسه. نفّذ "flutterfire configure --project=styliq-c33aa" جوه فولدر المشروع وبعدين ابني التطبيق من جديد.',
      );
    case 'no-current-user':
      return const AuthMessage(
        'You are not signed in.',
        'انت مش مسجّل دخول.',
      );
    default:
      return const AuthMessage(
        'Something went wrong. Please try again.',
        'حصلت مشكلة، جرّب تاني.',
      );
  }
}
