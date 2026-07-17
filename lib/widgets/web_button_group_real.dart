import 'dart:async';
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:ui_web' as ui_web;

void registerWebExpressiveButtonGroupFactory() {
  ui_web.platformViewRegistry.registerViewFactory(
    'expressive_m3_button_group',
    (int viewId) {
      final container = html.DivElement()
        ..style.width = '100%'
        ..style.height = '100%'
        ..style.display = 'flex'
        ..style.alignItems = 'center'
        ..style.justifyContent = 'center';

      // Inject Material Symbols + animation styles
      final style = html.StyleElement()
        ..text = '''
          @import url('https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20,400,0,0&family=Roboto+Flex:wght@400;500&display=swap');
          @keyframes segmentSelect {
            0% { transform: scaleX(0.92); }
            60% { transform: scaleX(1.02); }
            100% { transform: scaleX(1); }
          }
          @keyframes checkIn {
            0% { transform: scale(0) rotate(-45deg); opacity: 0; }
            60% { transform: scale(1.15) rotate(0deg); opacity: 1; }
            100% { transform: scale(1) rotate(0deg); opacity: 1; }
          }
        ''';

      final card = html.DivElement()
        ..style.background = '#fef7ff'
        ..style.borderRadius = '28px'
        ..style.padding = '24px'
        ..style.boxShadow = '0 2px 8px rgba(0,0,0,0.06)'
        ..style.maxWidth = '480px'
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
        ..text = 'M3 Expressive Button Groups';

      final subtitle = html.DivElement()
        ..style.fontFamily = "'Roboto Flex', sans-serif"
        ..style.fontSize = '12px'
        ..style.color = '#49454f'
        ..style.marginBottom = '20px'
        ..text = 'Web PlatformView · Connected Segmented Buttons';

      // === Single-Select Group ===
      final singleLabel = html.DivElement()
        ..style.fontFamily = "'Roboto Flex', sans-serif"
        ..style.fontSize = '11px'
        ..style.fontWeight = '500'
        ..style.color = '#6750a4'
        ..style.marginBottom = '8px'
        ..style.letterSpacing = '0.5px'
        ..style.textTransform = 'uppercase'
        ..text = 'Single Select';

      final group = html.DivElement()
        ..style.display = 'inline-flex'
        ..style.border = '1px solid #79747e'
        ..style.borderRadius = '9999px'
        ..style.overflow = 'hidden'
        ..style.marginBottom = '24px';

      final options = [
        {'icon': 'today', 'label': 'Day'},
        {'icon': 'date_range', 'label': 'Week'},
        {'icon': 'calendar_month', 'label': 'Month'},
        {'icon': 'calendar_today', 'label': 'Year'},
      ];

      final btnElements = <html.DivElement>[];
      final checkElements = <html.SpanElement>[];

      for (var i = 0; i < options.length; i++) {
        final opt = options[i];
        final btn = html.DivElement()
          ..style.display = 'flex'
          ..style.alignItems = 'center'
          ..style.justifyContent = 'center'
          ..style.gap = '6px'
          ..style.padding = '10px 16px'
          ..style.fontSize = '14px'
          ..style.fontFamily = "'Roboto Flex', sans-serif"
          ..style.fontWeight = '500'
          ..style.cursor = 'pointer'
          ..style.transition = 'background 0.5s cubic-bezier(0.2, 0, 0, 1), color 0.3s cubic-bezier(0.2, 0, 0, 1)'
          ..style.position = 'relative'
          ..style.userSelect = 'none';

        if (i < options.length - 1) {
          btn.style.borderRight = '1px solid #79747e';
        }

        // Check icon (shows on selected)
        final check = html.SpanElement()
          ..style.fontFamily = "'Material Symbols Outlined'"
          ..style.fontSize = '18px'
          ..style.display = 'none'
          ..text = 'check';

        final label = html.SpanElement()
          ..text = opt['label'] as String;

        if (i == 0) {
          btn.style.background = '#e8def8';
          btn.style.color = '#1d192b';
          check.style.display = 'inline';
          check.style.animation = 'checkIn 0.4s cubic-bezier(0.05, 0.7, 0.1, 1)';
        } else {
          btn.style.background = 'transparent';
          btn.style.color = '#49454f';
        }

        checkElements.add(check);
        btnElements.add(btn);

        // Hover state
        btn.onMouseOver.listen((_) {
          if (btn.style.background != '#e8def8' && btn.style.background != 'rgb(232, 222, 248)') {
            btn.style.background = 'rgba(29, 27, 32, 0.08)';
          }
        });
        btn.onMouseOut.listen((_) {
          if (btn.style.background == 'rgba(29, 27, 32, 0.08)') {
            btn.style.background = 'transparent';
          }
        });

        btn.onClick.listen((_) {
          // Deselect all
          for (var j = 0; j < btnElements.length; j++) {
            btnElements[j].style.background = 'transparent';
            btnElements[j].style.color = '#49454f';
            checkElements[j].style.display = 'none';
          }
          // Select clicked
          btn.style.background = '#e8def8';
          btn.style.color = '#1d192b';
          btn.style.animation = 'segmentSelect 0.4s cubic-bezier(0.05, 0.7, 0.1, 1)';
          check.style.display = 'inline';
          check.style.animation = 'checkIn 0.4s cubic-bezier(0.05, 0.7, 0.1, 1)';
        });

        btn.children.add(check);
        btn.children.add(label);
        group.children.add(btn);
      }

      // === Multi-Select Group (Text Formatting) ===
      final multiLabel = html.DivElement()
        ..style.fontFamily = "'Roboto Flex', sans-serif"
        ..style.fontSize = '11px'
        ..style.fontWeight = '500'
        ..style.color = '#6750a4'
        ..style.marginBottom = '8px'
        ..style.letterSpacing = '0.5px'
        ..style.textTransform = 'uppercase'
        ..text = 'Multi Select';

      final multiGroup = html.DivElement()
        ..style.display = 'inline-flex'
        ..style.border = '1px solid #79747e'
        ..style.borderRadius = '9999px'
        ..style.overflow = 'hidden'
        ..style.marginBottom = '16px';

      final formats = [
        {'icon': 'format_bold', 'label': 'B', 'selected': true},
        {'icon': 'format_italic', 'label': 'I', 'selected': false},
        {'icon': 'format_underlined', 'label': 'U', 'selected': false},
        {'icon': 'format_strikethrough', 'label': 'S', 'selected': false},
      ];

      for (var i = 0; i < formats.length; i++) {
        var isSel = formats[i]['selected'] as bool;
        final fmt = formats[i];

        final btn = html.DivElement()
          ..style.display = 'flex'
          ..style.alignItems = 'center'
          ..style.justifyContent = 'center'
          ..style.gap = '4px'
          ..style.padding = '10px 16px'
          ..style.cursor = 'pointer'
          ..style.transition = 'background 0.5s cubic-bezier(0.2, 0, 0, 1), color 0.3s cubic-bezier(0.2, 0, 0, 1)'
          ..style.userSelect = 'none';

        if (i < formats.length - 1) {
          btn.style.borderRight = '1px solid #79747e';
        }

        // Material Symbols icon
        final icon = html.SpanElement()
          ..style.fontFamily = "'Material Symbols Outlined'"
          ..style.fontSize = '20px'
          ..text = fmt['icon'] as String;

        if (isSel) {
          btn.style.background = '#e8def8';
          icon.style.color = '#1d192b';
        } else {
          btn.style.background = 'transparent';
          icon.style.color = '#49454f';
        }

        btn.onMouseOver.listen((_) {
          if (!isSel) {
            btn.style.background = 'rgba(29, 27, 32, 0.08)';
          }
        });
        btn.onMouseOut.listen((_) {
          if (!isSel) {
            btn.style.background = 'transparent';
          }
        });

        btn.onClick.listen((_) {
          isSel = !isSel;
          if (isSel) {
            btn.style.background = '#e8def8';
            icon.style.color = '#1d192b';
            btn.style.animation = 'segmentSelect 0.4s cubic-bezier(0.05, 0.7, 0.1, 1)';
          } else {
            btn.style.background = 'transparent';
            icon.style.color = '#49454f';
          }
        });

        btn.children.add(icon);
        multiGroup.children.add(btn);
      }

      // === Connected Button Group (Actions) ===
      final actionLabel = html.DivElement()
        ..style.fontFamily = "'Roboto Flex', sans-serif"
        ..style.fontSize = '11px'
        ..style.fontWeight = '500'
        ..style.color = '#6750a4'
        ..style.marginBottom = '8px'
        ..style.letterSpacing = '0.5px'
        ..style.textTransform = 'uppercase'
        ..text = 'Connected Actions';

      final actionGroup = html.DivElement()
        ..style.display = 'inline-flex'
        ..style.borderRadius = '9999px'
        ..style.overflow = 'hidden'
        ..style.border = '1px solid #79747e';

      final actions = [
        {'icon': 'undo', 'label': 'Undo'},
        {'icon': 'redo', 'label': 'Redo'},
        {'icon': 'content_copy', 'label': 'Copy'},
      ];

      for (var i = 0; i < actions.length; i++) {
        final act = actions[i];
        final btn = html.DivElement()
          ..style.display = 'flex'
          ..style.alignItems = 'center'
          ..style.justifyContent = 'center'
          ..style.gap = '6px'
          ..style.padding = '10px 20px'
          ..style.cursor = 'pointer'
          ..style.transition = 'background 0.3s cubic-bezier(0.2, 0, 0, 1)'
          ..style.fontFamily = "'Roboto Flex', sans-serif"
          ..style.fontSize = '14px'
          ..style.fontWeight = '500'
          ..style.color = '#6750a4'
          ..style.userSelect = 'none';

        if (i < actions.length - 1) {
          btn.style.borderRight = '1px solid #79747e';
        }

        final icon = html.SpanElement()
          ..style.fontFamily = "'Material Symbols Outlined'"
          ..style.fontSize = '20px'
          ..text = act['icon'] as String;

        final label = html.SpanElement()
          ..text = act['label'] as String;

        btn.onMouseOver.listen((_) {
          btn.style.background = 'rgba(103, 80, 164, 0.08)';
        });
        btn.onMouseOut.listen((_) {
          btn.style.background = 'transparent';
        });
        btn.onClick.listen((_) {
          btn.style.background = 'rgba(103, 80, 164, 0.16)';
          Future.delayed(const Duration(milliseconds: 300), () {
            btn.style.background = 'transparent';
          });
        });

        btn.children.add(icon);
        btn.children.add(label);
        actionGroup.children.add(btn);
      }

      card.children.add(style);
      card.children.add(title);
      card.children.add(subtitle);
      card.children.add(singleLabel);
      card.children.add(group);
      card.children.add(multiLabel);
      card.children.add(multiGroup);
      card.children.add(html.DivElement()..style.height = '16px');
      card.children.add(actionLabel);
      card.children.add(actionGroup);

      container.children.add(card);

      return container;
    },
  );
}
