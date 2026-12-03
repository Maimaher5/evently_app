import 'package:evantly_app/model/my_user.dart';
import 'package:flutter/cupertino.dart';

class UserProvider extends ChangeNotifier{
  MyUser? currentUser ;

  void UpdatedUsre(MyUser newUser){
    currentUser = newUser ;
    notifyListeners();
  }
}