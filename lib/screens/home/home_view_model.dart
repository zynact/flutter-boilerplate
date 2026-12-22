import 'package:flutter/foundation.dart';

import '../../providers/data_provider.dart';

class HomeViewModel extends ChangeNotifier {
  HomeViewModel(this._dataProvider);

  final DataProvider _dataProvider;
  bool _isSigningOut = false;
  bool _disposed = false;

  bool get isSigningOut => _isSigningOut;

  Future<void> signOut() async {
    if (_isSigningOut) return;
    _isSigningOut = true;
    notifyListeners();
    try {
      await _dataProvider.endSession();
    } finally {
      _isSigningOut = false;
      if (!_disposed) notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
