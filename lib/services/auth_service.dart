import '../models/user.dart';
import '../data/preseeded_data.dart';

class AuthService {
  User? login(String username, String password) {
    try {
      return preSeededUsers.firstWhere(
        (u) => u.username == username && u.password == password,
      );
    } catch (e) {
      return null; // invalid credentials
    }
  }
}
