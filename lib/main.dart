import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/locale/locale_cubit.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_cubit.dart';
import 'core/widgets/styliq_widgets.dart';
import 'features/auth/cubit/auth_cubit.dart';
import 'features/auth/data/mock_auth_repository.dart';
import 'features/auth/screens/auth_welcome_screen.dart';
import 'features/auth/screens/create_account_screen.dart';
import 'features/auth/screens/email_verification_screen.dart';
import 'features/auth/screens/forgot_password_screen.dart';
import 'features/auth/screens/guest_mode_screen.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/entry/screens/onboarding_screen.dart';
import 'features/entry/screens/splash_screen.dart';
import 'features/entry/screens/welcome_screen.dart';
import 'features/home/screens/home_screen.dart';
import 'features/profile/screens/profile_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
  final prefs = await SharedPreferences.getInstance();
  registerProfileScreenFactory(() => const ProfileScreen());
  runApp(StyliQApp(prefs: prefs));

}

class StyliQApp extends StatelessWidget {
  const StyliQApp({super.key, required this.prefs});
  final SharedPreferences prefs;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => LocaleCubit(prefs)),
        BlocProvider(create: (_) => ThemeCubit(prefs)),
        BlocProvider(create: (_) => AuthCubit(MockAuthRepository())),
      ],
      child: const _AppView(),
    );
  }
}

class _AppView extends StatefulWidget {
  const _AppView();

  @override
  State<_AppView> createState() => _AppViewState();
}

class _AppViewState extends State<_AppView> {
  // Stable key: Navigator is never recreated on theme/locale change.
  final _navKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    final isArabic = context.watch<LocaleCubit>().state;
    final themeId  = context.watch<ThemeCubit>().state;
    final theme    = AppTheme.build(themeId);

    return MaterialApp(
      title: 'StyliQ',
      debugShowCheckedModeBanner: false,
      navigatorKey: _navKey,
      theme: theme,
      locale: isArabic ? const Locale('ar') : const Locale('en'),
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // Directionality wraps every route automatically.
      builder: (context, child) => Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: child!,
      ),
      initialRoute: '/',
      routes: {
        '/':                (_) => const SplashScreen(),
        '/welcome':         (_) => const WelcomeScreen(),
        '/onboarding':      (_) => const OnboardingScreen(),
        '/auth-welcome':    (_) => const AuthWelcomeScreen(),
        '/create-account':  (_) => const CreateAccountScreen(),
        '/login':           (_) => const LoginScreen(),
        '/guest':           (_) => const GuestModeScreen(),
        '/verify-email':    (_) => const EmailVerificationScreen(),
        '/forgot-password': (_) => const ForgotPasswordScreen(),
        '/home':            (_) => const HomeScreen(),
      },
    );
  }
}
