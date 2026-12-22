import 'package:flutter/foundation.dart';

import '../../providers/data_provider.dart';

class SplashViewModel extends ChangeNotifier {
  SplashViewModel(this._dataProvider);

  final DataProvider _dataProvider;
  bool _isLoading = false;
  bool _hasError = false;
  bool _disposed = false;

  bool get hasError => _hasError;

  Future<void> initialize() async {
    if (_isLoading) return;
    _isLoading = true;
    _hasError = false;
    notifyListeners();
    try {
      await _dataProvider.initialize();
    } catch (_) {
      _hasError = true;
    } finally {
      _isLoading = false;
      if (!_disposed) notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
