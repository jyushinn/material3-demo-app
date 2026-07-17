// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:ui_web' as ui_web;

void registerWebExpressiveNavRailFactory() {
  ui_web.platformViewRegistry.registerViewFactory(
    'expressive_m3_nav_rail',
    (int viewId) {
      final container = html.DivElement()
        ..style.width = '100%'
        ..style.height = '100%'
        ..style.display = 'flex'
        ..style.alignItems = 'center'
        ..style.justifyContent = 'center';

      // Inject Material Symbols font + animation keyframes
      final style = html.StyleElement()
        ..text = '''
          @import url('https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@24,400,0,0&family=Roboto+Flex:wght@400;500&display=swap');
          @keyframes indicatorExpand {
            0% { transform: scaleX(0.6) scaleY(0.8); opacity: 0.5; }
            60% { transform: scaleX(1.05) scaleY(1.05); }
            100% { transform: scaleX(1) scaleY(1); opacity: 1; }
          }
          @keyframes fabPulse {
            0% { box-shadow: 0 3px 6px rgba(103,80,164,0.3); }
            50% { box-shadow: 0 6px 16px rgba(103,80,164,0.4); }
            100% { box-shadow: 0 3px 6px rgba(103,80,164,0.3); }
          }
        ''';

      final card = html.DivElement()
        ..style.background = '#fef7ff'
        ..style.borderRadius = '28px'
        ..style.padding = '20px'
        ..style.boxShadow = '0 2px 8px rgba(0,0,0,0.06)'
        ..style.maxWidth = '480px'
        ..style.width = '100%'
        ..style.boxSizing = 'border-box';

      final title = html.DivElement()
        ..style.fontFamily = "'Roboto Flex', sans-serif"
        ..style.fontSize = '14px'
        ..style.fontWeight = '500'
        ..style.color = '#1d1b20'
        ..style.textAlign = 'center'
        ..style.marginBottom = '4px'
        ..style.letterSpacing = '0.1px'
        ..text = 'M3 Expressive Navigation Rail';

      final subtitle = html.DivElement()
        ..style.fontFamily = "'Roboto Flex', sans-serif"
        ..style.fontSize = '12px'
        ..style.color = '#49454f'
        ..style.textAlign = 'center'
        ..style.marginBottom = '16px'
        ..text = 'Web PlatformView · HtmlElementView';

      final flexBox = html.DivElement()
        ..style.display = 'flex'
        ..style.height = '260px'
        ..style.gap = '0';

      // --- Navigation Rail (80dp wide) ---
      final rail = html.DivElement()
        ..style.width = '80px'
        ..style.minWidth = '80px'
        ..style.background = '#fef7ff'
        ..style.display = 'flex'
        ..style.flexDirection = 'column'
        ..style.alignItems = 'center'
        ..style.padding = '12px 0'
        ..style.gap = '4px'
        ..style.borderRight = '1px solid #cac4d0';

      // FAB
      final fab = html.ButtonElement()
        ..style.background = '#eaddff'
        ..style.color = '#21005d'
        ..style.border = 'none'
        ..style.width = '56px'
        ..style.height = '56px'
        ..style.borderRadius = '16px'
        ..style.cursor = 'pointer'
        ..style.fontSize = '24px'
        ..style.fontFamily = "'Material Symbols Outlined'"
        ..style.display = 'flex'
        ..style.alignItems = 'center'
        ..style.justifyContent = 'center'
        ..style.marginBottom = '8px'
        ..style.boxShadow = '0 3px 6px rgba(103,80,164,0.3)'
        ..style.transition = 'box-shadow 0.3s cubic-bezier(0.2, 0, 0, 1), transform 0.2s cubic-bezier(0.2, 0, 0, 1)'
        ..text = 'edit';

      fab.onMouseOver.listen((_) {
        fab.style.boxShadow = '0 6px 16px rgba(103,80,164,0.4)';
        fab.style.transform = 'scale(1.04)';
      });
      fab.onMouseOut.listen((_) {
        fab.style.boxShadow = '0 3px 6px rgba(103,80,164,0.3)';
        fab.style.transform = 'scale(1)';
      });

      rail.children.add(fab);

      // Content area
      final contentArea = html.DivElement()
        ..style.flex = '1'
        ..style.display = 'flex'
        ..style.flexDirection = 'column'
        ..style.alignItems = 'center'
        ..style.justifyContent = 'center'
        ..style.background = '#f5f0fa'
        ..style.borderRadius = '0 20px 20px 0'
        ..style.fontFamily = "'Roboto Flex', sans-serif"
        ..style.fontSize = '14px'
        ..style.color = '#49454f'
        ..style.padding = '16px';

      final contentIcon = html.DivElement()
        ..style.fontFamily = "'Material Symbols Outlined'"
        ..style.fontSize = '48px'
        ..style.color = '#6750a4'
        ..style.marginBottom = '8px'
        ..text = 'home';

      final contentLabel = html.DivElement()
        ..style.fontWeight = '500'
        ..style.color = '#1d1b20'
        ..text = 'Home';

      contentArea.children.add(contentIcon);
      contentArea.children.add(contentLabel);

      // Nav items
      final items = [
        {'icon': 'home', 'iconFilled': 'home', 'label': 'Home'},
        {'icon': 'search', 'iconFilled': 'search', 'label': 'Search'},
        {'icon': 'notifications', 'iconFilled': 'notifications', 'label': 'Alerts'},
        {'icon': 'person', 'iconFilled': 'person', 'label': 'Profile'},
      ];

      final pillElements = <html.DivElement>[];
      final iconElements = <html.DivElement>[];

      for (var i = 0; i < items.length; i++) {
        final item = items[i];
        final btn = html.DivElement()
          ..style.display = 'flex'
          ..style.flexDirection = 'column'
          ..style.alignItems = 'center'
          ..style.cursor = 'pointer'
          ..style.gap = '4px'
          ..style.padding = '0'
          ..style.width = '56px';

        // Active indicator pill (56×32dp, corner-full)
        final pill = html.DivElement()
          ..style.width = '56px'
          ..style.height = '32px'
          ..style.borderRadius = '9999px'
          ..style.display = 'flex'
          ..style.alignItems = 'center'
          ..style.justifyContent = 'center'
          ..style.transition = 'background 0.5s cubic-bezier(0.2, 0, 0, 1), transform 0.4s cubic-bezier(0.05, 0.7, 0.1, 1)';

        // Icon using Material Symbols
        final icon = html.DivElement()
          ..style.fontFamily = "'Material Symbols Outlined'"
          ..style.fontSize = '24px'
          ..style.transition = 'font-variation-settings 0.3s cubic-bezier(0.2, 0, 0, 1)'
          ..text = item['icon'] as String;

        if (i == 0) {
          pill.style.background = '#e8def8';
          icon.style.color = '#1d192b';
          icon.style.setProperty('font-variation-settings', "'FILL' 1");
        } else {
          pill.style.background = 'transparent';
          icon.style.color = '#49454f';
          icon.style.setProperty('font-variation-settings', "'FILL' 0");
        }

        pillElements.add(pill);
        iconElements.add(icon);

        final label = html.DivElement()
          ..style.fontFamily = "'Roboto Flex', sans-serif"
          ..style.fontSize = '12px'
          ..style.fontWeight = '500'
          ..style.letterSpacing = '0.5px'
          ..style.color = i == 0 ? '#1d1b20' : '#49454f'
          ..style.transition = 'color 0.3s cubic-bezier(0.2, 0, 0, 1)'
          ..text = item['label'] as String;

        // Hover state layer
        btn.onMouseOver.listen((_) {
          if (pill.style.background == 'transparent' || pill.style.background.isEmpty) {
            pill.style.background = 'rgba(29, 27, 32, 0.08)';
          }
        });
        btn.onMouseOut.listen((_) {
          final isActive = pillElements.indexOf(pill);
          final currentActive = pillElements.indexWhere((p) => p.style.background == 'rgb(232, 222, 248)' || p.style.background == '#e8def8');
          if (isActive != currentActive) {
            pill.style.background = 'transparent';
          }
        });

        pill.children.add(icon);
        btn.children.add(pill);
        btn.children.add(label);

        btn.onClick.listen((_) {
          // Clear all
          for (var j = 0; j < pillElements.length; j++) {
            pillElements[j].style.background = 'transparent';
            pillElements[j].style.transform = 'scale(1)';
            iconElements[j].style.color = '#49454f';
            iconElements[j].style.setProperty('font-variation-settings', "'FILL' 0");
            (pillElements[j].parent as html.Element).children.last.style.color = '#49454f';
          }
          // Activate clicked
          pill.style.background = '#e8def8';
          pill.style.transform = 'scale(1)';
          pill.style.animation = 'indicatorExpand 0.5s cubic-bezier(0.05, 0.7, 0.1, 1)';
          icon.style.color = '#1d192b';
          icon.style.setProperty('font-variation-settings', "'FILL' 1");
          label.style.color = '#1d1b20';

          // Update content area
          contentIcon.text = item['icon'] as String;
          contentLabel.text = item['label'] as String;
        });

        rail.children.add(btn);
      }

      flexBox.children.add(rail);
      flexBox.children.add(contentArea);

      card.children.add(style);
      card.children.add(title);
      card.children.add(subtitle);
      card.children.add(flexBox);

      container.children.add(card);

      return container;
    },
  );
}
