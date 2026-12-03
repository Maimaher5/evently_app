import 'package:flutter/cupertino.dart';

class HomeProvider extends ChangeNotifier {
  int tapIndex = 0;

  void changeTapIndex(int index) {
    tapIndex = index;
    notifyListeners();
  }
}
