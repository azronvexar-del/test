import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/data/mock_profile.dart';
import '../../../core/locale/app_strings.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/styliq_colors.dart';
import '../../../core/widgets/styliq_widgets.dart';
import '../cubit/auth_cubit.dart';
import 'auth_flow.dart';

/// Email Verification (Figma: Email Verification Screen, node 30-610).
class EmailVerificationScreen extends StatefulWidget {
  const EmailVerificationScreen({super.key});

  @override
  State<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  int _resendSeconds = 48;
  bool _canResend = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        if (_resendSeconds > 0) {
          _resendSeconds--;
        } else {
          _canResend = true;
          timer.cancel();
        }
      });
    });
  }

  void _resend(AppL10n l10n) {
    if (!_canResend) return;
    setState(() {
      _resendSeconds = 48;
      _canResend = false;
    });
    _startCountdown();
    context.read<AuthCubit>().resendVerificationEmail().then((_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.tr(
            'Verification email sent again.',
            'تم إرسال إيميل التحقق مرة أخرى.',
          )),
        ),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Scaffold(
      backgroundColor: c.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          children: [
            const SizedBox(height: 8),
            const StyliQTopBar(),
            const SizedBox(height: 28),
            const Center(child: _MailEmblem()),
            const SizedBox(height: 24),
            Text(
              l10n.tr('Verify Your Email', 'تحقّق من بريدك الإلكتروني'),
              textAlign: TextAlign.center,
              style: l10n.style(
                  AppTextStyles.displayMedium.copyWith(color: c.textPrimary)),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.tr(
                'We have sent a verification link to your email address:',
                'أرسلنا رابط تحقق إلى بريدك الإلكتروني:',
              ),
              textAlign: TextAlign.center,
              style: l10n
                  .style(AppTextStyles.body.copyWith(color: c.textSecondary)),
            ),
            const SizedBox(height: 14),
            Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: c.surface,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        context.watch<AuthCubit>().state.user?.email ??
                            MockProfile.email,
                        style: AppTextStyles.bodyStrong
                            .copyWith(color: c.textPrimary),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Text(
                        l10n.tr('CHANGE EMAIL', 'تغيير البريد'),
                        style: l10n.caps
                            .copyWith(fontSize: 10, color: c.accentStrong),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 18, vertical: 18),
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: c.border),
              ),
              child: Column(
                children: [
                  Icon(Icons.mark_email_read_outlined,
                      size: 26, color: c.accentStrong),
                  const SizedBox(height: 10),
                  Text(
                    l10n.tr(
                      'Open the link in that email, then tap the button below. Nothing arrived? Check the spam folder.',
                      'افتح اللينك اللي في الإيميل، وبعدين اضغط الزرار اللي تحت. مفيش إيميل؟ بص في مجلد الرسائل غير المرغوبة.',
                    ),
                    textAlign: TextAlign.center,
                    style: l10n.style(
                        AppTextStyles.body.copyWith(color: c.textSecondary)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.verified_user_outlined,
                    size: 14, color: c.accentStrong),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    l10n.tr(
                      'Verification link sent by Firebase Auth',
                      'تم إرسال رابط التحقق عبر Firebase Auth',
                    ),
                    style: l10n.style(
                        AppTextStyles.body.copyWith(color: c.textSecondary)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.schedule, size: 14, color: c.iconSecondary),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    l10n.tr('Resend email in ', 'إعادة إرسال الإيميل خلال '),
                    style: l10n.style(
                        AppTextStyles.body.copyWith(color: c.textSecondary)),
                  ),
                ),
                Text(
                  _canResend
                      ? l10n.tr('Ready', 'جاهز')
                      : '00:${_resendSeconds.toString().padLeft(2, '0')}',
                  style: l10n.style(
                      AppTextStyles.label.copyWith(color: c.accentStrong)),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Center(
              child: GestureDetector(
                onTap: _canResend ? () => _resend(l10n) : null,
                child: Text(
                  l10n.tr('Resend Email', 'إعادة إرسال الإيميل'),
                  style: l10n.style(AppTextStyles.link.copyWith(
                    color: _canResend ? c.accentStrong : c.textSecondary,
                    decoration: TextDecoration.none,
                  )),
                ),
              ),
            ),
            const SizedBox(height: 22),
            BlocConsumer<AuthCubit, AuthState>(
              listener: (context, state) {
                if (state.status == AuthStatus.authenticated) {
                  Navigator.of(context)
                      .pushNamedAndRemoveUntil('/home', (r) => false);
                } else if (state.status == AuthStatus.failure) {
                  showAuthFailure(context, state);
                }
              },
              builder: (context, state) => PillButton(
                label: state.status == AuthStatus.submitting
                    ? l10n.tr('Checking…', 'جارٍ التحقق…')
                    : l10n.tr('I have verified - Continue', 'تحققت - تابع'),
                showArrow: true,
                onPressed: state.status != AuthStatus.submitting
                    ? () => context.read<AuthCubit>().checkEmailVerified()
                    : null,
              ),
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  l10n.tr('Need assistance? ', 'هل تحتاج مساعدة؟ '),
                  style: l10n.style(
                      AppTextStyles.body.copyWith(color: c.textSecondary)),
                ),
                Flexible(
                  child: Text(
                    l10n.tr('Contact StyliQ Concierge',
                        'تواصل مع كونسيرج StyliQ'),
                    style: l10n.style(
                        AppTextStyles.label.copyWith(color: c.accentStrong)),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(Icons.headset_mic_outlined,
                    size: 14, color: c.accentStrong),
              ],
            ),
            const SizedBox(height: 18),
            Center(
              child: Text(
                l10n.tr('HAUTE COUTURE AI  •  MAISON DE STYLISME',
                    'أزياء ذكية رفيعة • دار تنسيق StyliQ'),
                style: l10n.style(TextStyle(
                  fontFamily: AppTextStyles.sans,
                  fontSize: 10,
                  letterSpacing: 2,
                  color: c.accent,
                )),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _MailEmblem extends StatelessWidget {
  const _MailEmblem();

  @override
  Widget build(BuildContext context) {
    final c = StyliQColors.of(context);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 88,
          height: 88,
          decoration: BoxDecoration(color: c.surface, shape: BoxShape.circle),
          child: Center(
            child: Icon(Icons.mail_outline, size: 36, color: c.accentStrong),
          ),
        ),
        PositionedDirectional(
          top: -4,
          end: -4,
          child: CircleAvatar(
            radius: 13,
            backgroundColor: c.chipBg,
            child: Icon(Icons.auto_awesome, size: 13, color: c.accentStrong),
          ),
        ),
        PositionedDirectional(
          bottom: 2,
          start: -8,
          child: CircleAvatar(
            radius: 11,
            backgroundColor: c.card,
            child: Icon(Icons.chevron_left, size: 14, color: c.textPrimary),
          ),
        ),
      ],
    );
  }
}
