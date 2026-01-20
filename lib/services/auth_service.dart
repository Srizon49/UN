import '../models/user_model.dart';

class AuthService {
  static UserModel? currentUser;

  static void login(String email, String role) {
    currentUser = UserModel(email: email, role: role);
  }

  static void logout() {
    currentUser = null;
  }
}
