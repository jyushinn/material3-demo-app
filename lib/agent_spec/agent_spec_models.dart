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
