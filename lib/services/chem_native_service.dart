import 'dart:convert';

import 'package:flutter/services.dart';

class ChemNativeService {
  static const MethodChannel _channel = MethodChannel('sykaung/native');

  static Future<Map<String, dynamic>?> loadState() async {
    try {
      final raw = await _channel.invokeMethod<String>('loadState');
      if (raw == null || raw.isEmpty) return null;
      final decoded = jsonDecode(raw);
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (_) {
      return null;
    }
  }

  static Future<void> saveState(Map<String, dynamic> data) async {
    try {
      await _channel.invokeMethod<bool>('saveState', {
        'json': jsonEncode(data),
      });
    } catch (_) {
      // Safe fallback during tests.
    }
  }

  static Future<void> exitApp() async {
    try {
      await _channel.invokeMethod<bool>('exitApp');
    } catch (_) {
      await SystemNavigator.pop();
    }
  }
}
