# Design Spec: Astryx-Aligned Agent-Ready Component Spec System (Flutter)

## Overview
This design introduces an **Agent-Ready Component Specification and Inspection System** for Flutter, inspired by Meta's **Astryx Design System**. 

Astryx makes design systems AI-agent friendly not through plain text documentation, but by providing a **Single Source of Truth** structured registry (`ComponentEntry`, `UsageDoc`, `BestPractice`, `PropDoc`) compiled at build-time. This registry serves UI showcases, CLI JSON output (`--json`), and MCP servers (`get("ComponentName")`) identically.

We will encapsulate Flutter native button controls (`FilledButton`, `ElevatedButton`, `OutlinedButton`, `TextButton`) via `AgentButton`, construct a typed Dart registry (`AgentComponentRegistry`), and integrate a sub-tab in the **Design to Code** screen.

---

## User Review Required

> [!NOTE]
> The **Design to Code** screen (`lib/screens/figma_mcp_screen.dart`) will be updated to host sub-tabs for **Agent-Ready Spec System** and clean up external Figma URL/web references as requested.

---

## Architecture & Data Flow

```
+-----------------------------------------------------------------------------------+
|                                 AgentButtonDoc                                    |
|  - ComponentEntry (name, displayName, category, description)                      |
|  - UsageDoc (description, accessibility, keyboard)                                |
|  - bestPractices: List<BestPractice> [{ guidance: true/false, description: ... }]  |
|  - props: List<PropDoc> [{ name, type, description, required }]                   |
+-----------------------------------------------------------------------------------+
                                         |
                                         v
+-----------------------------------------------------------------------------------+
|                               AgentComponentRegistry                               |
|  - Stores all ComponentEntry definitions                                          |
|  - toJson(componentName): Returns Astryx-identical JSON Payload                   |
+-----------------------------------------------------------------------------------+
       |                                   |                                  |
       v                                   v                                  v
+-------------------------+   +--------------------------+   +--------------------------+
| Outlet 1: Rendered UI   |   | Outlet 2: Do/Don't Cards  |   | Outlet 3: Agent JSON API |
| Live AgentButton widgets|   | Derived from guidance    |   | Exact JSON payload for   |
| (Filled/Elevated/etc.)  |   | (true = Do, false = Don't)|   | LLM Agents / MCP         |
+-------------------------+   +--------------------------+   +--------------------------+
```

---

## Proposed Changes

### Component 1: `lib/agent_spec/` (Core Agent Spec Framework)

#### [NEW] [agent_spec_models.dart](file:///Users/tenoliu/Downloads/m3_demo_app/lib/agent_spec/agent_spec_models.dart)
Defines strongly typed Dart classes for Astryx-aligned specs:
- `BestPractice`: `{ bool guidance, String description }`
- `PropDoc`: `{ String name, String type, String description, String? defaultValue, bool required }`
- `UsageDoc`: `{ String description, List<BestPractice> bestPractices, List<String> accessibility, String? keyboard, List<String>? notes }`
- `ComponentEntry`: `{ String name, String displayName, String importPath, String group, String category, String description, List<PropDoc> props, UsageDoc usage }`

#### [NEW] [agent_component_registry.dart](file:///Users/tenoliu/Downloads/m3_demo_app/lib/agent_spec/agent_component_registry.dart)
- Singleton registry storing `ComponentEntry` objects.
- `getJson(String name)` returns Map<String, dynamic> matching `astryx component Button --json`.

#### [NEW] [agent_button_doc.dart](file:///Users/tenoliu/Downloads/m3_demo_app/lib/agent_spec/agent_button_doc.dart)
- `agentButtonEntry`: Complete Astryx-style documentation for Flutter native buttons.
- Includes 6 structured `BestPractice` items (`guidance: true` for Do, `guidance: false` for Don't), prop definitions, and accessibility rules.

#### [NEW] [agent_button.dart](file:///Users/tenoliu/Downloads/m3_demo_app/lib/agent_spec/agent_button.dart)
- `AgentButton` widget wrapping Flutter `FilledButton`, `ElevatedButton`, `OutlinedButton`, `TextButton`.
- Factory constructors: `.filled()`, `.elevated()`, `.outlined()`, `.text()`.

---

### Component 2: `lib/screens/figma_mcp_screen.dart` (Design to Code Screen)

#### [MODIFY] [figma_mcp_screen.dart](file:///Users/tenoliu/Downloads/m3_demo_app/lib/screens/figma_mcp_screen.dart)
- Clean up external Figma URL/web references.
- Add sub-tabs:
  1. **Agent-Ready Component Spec** (Astryx concept demo with live Button preview, Do/Don't cards, raw JSON viewer).
  2. **Code Generation Inspector** (Restored spec widget & code view).

---

## Verification Plan

### Automated Tests
- Create `test/agent_spec_test.dart` to verify:
  - `AgentComponentRegistry` correctly registers `agentButtonEntry`.
  - `getJson('AgentButton')` returns valid JSON with `bestPractices` containing `guidance` boolean flags.
  - `AgentButton` renders correctly across variants.

### Manual Verification
- Launch web app, open **Design to Code** tab.
- Switch between **Agent-Ready Spec** and **Code Inspector** sub-tabs.
- Test button interactions and inspect the raw JSON output in the live JSON viewer.
