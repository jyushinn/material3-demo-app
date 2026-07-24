package com.example.m3_demo_app

import android.content.Intent
import android.os.Bundle
import android.provider.Settings
import android.widget.Toast
import androidx.lifecycle.setViewTreeLifecycleOwner
import androidx.savedstate.setViewTreeSavedStateRegistryOwner
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {
    private val SETTINGS_CHANNEL = "com.example.m3_demo_app/system_settings"

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        window.decorView.setViewTreeLifecycleOwner(this)
        window.decorView.setViewTreeSavedStateRegistryOwner(this)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        window.decorView.setViewTreeLifecycleOwner(this)
        window.decorView.setViewTreeSavedStateRegistryOwner(this)

        val registry = flutterEngine.platformViewsController.registry
        registry.registerViewFactory("expressive_compose_menu", ComposeMenuViewFactory(this))
        registry.registerViewFactory("expressive_compose_nav_rail", ComposeNavRailViewFactory(this))
        registry.registerViewFactory("expressive_compose_button_group", ComposeButtonGroupViewFactory(this))
        registry.registerViewFactory("expressive_compose_split_layout", ComposeSplitLayoutViewFactory(this))

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, SETTINGS_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "showToast" -> {
                    try {
                        val message = call.argument<String>("message") ?: "Android 原生 Toast 消息"
                        val isLong = call.argument<Boolean>("isLong") ?: false
                        val duration = if (isLong) Toast.LENGTH_LONG else Toast.LENGTH_SHORT
                        Toast.makeText(this, message, duration).show()
                        result.success(true)
                    } catch (e: Exception) {
                        result.error("TOAST_ERROR", e.localizedMessage, null)
                    }
                }
                "showNativeSnackbar" -> {
                    try {
                        val message = call.argument<String>("message") ?: "Android 原生 Snackbar 消息"
                        val view = window.decorView.findViewById<android.view.View>(android.R.id.content)
                        if (view != null) {
                            com.google.android.material.snackbar.Snackbar.make(view, message, com.google.android.material.snackbar.Snackbar.LENGTH_LONG).show()
                            result.success(true)
                        } else {
                            result.error("VIEW_NOT_FOUND", "Root view is null", null)
                        }
                    } catch (e: Exception) {
                        result.error("SNACKBAR_ERROR", e.localizedMessage, null)
                    }
                }
                "openDisplaySettings" -> {
                    try {
                        val intent = Intent(Settings.ACTION_DISPLAY_SETTINGS)
                        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                        startActivity(intent)
                        result.success(true)
                    } catch (e: Exception) {
                        result.error("INTENT_ERROR", e.localizedMessage, null)
                    }
                }
                "openAccessibilitySettings" -> {
                    try {
                        val intent = Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS)
                        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                        startActivity(intent)
                        result.success(true)
                    } catch (e: Exception) {
                        result.error("INTENT_ERROR", e.localizedMessage, null)
                    }
                }
                else -> result.notImplemented()
            }
        }
    }
}
