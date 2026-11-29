/// Mutable in-memory mock of the signed-in user's profile.
/// UI-only demo state — the team replaces this with their auth/profile
/// repository when real services are wired in.
class MockProfile {
  MockProfile._();

  static String name = 'Alexandra Vance';
  static String handle = '@alexandravance';
  static String email = 'alexandra.vogue@atelier.com';
  static String phone = '+1 (555) 382-9014';
  static String bias = 'Feminine';
  static String city = 'Paris, France';
}
