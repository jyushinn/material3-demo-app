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
