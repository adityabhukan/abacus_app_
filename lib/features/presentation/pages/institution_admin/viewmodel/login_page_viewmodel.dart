import 'package:abacus_app11/features/domain/repositories/auth_repository.dart';
import 'package:flutter/material.dart';


class InstitutionLoginViewModel extends ChangeNotifier {

  final AuthRepository repository =
      AuthRepository();

  bool isLoading = false;

  Future<Map<String, dynamic>> login({

    required String email,

    required String password,

  }) async {

    isLoading = true;

    notifyListeners();

    final response = await repository.login({

      "email": email,

      "password": password,

    });

    isLoading = false;

    notifyListeners();

    return response;

  }

}