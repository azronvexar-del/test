import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/locale/app_strings.dart';
import '../cubit/auth_cubit.dart';

/// Runs one auth action from a button and reacts to where it landed:
/// home for a signed-in account, the verification screen for a fresh
/// email/password account, and a snackbar for a failure.
Future<void> runAuthAction(
  BuildContext context,
  Future<void> Function(AuthCubit cubit) action,
) async {
  final cubit = context.read<AuthCubit>();
  await action(cubit);
  if (!context.mounted) return;

  final state = cubit.state;
  if (state.status == AuthStatus.authenticated) {
    Navigator.of(context).pushNamedAndRemoveUntil('/home', (r) => false);
  } else if (state.status == AuthStatus.verificationRequired) {
    Navigator.of(context).pushNamed('/verify-email');
  } else if (state.status == AuthStatus.failure) {
    showAuthFailure(context, state);
  }
}

/// Shows the localised message carried by a failed [AuthState].
void showAuthFailure(BuildContext context, AuthState state) {
  final l10n = AppL10n.read(context);
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(l10n.tr(state.message ?? '', state.messageAr ?? '')),
    ),
  );
}
