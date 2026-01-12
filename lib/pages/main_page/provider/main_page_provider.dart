import 'package:flutter/material.dart';

class Mainpageprovider with ChangeNotifier {
  int _selectedtabindex = 0;
  int getselectedtab() {
    return _selectedtabindex;
  }

  void settab(int tabindex) {
    _selectedtabindex = tabindex;
    notifyListeners();
  }
}
