package com.markalytics.bubblelevel

import android.content.Context
import android.view.LayoutInflater
import android.view.View
import android.widget.Button
import android.widget.TextView
import com.google.android.gms.ads.*
import com.google.android.gms.ads.nativead.MediaView
import com.google.android.gms.ads.nativead.NativeAd
import com.google.android.gms.ads.nativead.NativeAdOptions
import com.google.android.gms.ads.nativead.NativeAdView
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory

// ── PlatformViewFactory — Flutter registers this to create NativeAdView ──
class NativeAdViewFactory(
    private val messenger: BinaryMessenger
) : PlatformViewFactory(StandardMessageCodec.INSTANCE) {

    override fun create(context: Context, viewId: Int, args: Any?): PlatformView {
        val params = args as? Map<*, *>
        val adUnitId = params?.get("adUnitId") as? String
            ?: "ca-app-pub-3940256099942544/2247696110" // test native ad unit ID
        return FullScreenNativeAdView(context, viewId, adUnitId, messenger)
    }
}

// ── The actual native ad view ──
class FullScreenNativeAdView(
    private val context: Context,
    private val viewId: Int,
    private val adUnitId: String,
    messenger: BinaryMessenger
) : PlatformView {

    private val view: View = LayoutInflater.from(context)
        .inflate(R.layout.native_ad_full_screen, null)

    private var nativeAd: NativeAd? = null

    private val channel = MethodChannel(
        messenger,
        "native_ad_channel_$viewId"
    )

    init {
        loadAd()
    }

    private fun loadAd() {
        val adLoader = AdLoader.Builder(context, adUnitId)
            .forNativeAd { ad ->
                nativeAd = ad
                populateView(ad)
                // ✅ Notify Flutter that ad loaded successfully
                channel.invokeMethod("onAdLoaded", null)
            }
            .withAdListener(object : AdListener() {
                override fun onAdFailedToLoad(error: LoadAdError) {
                    // ✅ Notify Flutter that ad failed — Flutter can show skip button
                    channel.invokeMethod("onAdFailed", error.message)
                }
            })
            .withNativeAdOptions(
                NativeAdOptions.Builder()
                    .setMediaAspectRatio(NativeAdOptions.NATIVE_MEDIA_ASPECT_RATIO_LANDSCAPE)
                    .build()
            )
            .build()

        adLoader.loadAd(AdRequest.Builder().build())
    }

    private fun populateView(ad: NativeAd) {
        val adView = view.findViewById<NativeAdView>(R.id.native_ad_view)

        val headlineView = view.findViewById<TextView>(R.id.ad_headline)
        headlineView.text = ad.headline
        adView.headlineView = headlineView

        val bodyView = view.findViewById<TextView>(R.id.ad_body)
        bodyView.text = ad.body
        adView.bodyView = bodyView

        val advertiserView = view.findViewById<TextView>(R.id.ad_advertiser)
        advertiserView.text = ad.advertiser ?: "Ad"
        adView.advertiserView = advertiserView

        val ctaView = view.findViewById<Button>(R.id.ad_call_to_action)
        ctaView.text = ad.callToAction ?: "Learn More"
        adView.callToActionView = ctaView

        val mediaView = view.findViewById<MediaView>(R.id.ad_media)
        adView.mediaView = mediaView

        // ✅ Must be called last after all views are registered
        adView.setNativeAd(ad)
    }

    override fun getView(): View = view

    override fun dispose() {
        nativeAd?.destroy()
    }
}