// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:path_provider/path_provider.dart';

/// Set your widget name, define your parameter, and then add the boilerplate
/// code using the `</>` button on the right!
class SplashGifWidget extends StatefulWidget {
  const SplashGifWidget({
    super.key,
    this.width,
    this.height,
    required this.imageUrl,
    required this.version,
  });

  final double? width;
  final double? height;
  final String imageUrl;
  final String version;

  @override
  State<SplashGifWidget> createState() => _SplashGifWidgetState();
}

class _SplashGifWidgetState extends State<SplashGifWidget> {
  File? _gifFile;

  static const String cacheKey = "quickart_splash";
  static const String nextCacheKey = "quickart_splash_next";

  @override
  void initState() {
    super.initState();
    _loadGif();
  }

  Future<void> _loadGif() async {
    final cacheManager = DefaultCacheManager();

    // Next launch: promote the image downloaded in the previous session.
    await _promoteNextCache(cacheManager);

    // Show the current cached image immediately.
    final cached = await cacheManager.getFileFromCache(cacheKey);
    final hadCache = cached != null && await cached.file.exists();

    if (hadCache && mounted) {
      final displayFile = await _copyForDisplay(cached.file);
      if (!mounted) return;
      setState(() {
        _gifFile = displayFile;
      });
    }

    // Download the latest URL in the background and keep it for the next start.
    try {
      // final url = "${widget.imageUrl}?v=${widget.version}";
      final w = (widget.width ?? 0).round();
      final h = (widget.height ?? 0).round();
      final url =
          "${widget.imageUrl}?width=$w&height=$h&quality=100&v=${getCurrentTimestamp.millisecondsSinceEpoch.toString()}";

      print("G1----gif---->$url");
      final downloaded = await cacheManager.downloadFile(
        url,
        key: nextCacheKey,
        force: true,
      );

      if (!mounted) return;

      if (!hadCache) {
        // First launch has no old cache, so show and store the new image now.
        await _storeAsCurrentCache(cacheManager, downloaded.file);
        final displayFile = await _copyForDisplay(downloaded.file);
        if (!mounted) return;
        setState(() {
          _gifFile = displayFile;
        });
      } else {
        // Old image is already on screen from a display copy, so the
        // previous cache can be removed. The new file stays in next cache
        // until the next app start.
        await cacheManager.removeFile(cacheKey);
      }
    } catch (_) {
      // Keep showing the old cache if the background download fails.
    }
  }

  Future<void> _promoteNextCache(CacheManager cacheManager) async {
    final nextCached = await cacheManager.getFileFromCache(nextCacheKey);
    if (nextCached == null || !await nextCached.file.exists()) {
      return;
    }

    await _storeAsCurrentCache(cacheManager, nextCached.file);
    await cacheManager.removeFile(nextCacheKey);
  }

  Future<void> _storeAsCurrentCache(
    CacheManager cacheManager,
    File source,
  ) async {
    await cacheManager.removeFile(cacheKey);
    await cacheManager.putFileStream(
      widget.imageUrl,
      source.openRead(),
      key: cacheKey,
      fileExtension: _fileExtension(widget.imageUrl),
    );
  }

  Future<File> _copyForDisplay(File source) async {
    final tempDir = await getTemporaryDirectory();
    final displayFile = File(
      '${tempDir.path}/quickart_splash_display.${_fileExtension(widget.imageUrl)}',
    );
    if (await displayFile.exists()) {
      await displayFile.delete();
    }
    return source.copy(displayFile.path);
  }

  String _fileExtension(String url) {
    final path = Uri.tryParse(url)?.path.toLowerCase() ?? '';
    if (path.endsWith('.png')) return 'png';
    if (path.endsWith('.jpg') || path.endsWith('.jpeg')) return 'jpg';
    if (path.endsWith('.webp')) return 'webp';
    return 'gif';
  }

  @override
  Widget build(BuildContext context) {
    if (_gifFile != null) {
      return Image.file(
        _gifFile!,
        width: widget.width ?? double.infinity,
        height: widget.height ?? double.infinity,
        fit: BoxFit.fill,
        gaplessPlayback: true,
      );
    }

    return CachedNetworkImage(
      imageUrl: widget.imageUrl,
      width: widget.width ?? double.infinity,
      height: widget.height ?? double.infinity,
      fit: BoxFit.cover,
      // placeholder: (_, __) => Image.asset(
      //   "assets/images/splash_logon.png",
      //   fit: BoxFit.fill,
      // ),
      // errorWidget: (_, __, ___) => Image.asset(
      //   "assets/images/QuicKart_New_Final.png",
      //   fit: BoxFit.fill,
      // ),
    );
  }
}
