package com.example.m3_demo_app

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val registry = flutterEngine.platformViewsController.registry
        registry.registerViewFactory("expressive_compose_menu", ComposeMenuViewFactory())
        registry.registerViewFactory("expressive_compose_nav_rail", ComposeNavRailViewFactory())
        registry.registerViewFactory("expressive_compose_button_group", ComposeButtonGroupViewFactory())
    }
}
