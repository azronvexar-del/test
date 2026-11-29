import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/locale/app_strings.dart';
import '../cubit/auth_cubit.dart';

/// What the UI shows for whoever is signed in, read from [AuthCubit].
///
/// Screens use this instead of the old `MockProfile` name/email so the real
/// Firebase account is what people see, including the anonymous guest case.
class CurrentUser {
  const CurrentUser({
    required this.name,
    required this.email,
    required this.isGuest,
    required this.isEmailVerified,
    this.photoUrl,
    this.uid,
  });

  final String name;
  final String email;
  final bool isGuest;
  final bool isEmailVerified;
  final String? photoUrl;
  final String? uid;

  static CurrentUser of(BuildContext context) {
    final l10n = AppL10n.of(context);
    final user = context.watch<AuthCubit>().state.user;

    if (user == null) {
      return CurrentUser(
        name: l10n.tr('Guest', 'ضيف'),
        email: l10n.tr('Not signed in', 'مش مسجّل دخول'),
        isGuest: true,
        isEmailVerified: false,
      );
    }

    if (user.isAnonymous) {
      return CurrentUser(
        name: l10n.tr('Guest', 'ضيف'),
        email: l10n.tr(
          'Guest session - nothing is synced',
          'جلسة ضيف - مفيش مزامنة',
        ),
        isGuest: true,
        isEmailVerified: false,
        uid: user.uid,
      );
    }

    final email = user.email?.trim() ?? '';
    final displayName = user.displayName?.trim() ?? '';
    return CurrentUser(
      name: displayName.isNotEmpty
          ? displayName
          : (email.isNotEmpty
              ? email.split('@').first
              : l10n.tr('StyliQ Member', 'عضو StyliQ')),
      email: email.isNotEmpty
          ? email
          : l10n.tr('No email on this account', 'مفيش إيميل على الحساب ده'),
      isGuest: false,
      isEmailVerified: user.isEmailVerified,
      photoUrl: user.photoUrl,
      uid: user.uid,
    );
  }

  /// Google/Apple photo when the provider gave one, the demo portrait
  /// otherwise.
  ImageProvider get avatarImage => photoUrl != null && photoUrl!.isNotEmpty
      ? NetworkImage(photoUrl!)
      : const AssetImage('assets/images/avatar.jpg');
}
