import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class PlatformService {
  static const MethodChannel _channel = MethodChannel(
    'com.example.kuis_mola2/platform',
  );

  Future<String> getPlatformInfo() async {
    try {
      final result = await _channel.invokeMethod<String>('getPlatformInfo');
      final info = result ?? defaultTargetPlatform.name;
      developer.log(
        'Informasi platform berhasil diambil: $info',
        name: 'PlatformService',
      );
      return info;
    } on MissingPluginException {
      final fallback = kIsWeb ? 'Web' : defaultTargetPlatform.name;
      developer.log(
        'Channel native tidak tersedia, menggunakan info platform: $fallback',
        name: 'PlatformService',
      );
      return fallback;
    } catch (e, stackTrace) {
      developer.log(
        'Gagal mengambil informasi platform: $e',
        name: 'PlatformService',
        error: e,
        stackTrace: stackTrace,
        level: 1000,
      );
      throw Exception('Gagal mengambil informasi platform: $e');
    }
  }
}
