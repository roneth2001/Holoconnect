// lib/services/user_session.dart
import 'package:holoconnect_app/features/auth/models/auth_models.dart';

class UserSession {
  UserSession._internal();

  static final UserSession instance = UserSession._internal();

  AuthModel? _currentUser;

  AuthModel? get currentUser => _currentUser;

  bool get isLoggedIn => _currentUser != null;

  // Set current logged-in user
  void setUser(AuthModel user) {
    _currentUser = user;
  }

  // Clear user session (on logout)
  void clear() {
    _currentUser = null;
  }

  // Convenience: update partial fields
  void updateUser(AuthModel updated) {
    _currentUser = updated;
  }
}
