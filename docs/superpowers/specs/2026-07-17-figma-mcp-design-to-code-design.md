# Figma MCP Design-to-Code Tab Design (v2 Minimal Console)

## Overview
This design updates the Figma MCP tab (`FigmaMcpScreen`) into a sleek, minimal, 3-section console for pasting Figma design URLs and dynamically extracting, inspecting, and rendering UI designs as Material 3 Flutter widgets in real time.

## Key Features & UI Structure

### 1. Minimal URL Input & Connection Header
- **MCP Status Indicator**: Displays `Figma MCP: Connected` status badge, latency metric, and server status.
- **Figma URL Input Field**: Primary input field accepting full Figma URLs (e.g. `https://www.figma.com/design/KEY/Title?node-id=124-8901`) or raw node IDs.
- **"Restore UI Design" Action Button**: Triggers link parsing, token mapping, console log updates, and UI restoration.
- **Sample URL Preset Chips**: Quick fill chips for instant testing:
  - `Button Node` (`https://www.figma.com/design/demo/m3?node-id=124-8901`)
  - `Card Node` (`https://www.figma.com/design/demo/m3?node-id=205-4312`)
  - `Form Input Node` (`https://www.figma.com/design/demo/m3?node-id=410-9088`)

### 2. UI Result Preview Canvas
- Clean, prominent surface displaying the live rendered Flutter Material 3 widget generated from the parsed Figma design.
- Adapts dynamically to global app theme changes (Light/Dark mode and dynamic seed colors).

### 3. Restoration Console & Code Output
- **Tabbed Log / Code View**:
  - **Console Logs Tab**: Terminal-style console displaying step-by-step restoration logs:
    - Connection verification (`[MCP] Connected...`)
    - URL parsing (`[URL] Parsed fileKey & nodeId...`)
    - Token extraction (`[Tokens] Mapped Figma variables to M3 ThemeData...`)
    - Layout reconstruction (`[UI] Reconstructed AutoLayout tree...`)
  - **Generated Flutter M3 Code Tab**: Complete synthesized Dart code with one-click copy to clipboard.

## URL Parsing & Spec Engine
- URL regex parser extracting `fileKey` and `nodeId` (converting `-` to `:`).
- Dynamic layout compiler translating AutoLayout frames into Flutter `Flex`, `Row`, `Column`, `Padding`, and M3 Composables.
