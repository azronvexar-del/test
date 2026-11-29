import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLanguageKey = 'styliq_is_arabic';

/// EN / العربية toggle.
/// Persists the selection across app restarts.
class LocaleCubit extends Cubit<bool> {
  LocaleCubit(SharedPreferences prefs)
      : _prefs = prefs,
        super(prefs.getBool(_kLanguageKey) ?? false);
  // false = English (LTR), true = Arabic (RTL)

  final SharedPreferences _prefs;

  bool get isArabic => state;

  void toggle() {
    final next = !state;
    emit(next);
    _prefs.setBool(_kLanguageKey, next);
  }

  void setArabic(bool value) {
    if (state != value) {
      emit(value);
      _prefs.setBool(_kLanguageKey, value);
    }
  }
}
