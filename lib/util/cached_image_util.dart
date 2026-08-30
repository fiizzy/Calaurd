import 'dart:io';

import 'package:flutter_cache_manager/flutter_cache_manager.dart';

/// Utility for accessing processed images that are already cached locally.
class CachedImageUtil {
  CachedImageUtil._();

  /// Returns a local [File] for [url] without re-downloading it when the
  /// image has already been cached by [CacheManager].
  static Future<File> downloadCachedImage(String url, {String? key}) {
    return CacheManager().getFile(url: url, key: key ?? url);
  }
}
