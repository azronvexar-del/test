import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/data/mock_profile.dart';
import '../../../core/locale/app_strings.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/styliq_colors.dart';
import '../../../core/widgets/styliq_widgets.dart';
import '../cubit/auth_cubit.dart';
import 'auth_flow.dart';

/// Create Account (Figma: Create Account Screen, node 30-393).
class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _agree = false;
  bool _hidePassword = true;

  @override
  void initState() {
    super.initState();
    _password.addListener(_onPasswordChanged);
  }

  void _onPasswordChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _password.removeListener(_onPasswordChanged);
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  int get _strength {
    final p = _password.text;
    if (p.isEmpty) return 0;
    var s = 1;
    if (p.length >= 8) s++;
    if (RegExp(r'[0-9]').hasMatch(p) && RegExp(r'[a-zA-Z]').hasMatch(p)) s++;
    if (RegExp(r'[^a-zA-Z0-9]').hasMatch(p)) s++;
    if (p.length >= 14) s++;
    return s;
  }

  @override
  Widget build(BuildContext context) {
    final l10n     = AppL10n.of(context);
    final c        = StyliQColors.of(context);
    final strength = _strength;
    return Scaffold(
      backgroundColor: c.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          children: [
            const SizedBox(height: 8),
            const StyliQTopBar(),
            const SizedBox(height: 20),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: ChipPill(
                  label: l10n.tr('ATELIER ACCESS', 'دخول الأتيليه')),
            ),
            const SizedBox(height: 14),
            Text(
              l10n.tr('Create Your Atelier Profile', 'أنشئ ملفك في الأتيليه'),
              style: l10n.style(
                  AppTextStyles.displayMedium.copyWith(color: c.textPrimary)),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.tr(
                'Begin curating your smart wardrobe and bespoke outfit looks.',
                'ابدأ تنسيق خزانتك الذكية وإطلالاتك المخصصة.',
              ),
              style: l10n
                  .style(AppTextStyles.body.copyWith(color: c.textSecondary)),
            ),
            const SizedBox(height: 24),
            AtelierField(
              label: l10n.tr('Full Name', 'الاسم الكامل'),
              hint: l10n.tr('e.g. Elena Rostova', 'مثال: سارة المنصور'),
              icon: Icons.person_outline,
              controller: _name,
            ),
            const SizedBox(height: 16),
            AtelierField(
              label: l10n.tr('Email Address', 'البريد الإلكتروني'),
              hint: 'e.g. elena@example.com',
              icon: Icons.alternate_email,
              controller: _email,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            AtelierField(
              label: l10n.tr('Password', 'كلمة المرور'),
              hint: 'FashionCurator2025!',
              icon: Icons.lock_outline,
              controller: _password,
              obscure: _hidePassword,
              trailing: IconButton(
                icon: Icon(
                  _hidePassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: 19,
                  color: c.iconSecondary,
                ),
                onPressed: () =>
                    setState(() => _hidePassword = !_hidePassword),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                ...List.generate(
                  5,
                  (i) => Expanded(
                    child: Container(
                      height: 5,
                      margin: EdgeInsetsDirectional.only(end: i < 4 ? 5 : 0),
                      decoration: BoxDecoration(
                        color: i < strength ? c.accentStrong : c.border,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  strength >= 4
                      ? l10n.tr('STRONG', 'قوية')
                      : (strength >= 2
                          ? l10n.tr('FAIR', 'متوسطة')
                          : l10n.tr('WEAK', 'ضعيفة')),
                  style: l10n.caps
                      .copyWith(color: c.textSecondary, fontSize: 10),
                ),
              ],
            ),
            const SizedBox(height: 16),
            AtelierField(
              label: l10n.tr('Confirm Password', 'تأكيد كلمة المرور'),
              hint: 'FashionCurator2025!',
              icon: Icons.verified_user_outlined,
              controller: _confirm,
              obscure: _hidePassword,
              trailing: IconButton(
                icon: Icon(
                  _hidePassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: 19,
                  color: c.iconSecondary,
                ),
                onPressed: () =>
                    setState(() => _hidePassword = !_hidePassword),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 24,
                  height: 24,
                  child: Checkbox(
                    value: _agree,
                    onChanged: (v) => setState(() => _agree = v ?? false),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6)),
                    side: BorderSide(color: c.border, width: 1.4),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: l10n.style(
                          AppTextStyles.body.copyWith(color: c.textSecondary)),
                      children: [
                        TextSpan(
                            text: l10n.tr('I agree to StyliQ ', 'أوافق على ')),
                        TextSpan(
                          text: l10n.tr(
                              'Terms of Service', 'شروط خدمة StyliQ'),
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            decoration: TextDecoration.underline,
                            color: c.textPrimary,
                          ),
                        ),
                        TextSpan(text: l10n.tr(' and ', ' و')),
                        TextSpan(
                          text: l10n.tr('Privacy Policy', 'سياسة الخصوصية'),
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            decoration: TextDecoration.underline,
                            color: c.textPrimary,
                          ),
                        ),
                        const TextSpan(text: '.'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            BlocConsumer<AuthCubit, AuthState>(
              listener: (context, state) {
                if (state.status == AuthStatus.verificationRequired) {
                  Navigator.of(context).pushNamed('/verify-email');
                } else if (state.status == AuthStatus.authenticated) {
                  Navigator.of(context)
                      .pushNamedAndRemoveUntil('/home', (r) => false);
                } else if (state.status == AuthStatus.failure) {
                  showAuthFailure(context, state);
                }
              },
              builder: (context, state) => PillButton(
                label: state.status == AuthStatus.submitting
                    ? l10n.tr('Creating…', 'جارٍ الإنشاء…')
                    : l10n.tr('Create Account', 'إنشاء حساب'),
                showArrow: true,
                onPressed: _agree && state.status != AuthStatus.submitting
                    ? () {
                        if (_confirm.text.isNotEmpty &&
                            _password.text != _confirm.text) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(l10n.tr(
                                'Passwords do not match.',
                                'كلمتا المرور غير متطابقتين.',
                              )),
                            ),
                          );
                          return;
                        }
                        if (_name.text.trim().isNotEmpty) {
                          MockProfile.name = _name.text.trim();
                        }
                        if (_email.text.trim().isNotEmpty) {
                          MockProfile.email = _email.text.trim();
                        }
                        context.read<AuthCubit>().createAccount(
                              _name.text,
                              _email.text,
                              _password.text,
                            );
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
                  child: Text(
                    l10n.tr('OR CONTINUE WITH', 'أو المتابعة عبر'),
                    style: l10n.caps.copyWith(color: c.accentStrong),
                  ),
                ),
                Expanded(child: Divider(color: c.border)),
              ],
            ),
            const SizedBox(height: 20),
            PillButton(
              label: l10n.tr(
                  'Continue with Google', 'المتابعة باستخدام Google'),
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
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  l10n.tr('Already have an account? ', 'لديك حساب بالفعل؟ '),
                  style: l10n.style(
                      AppTextStyles.body.copyWith(color: c.textSecondary)),
                ),
                GestureDetector(
                  onTap: () => Navigator.of(context).pushNamed('/login'),
                  child: Text(
                    l10n.tr('Log In', 'تسجيل الدخول'),
                    style: l10n.style(
                        AppTextStyles.link.copyWith(color: c.textPrimary)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset(
                      'assets/images/auth_tailored.jpg',
                      width: 52,
                      height: 52,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Container(width: 52, height: 52, color: c.accent),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Icon(Icons.auto_awesome,
                              size: 12, color: c.accentStrong),
                          const SizedBox(width: 5),
                          Text(
                            l10n.tr('BESPOKE WARDROBE AI',
                                'ذكاء خزانة الملابس المخصص'),
                            style: l10n.caps.copyWith(color: c.accentStrong),
                          ),
                        ]),
                        const SizedBox(height: 4),
                        Text(
                          l10n.tr(
                            'Hyper-personalized styling suited to your silhouette',
                            'تنسيق فائق التخصيص يلائم إطلالتك وقوامك',
                          ),
                          style: l10n.style(AppTextStyles.body
                              .copyWith(color: c.textSecondary)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
