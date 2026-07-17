import 'package:flutter/material.dart';
import 'agent_component_registry.dart';
import 'agent_button_doc.dart';

enum AgentButtonVariant {
  filled,
  elevated,
  outlined,
  text,
}

class AgentButton extends StatelessWidget {
  final String label;
  final AgentButtonVariant variant;
  final IconData? icon;
  final VoidCallback? onPressed;

  const AgentButton.filled({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
  }) : variant = AgentButtonVariant.filled;

  const AgentButton.elevated({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
  }) : variant = AgentButtonVariant.elevated;

  const AgentButton.outlined({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
  }) : variant = AgentButtonVariant.outlined;

  const AgentButton.text({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
  }) : variant = AgentButtonVariant.text;

  static void ensureRegistered() {
    AgentComponentRegistry.instance.register(agentButtonEntry);
  }

  @override
  Widget build(BuildContext context) {
    ensureRegistered();
    final Widget labelWidget = Text(label);

    switch (variant) {
      case AgentButtonVariant.filled:
        if (icon != null) {
          return FilledButton.icon(
            onPressed: onPressed,
            icon: Icon(icon),
            label: labelWidget,
          );
        }
        return FilledButton(
          onPressed: onPressed,
          child: labelWidget,
        );

      case AgentButtonVariant.elevated:
        if (icon != null) {
          return ElevatedButton.icon(
            onPressed: onPressed,
            icon: Icon(icon),
            label: labelWidget,
          );
        }
        return ElevatedButton(
          onPressed: onPressed,
          child: labelWidget,
        );

      case AgentButtonVariant.outlined:
        if (icon != null) {
          return OutlinedButton.icon(
            onPressed: onPressed,
            icon: Icon(icon),
            label: labelWidget,
          );
        }
        return OutlinedButton(
          onPressed: onPressed,
          child: labelWidget,
        );

      case AgentButtonVariant.text:
        if (icon != null) {
          return TextButton.icon(
            onPressed: onPressed,
            icon: Icon(icon),
            label: labelWidget,
          );
        }
        return TextButton(
          onPressed: onPressed,
          child: labelWidget,
        );
    }
  }
}
