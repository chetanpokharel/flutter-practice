

import 'package:my_app/model/user_model.dart' show UserModel;

class LoginRepository {
  Future<UserModel> login(String username, String password) async {
    // Simulate a network request
    await Future.delayed(Duration(seconds: 2));

    // For demonstration purposes, we will return a hardcoded user
    if (username == 'admin' && password == 'password') {
      final serverReply = {'user_id': 1, 'user_name': 'Admin User'};
      return UserModel.fromJson(serverReply);
     
    } else {
      throw Exception('Invalid username or password');
    }
  }
}