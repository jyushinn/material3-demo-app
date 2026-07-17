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
