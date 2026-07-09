import 'package:abacus_app11/features/domain/repositories/auth_repository.dart';
import 'package:flutter/foundation.dart';

class SignupViewModel extends ChangeNotifier {
  final AuthRepository repository = AuthRepository();

  bool isLoading = false;

  Future<Map<String, dynamic>> signup({
  required String firstName,
  required String lastName,
  required String email,
  required String password,
  required String instituteId,
}) async {
  isLoading = true;
  notifyListeners();

  try {
    final response = await repository.register({
      "firstName": firstName.trim(),
      "lastName": lastName.trim(),
      "email": email.trim(),
      "password": password.trim(),
      "instituteId": instituteId.trim(),
    });

    return response;
  } catch (e) {
    return {
      "success": false,
      "message": e.toString(),
    };
  } finally {
    isLoading = false;
    notifyListeners();
  }
}
}