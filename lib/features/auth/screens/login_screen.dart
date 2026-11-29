import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/data/mock_profile.dart';
import '../../../core/locale/app_strings.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/styliq_colors.dart';
import '../../../core/widgets/styliq_widgets.dart';
import '../cubit/auth_cubit.dart';
import 'auth_flow.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _remember = true;
  bool _hide = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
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
            const SizedBox(height: 24),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: ChipPill(label: l10n.tr('AI HAUTE ATELIER', 'أتيليه الذكاء الرفيع')),
            ),
            const SizedBox(height: 14),
            Text(l10n.tr('Welcome Back', 'مرحباً بعودتك'),
                style: l10n.style(AppTextStyles.displayMedium.copyWith(color: c.textPrimary))),
            const SizedBox(height: 8),
            Text(
              l10n.tr(
                'Sign in to access your digital wardrobe and personalized styling capsules.',
                'سجّل الدخول للوصول إلى خزانتك الرقمية وكبسولات تنسيقك الخاصة.',
              ),
              style: l10n.style(AppTextStyles.body.copyWith(color: c.textSecondary)),
            ),
            const SizedBox(height: 24),
            AtelierField(
              label: l10n.tr('Email Address', 'البريد الإلكتروني'),
              hint: 'alexandra@domain.com',
              icon: Icons.alternate_email,
              controller: _email,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            AtelierField(
              label: l10n.tr('Password', 'كلمة المرور'),
              hint: '••••••••••••',
              icon: Icons.lock_outline,
              controller: _password,
              obscure: _hide,
              trailing: IconButton(
                icon: Icon(
                  _hide ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                  size: 19, color: c.iconSecondary,
                ),
                onPressed: () => setState(() => _hide = !_hide),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                SizedBox(
                  width: 24, height: 24,
                  child: Checkbox(
                    value: _remember,
                    onChanged: (v) => setState(() => _remember = v ?? false),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(l10n.tr('Remember me', 'تذكرني'),
                      overflow: TextOverflow.ellipsis,
                      style: l10n.style(AppTextStyles.bodyStrong.copyWith(color: c.textPrimary))),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: GestureDetector(
                      onTap: () => Navigator.of(context).pushNamed('/forgot-password'),
                      child: Text(
                        l10n.tr('Forgot Password?', 'نسيت كلمة المرور؟'),
                        overflow: TextOverflow.ellipsis,
                        style: l10n.style(AppTextStyles.label.copyWith(color: c.accentStrong)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            BlocConsumer<AuthCubit, AuthState>(
              listener: (context, state) {
                if (state.status == AuthStatus.authenticated) {
                  Navigator.of(context)
                      .pushNamedAndRemoveUntil('/home', (r) => false);
                } else if (state.status == AuthStatus.verificationRequired) {
                  Navigator.of(context).pushNamed('/verify-email');
                } else if (state.status == AuthStatus.failure) {
                  showAuthFailure(context, state);
                }
              },
              builder: (context, state) => PillButton(
                label: state.status == AuthStatus.submitting
                    ? l10n.tr('Signing In…', 'جارٍ تسجيل الدخول…')
                    : l10n.tr('Log In', 'تسجيل الدخول'),
                showArrow: true,
                onPressed: state.status != AuthStatus.submitting
                    ? () {
                        if (_email.text.trim().isNotEmpty) {
                          MockProfile.email = _email.text.trim();
                        }
                        context.read<AuthCubit>().signIn(_email.text, _password.text);
                      }
                    : null,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: Divider(color: c.border)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Text(l10n.tr('OR CONTINUE WITH', 'أو المتابعة عبر'),
                      style: l10n.caps.copyWith(color: c.accentStrong)),
                ),
                Expanded(child: Divider(color: c.border)),
              ],
            ),
            const SizedBox(height: 20),
            PillButton(
              label: l10n.tr('Continue with Google', 'المتابعة باستخدام Google'),
              variant: PillVariant.white,
              leading: Icon(Icons.g_mobiledata, size: 26, color: c.textPrimary),
              onPressed: () =>
                  runAuthAction(context, (c) => c.signInWithGoogle()),
            ),
            const SizedBox(height: 12),
            PillButton(
              label: l10n.tr('Continue with Apple', 'المتابعة باستخدام Apple'),
              variant: PillVariant.white,
              leading: Icon(Icons.apple, size: 24, color: c.textPrimary),
              onPressed: () => runAuthAction(context, (c) => c.signInWithApple()),
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(20)),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset('assets/images/auth_curation.jpg', width: 52, height: 52,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            Container(width: 52, height: 52, color: c.accent)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Icon(Icons.checkroom, size: 12, color: c.accentStrong),
                          const SizedBox(width: 5),
                          Text(l10n.tr('AUTUMN CAPSULE #04', 'كبسولة الخريف #٠٤'),
                              style: l10n.caps.copyWith(color: c.accentStrong)),
                        ]),
                        const SizedBox(height: 4),
                        Text(
                          l10n.tr('Curated 12 pieces waiting in your salon',
                              '١٢ قطعة مختارة بانتظارك في الصالون'),
                          style: l10n.style(AppTextStyles.body.copyWith(color: c.textSecondary)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(l10n.tr('Don\'t have an account? ', 'ليس لديك حساب؟ '),
                    style: l10n.style(AppTextStyles.body.copyWith(color: c.textSecondary))),
                GestureDetector(
                  onTap: () => Navigator.of(context).pushNamed('/create-account'),
                  child: Text(l10n.tr('Create Account', 'إنشاء حساب'),
                      style: l10n.style(AppTextStyles.link.copyWith(color: c.textPrimary))),
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
