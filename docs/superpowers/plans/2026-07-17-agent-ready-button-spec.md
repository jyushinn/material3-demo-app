# Astryx-Aligned Agent-Ready Component Spec System Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build an Astryx-aligned Agent-Ready Component Spec system in Flutter for native button controls, providing structured Spec models, single source-of-truth JSON registry exports, and interactive UI preview + Do/Don't cards + Raw JSON viewer in the "Design to Code" screen.

**Architecture:** Create strongly typed DTO models (`BestPractice`, `PropDoc`, `UsageDoc`, `ComponentEntry`), construct `AgentComponentRegistry` for JSON output, wrap native Flutter M3 buttons in `AgentButton`, and update `FigmaMcpScreen` ("Design to Code") with sub-tabs for Agent-Ready Spec and Code Inspector while removing external website dependencies.

**Tech Stack:** Flutter, Dart 3.0+, Material 3.

## Global Constraints

- **Single Source of Truth:** `bestPractices` MUST be a list of `{ guidance: bool, description: String }` objects (where `true` = Do, `false` = Don't), matching Meta Astryx `UsageDoc`.
- **JSON Field Parity:** `ComponentEntry.toJson()` MUST export `type`, `data.name`, `data.displayName`, `data.importPath`, `data.group`, `data.category`, `data.description`, `data.props`, and `data.usage`.
- **Design System Consistency:** All UI components MUST adhere to Material 3 design tokens (`Theme.of(context).colorScheme`).

---

### Task 1: Core Agent Spec Models & Component Registry

**Files:**
- Create: `lib/agent_spec/agent_spec_models.dart`
- Create: `lib/agent_spec/agent_component_registry.dart`

**Interfaces:**
- Consumes: Dart standard library (`dart:convert`).
- Produces: `BestPractice`, `PropDoc`, `UsageDoc`, `ComponentEntry`, `AgentComponentRegistry`.

- [ ] **Step 1: Create `lib/agent_spec/agent_spec_models.dart`**

```dart
class BestPractice {
  final bool guidance; // true = Do, false = Don't
  final String description;

  const BestPractice({
    required this.guidance,
    required this.description,
  });

  Map<String, dynamic> toJson() => {
        'guidance': guidance,
        'description': description,
      };
}

class PropDoc {
  final String name;
  final String type;
  final String description;
  final String? defaultValue;
  final bool required;

  const PropDoc({
    required this.name,
    required this.type,
    required this.description,
    this.defaultValue,
    this.required = false,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'type': type,
        'description': description,
        if (defaultValue != null) 'defaultValue': defaultValue,
        'required': required,
      };
}

class UsageDoc {
  final String description;
  final List<BestPractice> bestPractices;
  final List<String> accessibility;
  final String? keyboard;
  final List<String>? notes;

  const UsageDoc({
    required this.description,
    required this.bestPractices,
    required this.accessibility,
    this.keyboard,
    this.notes,
  });

  Map<String, dynamic> toJson() => {
        'description': description,
        'bestPractices': bestPractices.map((b) => b.toJson()).toList(),
        'accessibility': accessibility,
        if (keyboard != null) 'keyboard': keyboard,
        if (notes != null) 'notes': notes,
      };
}

class ComponentEntry {
  final String name;
  final String displayName;
  final String importPath;
  final String group;
  final String category;
  final String description;
  final List<PropDoc> props;
  final UsageDoc usage;

  const ComponentEntry({
    required this.name,
    required this.displayName,
    required this.importPath,
    required this.group,
    required this.category,
    required this.description,
    required this.props,
    required this.usage,
  });

  Map<String, dynamic> toJson() => {
        'type': 'component.detail',
        'data': {
          'name': name,
          'displayName': displayName,
          'importPath': importPath,
          'group': group,
          'category': category,
          'description': description,
          'props': props.map((p) => p.toJson()).toList(),
          'usage': usage.toJson(),
        },
      };
}
```

- [ ] **Step 2: Create `lib/agent_spec/agent_component_registry.dart`**

```dart
import 'agent_spec_models.dart';

class AgentComponentRegistry {
  static final AgentComponentRegistry instance = AgentComponentRegistry._internal();
  AgentComponentRegistry._internal();

  final Map<String, ComponentEntry> _registry = {};

  void register(ComponentEntry entry) {
    _registry[entry.name] = entry;
  }

  ComponentEntry? get(String name) => _registry[name];

  Map<String, dynamic>? getJson(String name) => _registry[name]?.toJson();

  List<ComponentEntry> getAll() => _registry.values.toList();
}
```

- [ ] **Step 3: Commit**

```bash
git add lib/agent_spec/agent_spec_models.dart lib/agent_spec/agent_component_registry.dart
git commit -m "feat(agent_spec): add core Astryx-aligned spec models and registry"
```

---

### Task 2: Agent Button Spec & Native Wrapper Component

**Files:**
- Create: `lib/agent_spec/agent_button_doc.dart`
- Create: `lib/agent_spec/agent_button.dart`

**Interfaces:**
- Consumes: `agent_spec_models.dart`, `agent_component_registry.dart`.
- Produces: `agentButtonEntry`, `AgentButton`, `AgentButtonVariant`.

- [ ] **Step 1: Create `lib/agent_spec/agent_button_doc.dart`**

```dart
import 'agent_spec_models.dart';

const agentButtonEntry = ComponentEntry(
  name: 'AgentButton',
  displayName: 'Button',
  importPath: 'package:m3_demo_app/agent_spec/agent_button.dart',
  group: 'Actions',
  category: 'Common Controls',
  description:
      'AgentButton encapsulates Flutter Material 3 native button controls (FilledButton, ElevatedButton, OutlinedButton, TextButton) with structured AI agent metadata.',
  props: [
    PropDoc(
      name: 'label',
      type: 'String',
      description: 'The visible text content displayed on the button.',
      required: true,
    ),
    PropDoc(
      name: 'variant',
      type: 'AgentButtonVariant',
      description:
          'The button visual style variant: filled (primary emphasis), elevated (shadowed), outlined (medium emphasis), text (low emphasis).',
      defaultValue: 'AgentButtonVariant.filled',
      required: true,
    ),
    PropDoc(
      name: 'icon',
      type: 'IconData?',
      description: 'Optional leading icon placed before the label text.',
    ),
    PropDoc(
      name: 'onPressed',
      type: 'VoidCallback?',
      description:
          'Click callback function. If null, the button is rendered in disabled state.',
    ),
  ],
  usage: UsageDoc(
    description:
        'Use AgentButton for user actions. Choose the variant matching action importance: Filled for single primary action, Outlined/Elevated for secondary, Text for lowest priority.',
    bestPractices: [
      BestPractice(
        guidance: true,
        description:
            'Use a single FilledButton for the primary call-to-action on a screen to draw main user focus.',
      ),
      BestPractice(
        guidance: true,
        description:
            'Maintain consistent action hierarchy in dialogs (e.g. Filled for Confirm, Text for Cancel).',
      ),
      BestPractice(
        guidance: true,
        description:
            'Provide clear, action-oriented label verbs (e.g., "Save Changes" instead of "OK").',
      ),
      BestPractice(
        guidance: false,
        description:
            'Don\'t place multiple FilledButtons of equal priority side-by-side in the same card container.',
      ),
      BestPractice(
        guidance: false,
        description:
            'Don\'t use Button for page navigation when TabBar or NavLink is semantically appropriate.',
      ),
      BestPractice(
        guidance: false,
        description:
            'Don\'t mix arbitrary custom colors; use semantic Material 3 ColorScheme color tokens.',
      ),
    ],
    accessibility: [
      'Ensure interactive tap target size is at least 48x48 dp.',
      'Provide semantic accessibility label when icon-only variants are used.',
    ],
    keyboard: 'Focusable with Tab key, activate with Space or Enter key.',
  ),
);
```

- [ ] **Step 2: Create `lib/agent_spec/agent_button.dart`**

```dart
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
```

- [ ] **Step 3: Commit**

```bash
git add lib/agent_spec/agent_button_doc.dart lib/agent_spec/agent_button.dart
git commit -m "feat(agent_spec): add AgentButton component and agentButtonEntry spec"
```

---

### Task 3: Unit Tests for Agent Spec & Registry

**Files:**
- Create: `test/agent_spec_test.dart`

- [ ] **Step 1: Create `test/agent_spec_test.dart`**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/agent_spec/agent_spec_models.dart';
import 'package:m3_demo_app/agent_spec/agent_component_registry.dart';
import 'package:m3_demo_app/agent_spec/agent_button_doc.dart';
import 'package:m3_demo_app/agent_spec/agent_button.dart';

void main() {
  group('Agent Component Spec Tests', () {
    test('agentButtonEntry generates correct Astryx JSON payload structure', () {
      final json = agentButtonEntry.toJson();

      expect(json['type'], equals('component.detail'));
      final data = json['data'] as Map<String, dynamic>;
      expect(data['name'], equals('AgentButton'));
      expect(data['displayName'], equals('Button'));
      expect(data['group'], equals('Actions'));

      final usage = data['usage'] as Map<String, dynamic>;
      final bestPractices = usage['bestPractices'] as List<dynamic>;

      expect(bestPractices.length, greaterThanOrEqualTo(6));
      expect(bestPractices[0]['guidance'], isTrue);
      expect(bestPractices[3]['guidance'], isFalse);
    });

    test('AgentComponentRegistry registers and retrieves JSON correctly', () {
      AgentButton.ensureRegistered();
      final retrieved = AgentComponentRegistry.instance.getJson('AgentButton');

      expect(retrieved, isNotNull);
      expect(retrieved!['data']['name'], equals('AgentButton'));
    });

    testWidgets('AgentButton renders all 4 variants correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                AgentButton.filled(label: 'Filled', onPressed: () {}),
                AgentButton.elevated(label: 'Elevated', onPressed: () {}),
                AgentButton.outlined(label: 'Outlined', onPressed: () {}),
                AgentButton.text(label: 'Text', onPressed: () {}),
              ],
            ),
          ),
        ),
      );

      expect(find.text('Filled'), findsOneWidget);
      expect(find.text('Elevated'), findsOneWidget);
      expect(find.text('Outlined'), findsOneWidget);
      expect(find.text('Text'), findsOneWidget);
    });
  });
}
```

- [ ] **Step 2: Run test to verify it passes**

Run: `flutter test test/agent_spec_test.dart`
Expected: ALL TESTS PASS

- [ ] **Step 3: Commit**

```bash
git add test/agent_spec_test.dart
git commit -m "test(agent_spec): add unit tests for Agent Spec models and AgentButton"
```

---

### Task 4: Design to Code Screen Refactoring (`figma_mcp_screen.dart`)

**Files:**
- Modify: `lib/screens/figma_mcp_screen.dart`

- [ ] **Step 1: Refactor `lib/screens/figma_mcp_screen.dart`**

Replace `FigmaMcpScreen` content with sub-tabs:
1. **Agent-Ready Component Spec** (Astryx concept demo with 3 sections: Rendered Buttons Preview, Do/Don't Cards derived from `bestPractices`, and Live JSON Viewer).
2. **Component Restorer & Inspector** (The existing Dialog spec inspector, cleaned of external links).

- [ ] **Step 2: Verify code compiles with `flutter analyze`**

Run: `flutter analyze`
Expected: No errors

- [ ] **Step 3: Run all unit tests**

Run: `flutter test`
Expected: ALL TESTS PASS

- [ ] **Step 4: Commit**

```bash
git add lib/screens/figma_mcp_screen.dart
git commit -m "feat(design_to_code): add Agent-Ready Spec sub-tab and cleanup external references"
```

---

### Task 5: End-to-End Verification & Walkthrough

- [ ] **Step 1: Verify web app build**
Run: `flutter build web`
Expected: Success

- [ ] **Step 2: Create Walkthrough Artifact**
Write `<appDataDir>/brain/<conversation-id>/walkthrough.md` summarizing the completed work, verified outputs, and screenshot/log proof.
