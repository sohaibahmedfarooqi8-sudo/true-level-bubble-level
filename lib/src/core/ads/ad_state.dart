class AdState {
  AdState._();

  static bool isInterstitialActive = false;
  static bool _isInterstitialOnScreen = false;
  static bool _isNativeAdOnScreen = false;
  static DateTime? _lastInterstitialDismissTime;
  static const Duration _postDismissCooldown = Duration(seconds: 3);

  // ✅ Tracks whether the app was ACTUALLY backgrounded (a real `paused`
  // event) since the last resume -- NOT set for `inactive` transitions
  // like the notification shade or quick settings panel, which only
  // ever fire `inactive` -> `resumed` without a true pause in between.
  static bool _wasActuallyBackgrounded = false;

  static void onAppTrulyPaused() {
    _wasActuallyBackgrounded = true;
  }

  static void onNativeAdShowing() {
    _isNativeAdOnScreen = true;
    print('[AdState] Native Ad showing — App Open blocked');
  }

  static void onNativeAdDismissed() {
    _isNativeAdOnScreen = false;
    print('[AdState] Native Ad dismissed');
  }

  /// Call this on resume. Returns true only if a real pause happened
  /// since the last resume -- consumes (resets) the flag either way.
  static bool consumeWasActuallyBackgrounded() {
    final result = _wasActuallyBackgrounded;
    _wasActuallyBackgrounded = false;
    return result;
  }

  static void onInterstitialShowing() {
    isInterstitialActive = true;
    _isInterstitialOnScreen = true;
    print('[AdState] Interstitial showing — App Open blocked');
  }

  static void onInterstitialDismissed() {
    isInterstitialActive = false;
    _isInterstitialOnScreen = false;
    _lastInterstitialDismissTime = DateTime.now();
    print('[AdState] Interstitial dismissed — cooldown started');
  }

  static void onAppPausedDuringInterstitial() {
    if (_isInterstitialOnScreen) {
      isInterstitialActive = true;
      print(
        '[AdState] App paused during interstitial — App Open blocked on resume',
      );
    }
  }

  static void onAppResumed() {
    if (_isInterstitialOnScreen) {
      isInterstitialActive = true;
      print('[AdState] Resumed with interstitial still on screen — blocked');
    }
  }

  static bool get canShowAppOpenAd {
    if (isInterstitialActive) return false;
    if (_isInterstitialOnScreen) return false;
    if (_isNativeAdOnScreen) return false;

    if (_lastInterstitialDismissTime != null) {
      final elapsed = DateTime.now().difference(_lastInterstitialDismissTime!);
      if (elapsed < _postDismissCooldown) {
        print('[AdState] App Open blocked — cooldown active');
        return false;
      }
    }
    return true;
  }
}
