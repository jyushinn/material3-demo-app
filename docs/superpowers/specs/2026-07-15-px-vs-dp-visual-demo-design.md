# PX vs DP Visual Demonstration Design Spec

## Goal
Provide an interactive educational and visual demonstration tool within the `m3_demo_app` Flutter gallery that explains the fundamental differences between `px` (physical pixels) and `dp` (density-independent pixels / dip). Show real-time rendering visual discrepancies when design specs give pixel values vs dp values across diverse device resolutions and density scale factors.

## Placement & Navigation
- Add a new navigation entry `PX vs DP Visual Demo` (Icon: `Icons.aspect_ratio`) in `lib/screens/home_screen.dart` drawer destinations.
- Create a new screen file: [px_vs_dp_screen.dart](file:///Users/tenoliu/Downloads/m3_demo_app/lib/screens/px_vs_dp_screen.dart).

## User Interface & Features

### 1. Educational Header & Density Scale Quick Matrix
- Clear explanation of `px`, `dp`, `dpi`, and `DPR` (Device Pixel Ratio).
- Formula badge: $1dp = 1px \text{ at } 160dpi$, $px = dp \times DPR$.
- Density quick table showing standard Android scale factors:
  - `mdpi`: 1.0x (160 dpi)
  - `hdpi`: 1.5x (240 dpi)
  - `xhdpi`: 2.0x (320 dpi)
  - `xxhdpi`: 3.0x (480 dpi)
  - `xxxhdpi`: 4.0x (640 dpi)

### 2. Interactive Calculator & Scale Controls
- **Input Value Slider / Field**: Target size value $V$ (e.g., 48, 100, 200).
- **Preset Device Profiles**:
  - Standard Smartphone (`1080x2400`, `xxhdpi 3.0x`)
  - Budget Phone (`720x1280`, `hdpi 1.5x`)
  - High-end Flagship (`1440x3200`, `xxxhdpi 4.0x`)
  - Tablet (`1600x2560`, `xhdpi 2.0x`)
  - Baseline Old Device (`480x800`, `mdpi 1.0x`)
- Custom sliders for Device Pixel Ratio ($1.0\times \sim 4.0\times$) and Simulated Physical Resolution.

### 3. Visual Dual-Device Preview Canvas
- Side-by-side comparison cards:
  - **Left Card (Fixed PX Mode)**: Illustrates direct pixel rendering ($size_{logical} = V / DPR$). High density screens suffer severe visual shrinking and inadequate tap target size.
  - **Right Card (Density-Independent DP Mode)**: Illustrates proper DP scaling ($size_{physical} = V \times DPR$). Preserves consistent physical size across all pixel density environments.
- **Component Test Switcher**:
  - Simple Bounding Box (`Box`)
  - Material 3 Action Button (`ElevatedButton` / `IconButton`)
  - Typography (`Text` px vs sp/dp)
  - Card Layout & Padding (`Card`)

## Components Structure
- `lib/screens/px_vs_dp_screen.dart` (Main screen wrapper & state holder)
- Sub-widgets embedded within screen:
  - Header & Info Card
  - Density Controller & Formula Card
  - Dual Device Frame Visualizer widget

## Verification & Self-Review
- All calculations verified against Android / Flutter density specification standards.
- Dark mode and dynamic theme integration supported.
- Responsive design across wide and narrow desktop/mobile screens.
