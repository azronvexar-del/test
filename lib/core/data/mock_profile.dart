/// Demo values for the profile fields that have no backend yet.
///
/// Name, email and photo now come from the signed-in Firebase account (see
/// `CurrentUser`); handle, phone, styling bias and city are still local
/// placeholders until a profile service exists.
class MockProfile {
  MockProfile._();

  static String name = 'Alexandra Vance';
  static String handle = '@alexandravance';
  static String email = 'alexandra.vogue@atelier.com';
  static String phone = '+1 (555) 382-9014';
  static String bias = 'Feminine';
  static String city = 'Paris, France';
}
