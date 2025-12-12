import 'package:flutter/widgets.dart';

 class BookmarkIconProvider extends ChangeNotifier {
  bool _isBookMarked = false;

  bool get isBookMarked => _isBookMarked;

  set isBookMarked(bool value) {
    _isBookMarked = value;
    notifyListeners();
  }
 }