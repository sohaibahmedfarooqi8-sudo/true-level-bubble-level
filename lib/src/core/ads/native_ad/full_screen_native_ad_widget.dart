import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

/// Renders a full-screen Google Native Ad using a Platform View.
/// The actual ad UI is drawn by Android's NativeAdView in Kotlin,
/// not by Flutter — ensuring it's a real, Google-compliant native ad.
class FullScreenNativeAdWidget extends StatefulWidget {
  final String adUnitId;
  final VoidCallback? onAdLoaded;
  final VoidCallback? onAdFailed;

  const FullScreenNativeAdWidget({
    super.key,
    required this.adUnitId,
    this.onAdLoaded,
    this.onAdFailed,
  });

  @override
  State<FullScreenNativeAdWidget> createState() =>
      _FullScreenNativeAdWidgetState();
}

class _FullScreenNativeAdWidgetState extends State<FullScreenNativeAdWidget> {
  MethodChannel? _channel;

  void _onPlatformViewCreated(int viewId) {
    _channel = MethodChannel('native_ad_channel_$viewId');
    _channel!.setMethodCallHandler((call) async {
      switch (call.method) {
        case 'onAdLoaded':
          widget.onAdLoaded?.call();
          break;
        case 'onAdFailed':
          print('[NativeAd] Failed: ${call.arguments}');
          widget.onAdFailed?.call();
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Only Android is supported — iOS would need separate implementation
    if (defaultTargetPlatform != TargetPlatform.android) {
      return const SizedBox.shrink();
    }

    return AndroidView(
      viewType: 'full_screen_native_ad',
      creationParams: {'adUnitId': widget.adUnitId},
      creationParamsCodec: const StandardMessageCodec(),
      onPlatformViewCreated: _onPlatformViewCreated,
      gestureRecognizers: const <Factory<OneSequenceGestureRecognizer>>{},
    );
  }
}
