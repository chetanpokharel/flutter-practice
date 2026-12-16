import 'package:flutter/material.dart';
import 'package:my_app/repository/login_repository.dart';
import 'package:my_app/model/user_model.dart';

class LoginViewModel extends ChangeNotifier {
  final LoginRepository _repo = LoginRepository();

  final TextEditingController userNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final ValueNotifier<bool> obscureText = ValueNotifier<bool>(true);

  bool _loading = false;
  bool get loading => _loading;

  UserModel? user;
  String? errorMessage;

  void setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  void onEyePressed() {
    obscureText.value = !obscureText.value;
  }

  Future<bool> getLogin() async {
    setLoading(true);
    errorMessage = null;

    try {
      user = await _repo.login(
        userNameController.text.trim(),
        passwordController.text,
      );
      passwordController.clear();
      return true;
    } catch (error) {
      errorMessage = error.toString().replaceFirst('Exception: ', '');
      return false;
    } finally {
      setLoading(false);
    }
  }

  @override
  void dispose() {
    userNameController.dispose();
    passwordController.dispose();
    obscureText.dispose();
    super.dispose();
  }
}