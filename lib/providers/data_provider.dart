import 'package:flutter/foundation.dart';

import '../common/constants/secure_storage_keys.dart';
import '../common/globals.dart';
import '../core/errors/app_exception.dart';
import '../models/session_tokens.dart';

typedef RefreshSession = Future<SessionTokens> Function(String refreshToken);

class DataProvider extends ChangeNotifier {
  DataProvider({this.refreshSession});

  final RefreshSession? refreshSession;
  SessionTokens? _session;
  bool _initialized = false;
  bool _disposed = false;
  int _sessionId = 0;
  Future<void> _storageQueue = Future.value();
  Future<String?>? _refreshing;

  bool get isInitialized => _initialized;
  bool get isAuthenticated => _session != null;
  String? get accessToken => _session?.accessToken;
  int get sessionId => _sessionId;

  Future<void> initialize() => _withStorage(() async {
    if (_initialized) return;
    final accessToken = await secureStorage.read(key: accessTokenKey);
    final refreshToken = await secureStorage.read(key: refreshTokenKey);
    if (accessToken != null && accessToken.isNotEmpty) {
      _session = (accessToken: accessToken, refreshToken: refreshToken);
    }
    _initialized = true;
    _notify();
  });

  Future<void> startSession(SessionTokens tokens) => _withStorage(() async {
    if (tokens.accessToken.isEmpty) {
      throw const AuthException('Missing access token.');
    }
    await _saveTokens(tokens);
    _sessionId++;
    _refreshing = null;
    _session = tokens;
    _initialized = true;
    _notify();
  });

  Future<void> endSession() => _withStorage(_clearSession);

  /// Reuse a refresh already in progress or a token refreshed by another request.
  Future<String?> refreshAccessToken(String failedToken, int sessionId) async {
    if (sessionId != _sessionId || _session == null) return null;
    if (accessToken != failedToken) return accessToken;
    final pending = _refreshing;
    if (pending != null) return pending;

    final operation = _refresh(sessionId);
    _refreshing = operation;
    try {
      return await operation;
    } finally {
      if (identical(_refreshing, operation)) _refreshing = null;
    }
  }

  Future<String?> _refresh(int sessionId) async {
    final refreshToken = _session?.refreshToken;
    final refresh = refreshSession;
    try {
      if (refreshToken == null || refresh == null) {
        throw const AuthException('Session expired.');
      }
      final tokens = await refresh(refreshToken);
      if (tokens.accessToken.isEmpty) {
        throw const AuthException('Missing access token.');
      }
      await _withStorage(() async {
        if (sessionId != _sessionId) return;
        await _saveTokens(tokens);
        _session = tokens;
      });
      return sessionId == _sessionId ? accessToken : null;
    } on AuthException {
      await _withStorage(() async {
        if (sessionId == _sessionId) await _clearSession();
      });
      return null;
    }
  }

  Future<void> _saveTokens(SessionTokens tokens) async {
    try {
      if (tokens.refreshToken == null) {
        await secureStorage.delete(key: refreshTokenKey);
      } else {
        await secureStorage.write(
          key: refreshTokenKey,
          value: tokens.refreshToken,
        );
      }
      await secureStorage.write(key: accessTokenKey, value: tokens.accessToken);
    } catch (_) {
      await _clearSession();
      rethrow;
    }
  }

  Future<void> _clearSession() async {
    _sessionId++;
    _session = null;
    _refreshing = null;
    _notify();
    try {
      await secureStorage.delete(key: accessTokenKey);
    } finally {
      await secureStorage.delete(key: refreshTokenKey);
    }
  }

  Future<void> _withStorage(Future<void> Function() action) {
    final operation = _storageQueue.then((_) => action());
    _storageQueue = operation.then<void>(
      (_) {},
      onError: (Object error, StackTrace stackTrace) {},
    );
    return operation;
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
