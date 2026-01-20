class AppRegex {
  static final RegExp email =
  RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$');

  // easier but still valid
  static final RegExp password =
  RegExp(r'^.{6,}$'); // minimum 6 characters
}
