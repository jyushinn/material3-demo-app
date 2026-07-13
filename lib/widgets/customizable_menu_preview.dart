import 'package:flutter/material.dart';
import 'menu_customizer_controls.dart';

class CustomizableMenuPreview extends StatefulWidget {
  final MenuCustomizerConfig config;

  const CustomizableMenuPreview({
    super.key,
    required this.config,
  });

  @override
  State<CustomizableMenuPreview> createState() => _CustomizableMenuPreviewState();
}

class _CustomizableMenuPreviewState extends State<CustomizableMenuPreview> {
  bool _embeddedSwitchValue = true;
  String _lastActionText = 'Tap button below to open menu';

  Color _resolveSurfaceColor(ThemeData theme) {
    switch (widget.config.surfaceColor) {
      case SurfaceColorPreset.primaryContainer:
        return theme.colorScheme.primaryContainer;
      case SurfaceColorPreset.surfaceVariant:
        return theme.colorScheme.surfaceContainerHighest;
      case SurfaceColorPreset.surfaceContainerHighest:
        return theme.colorScheme.surfaceContainerHighest;
      case SurfaceColorPreset.surface:
      default:
        return theme.colorScheme.surface;
    }
  }

  void _logAction(String action) {
    setState(() {
      _lastActionText = 'Triggered: $action';
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final surfaceColor = _resolveSurfaceColor(theme);

    // Build Style for MenuAnchor
    final menuStyle = MenuStyle(
      backgroundColor: WidgetStatePropertyAll<Color>(surfaceColor),
      elevation: WidgetStatePropertyAll<double>(widget.config.elevation),
      shape: WidgetStatePropertyAll<OutlinedBorder>(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(widget.config.cornerRadius),
          side: widget.config.hasBorder
              ? BorderSide(color: theme.colorScheme.outline, width: 1.5)
              : BorderSide.none,
        ),
      ),
      padding: widget.config.isDense
          ? const WidgetStatePropertyAll<EdgeInsetsGeometry>(EdgeInsets.symmetric(vertical: 4))
          : null,
      maximumSize: widget.config.limitMaxHeight
          ? const WidgetStatePropertyAll<Size>(Size(300, 180))
          : null,
    );

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Live Menu Target (Target Preview Area)',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Observe how the popup transforms live based on dashboard settings.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),

            // Live MenuAnchor Target
            MenuAnchor(
              style: menuStyle,
              alignmentOffset: Offset(widget.config.offsetX, widget.config.offsetY),
              builder: (BuildContext context, MenuController controller, Widget? child) {
                return FilledButton.icon(
                  onPressed: () {
                    if (controller.isOpen) {
                      controller.close();
                    } else {
                      controller.open();
                    }
                  },
                  icon: const Icon(Icons.menu_open),
                  label: const Text('Open Custom Android Menu'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                );
              },
              menuChildren: [
                MenuItemButton(
                  leadingIcon: widget.config.showLeadingIcons ? const Icon(Icons.edit_outlined) : null,
                  trailingIcon: widget.config.showTrailingShortcuts
                      ? Text('Ctrl+E', style: theme.textTheme.bodySmall)
                      : null,
                  onPressed: () => _logAction('Edit Item'),
                  child: const Text('Edit Item'),
                ),
                MenuItemButton(
                  leadingIcon: widget.config.showLeadingIcons ? const Icon(Icons.content_copy) : null,
                  trailingIcon: widget.config.showTrailingShortcuts
                      ? Text('Ctrl+C', style: theme.textTheme.bodySmall)
                      : null,
                  onPressed: () => _logAction('Copy Link'),
                  child: const Text('Copy Link'),
                ),

                if (widget.config.hasSubmenu)
                  SubmenuButton(
                    leadingIcon: widget.config.showLeadingIcons ? const Icon(Icons.share_outlined) : null,
                    menuChildren: [
                      MenuItemButton(
                        leadingIcon: widget.config.showLeadingIcons ? const Icon(Icons.email_outlined) : null,
                        onPressed: () => _logAction('Share via Email'),
                        child: const Text('Share via Email'),
                      ),
                      MenuItemButton(
                        leadingIcon: widget.config.showLeadingIcons ? const Icon(Icons.message_outlined) : null,
                        onPressed: () => _logAction('Share via SMS'),
                        child: const Text('Share via SMS'),
                      ),
                    ],
                    child: const Text('Share Options'),
                  ),

                if (widget.config.hasEmbeddedSwitch)
                  MenuItemButton(
                    leadingIcon: widget.config.showLeadingIcons ? const Icon(Icons.notifications_active_outlined) : null,
                    closeOnActivate: false,
                    onPressed: () {
                      setState(() {
                        _embeddedSwitchValue = !_embeddedSwitchValue;
                      });
                      _logAction('Notifications toggle: $_embeddedSwitchValue');
                    },
                    trailingIcon: Switch(
                      value: _embeddedSwitchValue,
                      onChanged: (bool val) {
                        setState(() {
                          _embeddedSwitchValue = val;
                        });
                        _logAction('Notifications toggle: $val');
                      },
                    ),
                    child: const Text('Notifications'),
                  ),

                if (widget.config.hasDisabledItem)
                  MenuItemButton(
                    leadingIcon: widget.config.showLeadingIcons ? const Icon(Icons.block) : null,
                    onPressed: null, // Disabled
                    child: const Text('Disabled Action'),
                  ),

                if (widget.config.limitMaxHeight) ...[
                  MenuItemButton(
                    leadingIcon: widget.config.showLeadingIcons ? const Icon(Icons.download) : null,
                    onPressed: () => _logAction('Download Extra Item 1'),
                    child: const Text('Extra Scroll Item 1'),
                  ),
                  MenuItemButton(
                    leadingIcon: widget.config.showLeadingIcons ? const Icon(Icons.archive) : null,
                    onPressed: () => _logAction('Archive Extra Item 2'),
                    child: const Text('Extra Scroll Item 2'),
                  ),
                ],
              ],
            ),

            const SizedBox(height: 20),

            // Live Status Text
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: theme.colorScheme.secondaryContainer.withOpacity(0.4),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                _lastActionText,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSecondaryContainer,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
