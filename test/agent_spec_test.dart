import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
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
