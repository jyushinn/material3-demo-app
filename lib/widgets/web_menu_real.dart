import 'dart:async';
import 'dart:html' as html;
import 'dart:ui_web' as ui_web;

export 'web_nav_rail_real.dart';
export 'web_button_group_real.dart';

void registerWebExpressiveMenuFactory() {
  ui_web.platformViewRegistry.registerViewFactory(
    'expressive_m3_menu',
    (int viewId) {
      final container = html.DivElement()
        ..style.width = '100%'
        ..style.height = '100%'
        ..style.display = 'flex'
        ..style.flexDirection = 'column'
        ..style.alignItems = 'center'
        ..style.justifyContent = 'center';

      // Inject Material Symbols + animation styles
      final style = html.StyleElement()
        ..text = '''
          @import url('https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20,400,0,0&family=Roboto+Flex:wght@400;500&display=swap');
          @keyframes menuSlideIn {
            0% { opacity: 0; transform: scaleY(0.85) translateY(-8px); }
            100% { opacity: 1; transform: scaleY(1) translateY(0); }
          }
          @keyframes menuSlideOut {
            0% { opacity: 1; transform: scaleY(1) translateY(0); }
            100% { opacity: 0; transform: scaleY(0.85) translateY(-8px); }
          }
        ''';

      final card = html.DivElement()
        ..style.background = '#fef7ff'
        ..style.borderRadius = '28px'
        ..style.padding = '24px'
        ..style.boxShadow = '0 2px 8px rgba(0,0,0,0.06)'
        ..style.maxWidth = '420px'
        ..style.width = '100%'
        ..style.textAlign = 'center'
        ..style.boxSizing = 'border-box';

      final title = html.DivElement()
        ..style.fontFamily = "'Roboto Flex', sans-serif"
        ..style.fontSize = '14px'
        ..style.fontWeight = '500'
        ..style.color = '#1d1b20'
        ..style.marginBottom = '4px'
        ..style.letterSpacing = '0.1px'
        ..text = 'M3 Expressive Menu';

      final subtitle = html.DivElement()
        ..style.fontFamily = "'Roboto Flex', sans-serif"
        ..style.fontSize = '12px'
        ..style.color = '#49454f'
        ..style.marginBottom = '20px'
        ..text = 'Web PlatformView · Dropdown Menu with Leading Icons';

      final wrapper = html.DivElement()
        ..style.position = 'relative'
        ..style.display = 'inline-block';

      // Trigger button (Filled Tonal style)
      final btn = html.ButtonElement()
        ..style.background = '#e8def8'
        ..style.color = '#1d192b'
        ..style.border = 'none'
        ..style.padding = '10px 24px'
        ..style.borderRadius = '9999px'
        ..style.fontSize = '14px'
        ..style.fontFamily = "'Roboto Flex', sans-serif"
        ..style.fontWeight = '500'
        ..style.cursor = 'pointer'
        ..style.display = 'inline-flex'
        ..style.alignItems = 'center'
        ..style.gap = '8px'
        ..style.transition = 'background 0.3s cubic-bezier(0.2, 0, 0, 1), box-shadow 0.3s cubic-bezier(0.2, 0, 0, 1)'
        ..style.letterSpacing = '0.1px';

      final btnIcon = html.SpanElement()
        ..style.fontFamily = "'Material Symbols Outlined'"
        ..style.fontSize = '20px'
        ..text = 'menu';

      final btnLabel = html.SpanElement()
        ..text = 'Open Expressive Menu';

      final btnArrow = html.SpanElement()
        ..style.fontFamily = "'Material Symbols Outlined'"
        ..style.fontSize = '20px'
        ..style.transition = 'transform 0.3s cubic-bezier(0.2, 0, 0, 1)'
        ..text = 'arrow_drop_down';

      btn.children.add(btnIcon);
      btn.children.add(btnLabel);
      btn.children.add(btnArrow);

      btn.onMouseOver.listen((_) {
        btn.style.background = '#d9ccee';
        btn.style.boxShadow = '0 1dp 3dp rgba(0,0,0,0.12)';
      });
      btn.onMouseOut.listen((_) {
        btn.style.background = '#e8def8';
        btn.style.boxShadow = 'none';
      });

      // Menu popup (Figma Spec: 16px corner, surfaceContainerLow)
      final popup = html.DivElement()
        ..style.display = 'none'
        ..style.position = 'absolute'
        ..style.marginTop = '8px'
        ..style.background = '#f7f2fa'
        ..style.borderRadius = '16px'
        ..style.padding = '4px'
        ..style.boxShadow = '0 4px 8px 3px rgba(0,0,0,0.15), 0 1px 3px 0px rgba(0,0,0,0.3)'
        ..style.zIndex = '100'
        ..style.textAlign = 'left'
        ..style.minWidth = '240px'
        ..style.transformOrigin = 'top center'
        ..style.animation = 'menuSlideIn 0.25s cubic-bezier(0.05, 0.7, 0.1, 1) forwards';

      // Create menu items
      html.DivElement createMenuItem(String iconName, String text, String? shortcut, String? badge, bool isDestructive, {bool isSelected = false}) {
        final item = html.DivElement()
          ..style.padding = '10px 12px'
          ..style.height = '44px'
          ..style.boxSizing = 'border-box'
          ..style.display = 'flex'
          ..style.alignItems = 'center'
          ..style.gap = '8px'
          ..style.cursor = 'pointer'
          ..style.transition = 'background 0.15s cubic-bezier(0.2, 0, 0, 1), border-radius 0.15s cubic-bezier(0.2, 0, 0, 1)'
          ..style.fontFamily = "'Roboto Flex', sans-serif"
          ..style.fontSize = '14px'
          ..style.margin = '2px 0'
          ..style.borderRadius = isSelected ? '12px' : '4px'
          ..style.background = isSelected ? '#ffd8e4' : 'transparent';

        // Leading icon
        final iconColor = isDestructive ? '#b3261e' : (isSelected ? '#633b48' : '#49454f');
        final icon = html.SpanElement()
          ..style.fontFamily = "'Material Symbols Outlined'"
          ..style.fontSize = '20px'
          ..style.color = iconColor
          ..style.width = '20px'
          ..style.textAlign = 'center'
          ..text = iconName;

        // Label
        final labelColor = isDestructive ? '#b3261e' : (isSelected ? '#633b48' : '#1d1b20');
        final label = html.SpanElement()
          ..style.flex = '1'
          ..style.color = labelColor
          ..style.fontWeight = isSelected ? '500' : '400'
          ..text = text;

        item.children.add(icon);
        item.children.add(label);

        // Trailing shortcut or badge
        if (shortcut != null) {
          final trailing = html.SpanElement()
            ..style.fontSize = '12px'
            ..style.color = isSelected ? '#633b48' : '#49454f'
            ..style.fontFamily = "'Roboto Flex', sans-serif"
            ..style.fontWeight = isSelected ? '500' : '400'
            ..text = shortcut;
          item.children.add(trailing);
        }

        if (badge != null) {
          final badgeEl = html.SpanElement()
            ..style.background = '#6750a4'
            ..style.color = '#ffffff'
            ..style.fontSize = '11px'
            ..style.padding = '2px 8px'
            ..style.borderRadius = '9999px'
            ..style.fontWeight = '500'
            ..style.fontFamily = "'Roboto Flex', sans-serif"
            ..text = badge;
          item.children.add(badgeEl);
        }

        // Hover state layer
        item.onMouseOver.listen((_) {
          if (!isSelected) {
            item.style.background = 'rgba(29, 27, 32, 0.08)';
          }
        });
        item.onMouseOut.listen((_) {
          if (!isSelected) {
            item.style.background = 'transparent';
          }
        });

        item.onClick.listen((_) {
          // Press feedback
          if (!isSelected) {
            item.style.background = 'rgba(29, 27, 32, 0.12)';
          }
          popup.style.animation = 'menuSlideOut 0.2s cubic-bezier(0.3, 0, 0.8, 0.15) forwards';
          Future.delayed(const Duration(milliseconds: 200), () {
            popup.style.display = 'none';
            btnArrow.style.transform = 'rotate(0deg)';
          });
        });

        return item;
      }

      html.HRElement createDivider() {
        return html.HRElement()
          ..style.border = 'none'
          ..style.borderTop = '1px solid #cac4d0'
          ..style.margin = '4px 0';
      }

      popup.children.add(createMenuItem('edit', 'Edit & Format', '⌘E', null, false));
      popup.children.add(createMenuItem('content_copy', 'Active Item (Figma Spec)', '⌘C', null, false, isSelected: true));
      popup.children.add(createDivider());
      popup.children.add(createMenuItem('share', 'Share Component', null, 'New', false));
      popup.children.add(createMenuItem('bookmark', 'Save to Collection', null, null, false));
      popup.children.add(createDivider());
      popup.children.add(createMenuItem('delete', 'Delete Item', null, null, true));

      var isOpen = false;

      btn.onClick.listen((_) {
        if (isOpen) {
          popup.style.animation = 'menuSlideOut 0.2s cubic-bezier(0.3, 0, 0.8, 0.15) forwards';
          btnArrow.style.transform = 'rotate(0deg)';
          Future.delayed(const Duration(milliseconds: 200), () {
            popup.style.display = 'none';
          });
          isOpen = false;
        } else {
          popup.style.display = 'block';
          popup.style.animation = 'menuSlideIn 0.25s cubic-bezier(0.05, 0.7, 0.1, 1) forwards';
          btnArrow.style.transform = 'rotate(180deg)';
          isOpen = true;
        }
      });

      wrapper.children.add(btn);
      wrapper.children.add(popup);

      card.children.add(style);
      card.children.add(title);
      card.children.add(subtitle);
      card.children.add(wrapper);

      container.children.add(card);

      return container;
    },
  );
}
