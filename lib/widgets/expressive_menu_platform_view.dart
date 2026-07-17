import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'web_menu_stub.dart' if (dart.library.html) 'web_menu_real.dart';

class ExpressiveMenuPlatformView extends StatefulWidget {
  const ExpressiveMenuPlatformView({super.key});

  @override
  State<ExpressiveMenuPlatformView> createState() => _ExpressiveMenuPlatformViewState();
}

class _ExpressiveMenuPlatformViewState extends State<ExpressiveMenuPlatformView> {
  static bool _webRegistered = false;

  @override
  void initState() {
    super.initState();
    if (kIsWeb && !_webRegistered) {
      registerWebExpressiveMenuFactory();
      registerWebExpressiveNavRailFactory();
      registerWebExpressiveButtonGroupFactory();
      _webRegistered = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (kIsWeb) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              children: [
                Icon(Icons.web_asset, color: theme.colorScheme.primary, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Web Native PlatformViews (HtmlElementView)',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          // Menu
          const SizedBox(
            height: 300,
            child: HtmlElementView(viewType: 'expressive_m3_menu'),
          ),
          const SizedBox(height: 24),
          // Navigation Rail
          const SizedBox(
            height: 340,
            child: HtmlElementView(viewType: 'expressive_m3_nav_rail'),
          ),
          const SizedBox(height: 24),
          // Button Groups
          const SizedBox(
            height: 360,
            child: HtmlElementView(viewType: 'expressive_m3_button_group'),
          ),
        ],
      );
    } else if (defaultTargetPlatform == TargetPlatform.android) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              children: [
                Icon(Icons.android, color: theme.colorScheme.primary, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Android Native PlatformViews (Jetpack Compose)',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 250,
            child: AndroidView(
              viewType: 'expressive_compose_menu',
              layoutDirection: TextDirection.ltr,
              creationParams: {},
              creationParamsCodec: StandardMessageCodec(),
            ),
          ),
          const SizedBox(height: 20),
          const SizedBox(
            height: 320,
            child: AndroidView(
              viewType: 'expressive_compose_nav_rail',
              layoutDirection: TextDirection.ltr,
              creationParams: {},
              creationParamsCodec: StandardMessageCodec(),
            ),
          ),
          const SizedBox(height: 20),
          const SizedBox(
            height: 280,
            child: AndroidView(
              viewType: 'expressive_compose_button_group',
              layoutDirection: TextDirection.ltr,
              creationParams: {},
              creationParamsCodec: StandardMessageCodec(),
            ),
          ),
        ],
      );
    }

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          children: [
            Icon(Icons.widgets_outlined, size: 36),
            SizedBox(height: 8),
            Text('PlatformView Expressive Components Suite Bridge'),
            SizedBox(height: 4),
            Text(
              'Run on Web (Chrome) or Android device to see native PlatformView embedding in action.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
