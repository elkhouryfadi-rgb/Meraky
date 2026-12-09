import '../models/user_model.dart';

class HomeController {
  UserModel getUser() {
    return UserModel(name: 'Joy', jobTitle: 'Flutter Developer');
  }
}