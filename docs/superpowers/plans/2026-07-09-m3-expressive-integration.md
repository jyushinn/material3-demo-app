# M3 Expressive Integration Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add `m3e_core` package and visualize its morphing shapes and spring buttons.

**Architecture:** Use `M3EContainer` and `M3EFilledButton` widgets from `package:m3e_core/m3e_core.dart` in `lib/screens/design_system_screen.dart`.

**Tech Stack:** Flutter, m3e_core package.

## Global Constraints
- Do not break existing page structure.
- Add `m3e_core` to `pubspec.yaml`.

---

### Task 1: Add Dependency

**Files:**
- Modify: `pubspec.yaml`

- [ ] **Step 1: Edit `pubspec.yaml` to append dependency**
  Add `m3e_core: ^0.1.1` under `dependencies`.
  
  ```yaml
  dependencies:
    flutter:
      sdk: flutter
    cupertino_icons: ^1.0.6
    m3e_core: ^0.1.1
  ```

---

### Task 2: Update Design System Screen

**Files:**
- Modify: `lib/screens/design_system_screen.dart`

- [ ] **Step 1: Import package and append M3E section**
  Modify the top of `lib/screens/design_system_screen.dart` to add the import, and append the M3E card to the widgets list.
  
  ```dart
  import 'package:flutter/material.dart';
  import 'package:m3e_core/m3e_core.dart';
  ```

  And at the end of the `Column` in `build(BuildContext context)`:
  ```dart
            // 4. Motion Lab Card
            const MotionLabCard(),
            const SizedBox(height: 16.0),

            // 5. M3 Expressive (M3E) Card
            Card(
              clipBehavior: Clip.antiAlias,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('🎨 Material 3 Expressive (M3E) Showcase', style: textTheme.titleLarge),
                    const SizedBox(height: 8.0),
                    Text(
                      'Physic-based animations, shape morphing, and expressive spring behaviors.',
                      style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                    ),
                    const SizedBox(height: 20.0),
                    Text('Expressive Shape Containers', style: textTheme.titleMedium),
                    const SizedBox(height: 12.0),
                    Wrap(
                      spacing: 16.0,
                      runSpacing: 16.0,
                      children: [
                        Column(
                          children: [
                            M3EContainer.flower(
                              width: 80,
                              height: 80,
                              color: colorScheme.primary,
                            ),
                            const SizedBox(height: 4.0),
                            Text('Flower', style: textTheme.bodySmall),
                          ],
                        ),
                        Column(
                          children: [
                            M3EContainer.gem(
                              width: 80,
                              height: 80,
                              color: colorScheme.secondary,
                            ),
                            const SizedBox(height: 4.0),
                            Text('Gem', style: textTheme.bodySmall),
                          ],
                        ),
                        Column(
                          children: [
                            M3EContainer.softBurst(
                              width: 80,
                              height: 80,
                              color: colorScheme.tertiary,
                            ),
                            const SizedBox(height: 4.0),
                            Text('Soft Burst', style: textTheme.bodySmall),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 24.0),
                    Text('Expressive Tactile Buttons', style: textTheme.titleMedium),
                    const SizedBox(height: 12.0),
                    Wrap(
                      spacing: 16.0,
                      runSpacing: 16.0,
                      children: [
                        M3EFilledButton(
                          onPressed: () {},
                          child: const Text('Spring Filled Button'),
                        ),
                        M3EOutlinedButton(
                          onPressed: () {},
                          child: const Text('Spring Outlined'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
  ```

- [ ] **Step 2: Confirm compile correctness and run pub get**
