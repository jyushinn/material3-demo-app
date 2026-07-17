# Figma MCP Design-to-Code Tab Design

## Overview
This design introduces a new tab in the Material 3 Demo Flutter application (`m3_demo_app`) to demonstrate the end-to-end capabilities of connecting Figma via Model Context Protocol (MCP) to transform design specifications into production-ready Material 3 Flutter widgets and code in real time.

## Navigation & Architecture
- **Tab Integration**: Appended as destination #11 in `lib/screens/home_screen.dart`.
  - Icon: `Icons.hub_outlined` (Selected: `Icons.hub`)
  - Label: `Figma MCP (Design to Code)`
- **Screen Location**: `lib/screens/figma_mcp_screen.dart` (`FigmaMcpScreen`)

## Key Features & UI Structure

### 1. Connection Header & Controls
- **MCP Connection Status Banner**:
  - Displays real-time status indicator (`Connected` badge, latency metric, and detected tool capabilities like `get_variable_defs`).
- **Figma Node Input & Preset Selector**:
  - Interactive input field for Figma node IDs or URL strings.
  - Dropdown preset menu with preconfigured design node samples:
    1. **M3 Expressive Primary Button Node** (Variants, Padding, Ripple, Corner Radius)
    2. **M3 Elevation Card Node** (Tonal Surface, Stroke, Elevation, Content Layout)
    3. **M3 Selection Control Switch Node** (State Variants, Icon Slot, Color Tokens)

### 2. Main Split View (Responsive Layout)
- **Left Column (Design Inspection & Token Extraction)**:
  - **Figma Node Inspector**: Formatted JSON viewer of raw Figma autolayout attributes (flex direction, padding, gap, corner radius, fill paint, typography).
  - **M3 Design Token Mapper**: Table mapping Figma variables and raw values to standard `Theme.of(context).colorScheme` and `textTheme` tokens.

- **Right Column (Code Synthesis & Live Preview)**:
  - **Live Component Renderer**: Real-time widget instance built from the active Figma Node specification, responsive to global app light/dark theme toggles and dynamic seed colors.
  - **Dart Code Viewer**: Synthesized Flutter Dart code snippet with syntax highlighting, code structure breakdown, and a one-click "Copy to Clipboard" action.

## Implementation Details
- **State Management**: Local `StatefulWidget` managing selected preset, connection status, parsed node spec, and generated Flutter code.
- **Unit & Integration Testing**: Tests covering tab navigation in `HomeScreen` and rendering/interaction in `FigmaMcpScreen`.
