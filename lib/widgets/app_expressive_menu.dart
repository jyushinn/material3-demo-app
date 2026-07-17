import 'package:flutter/material.dart';

/// Reusable M3 Expressive Menu Anchor wrapper based on Figma specs:
/// - 16dp rounded corners (Expressive Large shape)
/// - surfaceContainerLow background color
/// - 3dp tonal elevation
/// - 4dp padding around menu items
class AppExpressiveMenu extends StatelessWidget {
  final List<Widget> menuChildren;
  final Widget Function(BuildContext context, MenuController controller, Widget? child) builder;
  final Offset? alignmentOffset;
  final double? cornerRadius;
  final double? elevation;
  final Color? backgroundColor;
  final bool hasBorder;
  final Size? maximumSize;

  const AppExpressiveMenu({
    super.key,
    required this.menuChildren,
    required this.builder,
    this.alignmentOffset,
    this.cornerRadius,
    this.elevation,
    this.backgroundColor,
    this.hasBorder = false,
    this.maximumSize,
  });

  static MenuStyle defaultStyle(BuildContext context, {
    double cornerRadius = 16.0,
    double elevation = 3.0,
    Color? backgroundColor,
    bool hasBorder = false,
    Size? maximumSize,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final bg = backgroundColor ?? colorScheme.surfaceContainerLow;

    return MenuStyle(
      backgroundColor: WidgetStatePropertyAll<Color>(bg),
      elevation: WidgetStatePropertyAll<double>(elevation),
      shape: WidgetStatePropertyAll<OutlinedBorder>(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cornerRadius),
          side: hasBorder
              ? BorderSide(color: colorScheme.outline, width: 1.5)
              : BorderSide.none,
        ),
      ),
      padding: const WidgetStatePropertyAll<EdgeInsetsGeometry>(
        EdgeInsets.symmetric(vertical: 4, horizontal: 4),
      ),
      maximumSize: maximumSize != null
          ? WidgetStatePropertyAll<Size>(maximumSize)
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final menuStyle = defaultStyle(
      context,
      cornerRadius: cornerRadius ?? 16.0,
      elevation: elevation ?? 3.0,
      backgroundColor: backgroundColor,
      hasBorder: hasBorder,
      maximumSize: maximumSize,
    );

    return MenuAnchor(
      style: menuStyle,
      alignmentOffset: alignmentOffset,
      builder: builder,
      menuChildren: menuChildren,
    );
  }
}

/// Reusable M3 Expressive Menu Item supporting 12dp tertiaryContainer
/// shape morphing for selected items and 4dp standard state.
class AppExpressiveMenuItem<T> extends StatelessWidget {
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final String? shortcutText;
  final VoidCallback? onPressed;
  final bool isSelected;
  final bool isDestructive;
  final Widget child;

  const AppExpressiveMenuItem({
    super.key,
    this.leadingIcon,
    this.trailingIcon,
    this.shortcutText,
    this.onPressed,
    this.isSelected = false,
    this.isDestructive = false,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final ButtonStyle style = isSelected
        ? MenuItemButton.styleFrom(
            backgroundColor: colorScheme.tertiaryContainer,
            foregroundColor: colorScheme.onTertiaryContainer,
            iconColor: colorScheme.onTertiaryContainer,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          )
        : MenuItemButton.styleFrom(
            foregroundColor: isDestructive ? colorScheme.error : colorScheme.onSurface,
            iconColor: isDestructive ? colorScheme.error : colorScheme.onSurfaceVariant,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          );

    Widget? effectiveTrailing = trailingIcon;
    if (shortcutText != null) {
      effectiveTrailing = Text(
        shortcutText!,
        style: theme.textTheme.labelLarge?.copyWith(
          color: isSelected
              ? colorScheme.onTertiaryContainer
              : (isDestructive ? colorScheme.error : colorScheme.onSurfaceVariant),
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      );
    }

    return MenuItemButton(
      style: style,
      leadingIcon: leadingIcon,
      trailingIcon: effectiveTrailing,
      onPressed: onPressed,
      child: child,
    );
  }
}

/// Reusable M3 Expressive Submenu Item
class AppExpressiveSubmenuItem extends StatelessWidget {
  final Widget? leadingIcon;
  final List<Widget> menuChildren;
  final Widget child;

  const AppExpressiveSubmenuItem({
    super.key,
    this.leadingIcon,
    required this.menuChildren,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final style = MenuItemButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    );

    return SubmenuButton(
      style: style,
      leadingIcon: leadingIcon,
      menuChildren: menuChildren,
      child: child,
    );
  }
}

/// Drop-in replacement for PopupMenuButton<T> styled with AppExpressiveMenu specs
class AppExpressivePopupMenuButton<T> extends StatelessWidget {
  final List<PopupMenuEntry<T>> Function(BuildContext context) itemBuilder;
  final ValueChanged<T>? onSelected;
  final T? initialValue;
  final Widget? icon;
  final String? tooltip;
  final bool enabled;
  final Offset offset;

  const AppExpressivePopupMenuButton({
    super.key,
    required this.itemBuilder,
    this.onSelected,
    this.initialValue,
    this.icon,
    this.tooltip,
    this.enabled = true,
    this.offset = Offset.zero,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return PopupMenuButton<T>(
      enabled: enabled,
      initialValue: initialValue,
      tooltip: tooltip,
      offset: offset,
      icon: icon,
      color: colorScheme.surfaceContainerLow,
      elevation: 3.0,
      shadowColor: Colors.black.withValues(alpha: 0.2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      onSelected: onSelected,
      itemBuilder: itemBuilder,
    );
  }
}

/// Drop-in replacement for DropdownMenu<T> styled with AppExpressiveMenu specs
class AppExpressiveDropdownMenu<T> extends StatelessWidget {
  final T? initialSelection;
  final ValueChanged<T?>? onSelected;
  final Widget? leadingIcon;
  final Widget? label;
  final List<DropdownMenuEntry<T>> dropdownMenuEntries;
  final double? width;
  final bool enableSearch;

  const AppExpressiveDropdownMenu({
    super.key,
    this.initialSelection,
    this.onSelected,
    this.leadingIcon,
    this.label,
    required this.dropdownMenuEntries,
    this.width,
    this.enableSearch = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return DropdownMenu<T>(
      initialSelection: initialSelection,
      onSelected: onSelected,
      leadingIcon: leadingIcon,
      label: label,
      width: width,
      enableSearch: enableSearch,
      menuStyle: MenuStyle(
        backgroundColor: WidgetStatePropertyAll<Color>(colorScheme.surfaceContainerLow),
        elevation: const WidgetStatePropertyAll<double>(3.0),
        shape: WidgetStatePropertyAll<OutlinedBorder>(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
        ),
        padding: const WidgetStatePropertyAll<EdgeInsetsGeometry>(
          EdgeInsets.symmetric(vertical: 4, horizontal: 4),
        ),
      ),
      dropdownMenuEntries: dropdownMenuEntries,
    );
  }
}
