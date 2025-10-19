import 'package:flutter/foundation.dart';
import '../api/get_user_details.dart';
import '../model/user_details_model.dart';

class UserViewModel extends ChangeNotifier {
  final UserRepository _repository = UserRepository();

  List<Details> _users = [];
  bool _loading = false;
  String? _error;

  List<Details> get users => _users;
  bool get loading => _loading;
  String? get error => _error;
  Future<void> fetchUsers() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _users = await _repository.fetchUsers();
    } catch (e) {
      _error = e.toString();
    }
    _loading = false;
    notifyListeners();
  }
  void toggleFavorite(int index) {
    _users[index].favorite = !_users[index].favorite;
    notifyListeners();
  }
  void toggleFavoriteByDetail(Details detail) {
    final index = _users.indexWhere((e) => e.picture == detail.picture);
    if (index != -1) {
      toggleFavorite(index);
    }
  }
}
