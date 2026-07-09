package com.markalytics.bubblelevel

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // ✅ Register native ad view factory
        flutterEngine.platformViewsController.registry.registerViewFactory(
            "full_screen_native_ad",
            NativeAdViewFactory(flutterEngine.dartExecutor.binaryMessenger)
        )
    }
}