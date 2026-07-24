import 'package:flutter/material.dart';

class SelectionScreen extends StatelessWidget {
  const SelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                SelectionScreenNewOS(),
                SelectionScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SelectionScreenNewOS extends StatefulWidget {
  const SelectionScreenNewOS({super.key});

  @override
  State<SelectionScreenNewOS> createState() => _SelectionScreenNewOSState();
}

class _SelectionScreenNewOSState extends State<SelectionScreenNewOS> {
  // Checkbox States
  bool _checkboxVal1 = false;
  bool _checkboxVal2 = true;
  bool? _parentCheckboxVal = false;
  bool _childCheckboxVal1 = false;
  bool _childCheckboxVal2 = false;

  // Radio States
  int _radioValue = 1;

  // Switch States
  bool _switchVal1 = false;
  bool _switchVal2 = true;
  bool _switchVal3 = false;
  bool _switchVal4 = true;

  // Slider States
  double _sliderVal1 = 30.0;
  double _sliderVal2 = 2.0;
  RangeValues _rangeSliderVal = const RangeValues(20.0, 80.0);

  void _updateParentCheckbox() {
    setState(() {
      if (_childCheckboxVal1 && _childCheckboxVal2) {
        _parentCheckboxVal = true;
      } else if (!_childCheckboxVal1 && !_childCheckboxVal2) {
        _parentCheckboxVal = false;
      } else {
        _parentCheckboxVal = null; // Tristate intermediate state
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Selection Controls',
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 8.0),
          Text(
            'Selection controls allow users to select options, toggle settings, or adjust values. They include checkboxes, radio buttons, switches, and sliders.',
            style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24.0),

          // 1. Checkboxes & CheckboxListTile Card
          _buildComponentCard(
            title: 'Checkboxes & CheckboxListTile',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 16.0,
                  runSpacing: 8.0,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Checkbox(
                          value: _checkboxVal1,
                          onChanged: (val) {
                            setState(() => _checkboxVal1 = val ?? false);
                          },
                        ),
                        const Text('Unselected'),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Checkbox(
                          value: _checkboxVal2,
                          onChanged: (val) {
                            setState(() => _checkboxVal2 = val ?? false);
                          },
                        ),
                        const Text('Selected'),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Checkbox(
                          value: false,
                          onChanged: null,
                        ),
                        Text(
                          'Disabled Unselected',
                          style: TextStyle(color: theme.disabledColor),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Checkbox(
                          value: true,
                          onChanged: null,
                        ),
                        Text(
                          'Disabled Selected',
                          style: TextStyle(color: theme.disabledColor),
                        ),
                      ],
                    ),
                  ],
                ),
                const Divider(height: 24.0),
                Text(
                  'Parent-Child Tristate Checkboxes:',
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 8.0),
                Row(
                  children: [
                    Checkbox(
                      tristate: true,
                      value: _parentCheckboxVal,
                      onChanged: (val) {
                        setState(() {
                          _parentCheckboxVal = val;
                          _childCheckboxVal1 = val ?? false;
                          _childCheckboxVal2 = val ?? false;
                        });
                      },
                    ),
                    const Text('Parent (Select All)'),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 24.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: _childCheckboxVal1,
                            onChanged: (val) {
                              setState(() {
                                _childCheckboxVal1 = val ?? false;
                                _updateParentCheckbox();
                              });
                            },
                          ),
                          const Text('Child Item 1'),
                        ],
                      ),
                      Row(
                        children: [
                          Checkbox(
                            value: _childCheckboxVal2,
                            onChanged: (val) {
                              setState(() {
                                _childCheckboxVal2 = val ?? false;
                                _updateParentCheckbox();
                              });
                            },
                          ),
                          const Text('Child Item 2'),
                        ],
                      ),
                    ],
                  ),
                ),
                const Divider(height: 24.0),
                Text(
                  'CheckboxListTile (Native Full Row Selection):',
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 8.0),
                CheckboxListTile(
                  title: const Text('Enable Push Notifications'),
                  subtitle: const Text('Receive real-time alerts on your device'),
                  value: _checkboxVal1,
                  onChanged: (val) => setState(() => _checkboxVal1 = val ?? false),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // 2. Radio Buttons & RadioListTile Card
          _buildComponentCard(
            title: 'Radio Buttons & RadioListTile',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 16.0,
                  runSpacing: 8.0,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Radio<int>(
                          value: 1,
                          groupValue: _radioValue,
                          onChanged: (val) {
                            setState(() => _radioValue = val ?? 1);
                          },
                        ),
                        const Text('Option 1'),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Radio<int>(
                          value: 2,
                          groupValue: _radioValue,
                          onChanged: (val) {
                            setState(() => _radioValue = val ?? 1);
                          },
                        ),
                        const Text('Option 2'),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Radio<int>(
                          value: 3,
                          groupValue: 1,
                          onChanged: null,
                        ),
                        Text(
                          'Disabled Radio',
                          style: TextStyle(color: theme.disabledColor),
                        ),
                      ],
                    ),
                  ],
                ),
                const Divider(height: 24.0),
                Text(
                  'RadioListTile (Native Option Selection):',
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 8.0),
                RadioListTile<int>(
                  title: const Text('Standard Delivery'),
                  subtitle: const Text('Arrives in 3-5 business days (Free)'),
                  value: 1,
                  groupValue: _radioValue,
                  onChanged: (val) => setState(() => _radioValue = val ?? 1),
                ),
                RadioListTile<int>(
                  title: const Text('Express Delivery'),
                  subtitle: const Text('Arrives tomorrow morning (+\$15.00)'),
                  value: 2,
                  groupValue: _radioValue,
                  onChanged: (val) => setState(() => _radioValue = val ?? 1),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // 3. Switches & SwitchListTile Card
          _buildComponentCard(
            title: 'Switches & SwitchListTile',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 24.0,
                  runSpacing: 16.0,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Switch(
                          value: _switchVal1,
                          onChanged: (val) {
                            setState(() => _switchVal1 = val);
                          },
                        ),
                        const SizedBox(width: 8.0),
                        const Text('Basic Switch'),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Switch(
                          value: _switchVal2,
                          thumbIcon: WidgetStateProperty.resolveWith<Icon?>(
                            (states) {
                              if (states.contains(WidgetState.selected)) {
                                return const Icon(Icons.check);
                              }
                              return const Icon(Icons.close);
                            },
                          ),
                          onChanged: (val) {
                            setState(() => _switchVal2 = val);
                          },
                        ),
                        const SizedBox(width: 8.0),
                        const Text('Thumb Check/Close Icons'),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Switch(
                          value: _switchVal3,
                          thumbIcon: WidgetStateProperty.resolveWith<Icon?>(
                            (states) => const Icon(Icons.nights_stay),
                          ),
                          onChanged: (val) {
                            setState(() => _switchVal3 = val);
                          },
                        ),
                        const SizedBox(width: 8.0),
                        const Text('Custom Night Icon'),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Switch(
                          value: false,
                          onChanged: null,
                        ),
                        const SizedBox(width: 8.0),
                        Text(
                          'Disabled Off',
                          style: TextStyle(color: theme.disabledColor),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Switch(
                          value: true,
                          onChanged: null,
                        ),
                        const SizedBox(width: 8.0),
                        Text(
                          'Disabled On',
                          style: TextStyle(color: theme.disabledColor),
                        ),
                      ],
                    ),
                  ],
                ),
                const Divider(height: 24.0),
                Text(
                  'SwitchListTile (Setting Item Tile):',
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 8.0),
                SwitchListTile(
                  secondary: const Icon(Icons.dark_mode_outlined),
                  title: const Text('Automatic Dark Mode'),
                  subtitle: const Text('Adjust color palette dynamically based on system time'),
                  value: _switchVal4,
                  onChanged: (val) => setState(() => _switchVal4 = val),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // 4. Sliders Card
          _buildComponentCard(
            title: 'Sliders (Continuous, Discrete, RangeSlider)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Continuous Slider: ${_sliderVal1.round()}'),
                Slider(
                  value: _sliderVal1,
                  min: 0.0,
                  max: 100.0,
                  onChanged: (val) {
                    setState(() => _sliderVal1 = val);
                  },
                ),
                const SizedBox(height: 16.0),
                Text('Discrete Slider (5 Divisions): ${_sliderVal2.round()}'),
                Slider(
                  value: _sliderVal2,
                  min: 0.0,
                  max: 5.0,
                  divisions: 5,
                  label: _sliderVal2.round().toString(),
                  onChanged: (val) {
                    setState(() => _sliderVal2 = val);
                  },
                ),
                const SizedBox(height: 16.0),
                Text(
                  'Range Slider: ${_rangeSliderVal.start.round()} - ${_rangeSliderVal.end.round()}',
                ),
                RangeSlider(
                  values: _rangeSliderVal,
                  min: 0.0,
                  max: 100.0,
                  divisions: 10,
                  labels: RangeLabels(
                    _rangeSliderVal.start.round().toString(),
                    _rangeSliderVal.end.round().toString(),
                  ),
                  onChanged: (values) {
                    setState(() => _rangeSliderVal = values);
                  },
                ),
                const SizedBox(height: 16.0),
                Text(
                  'Disabled Slider:',
                  style: TextStyle(color: theme.disabledColor),
                ),
                const Slider(
                  value: 40.0,
                  min: 0.0,
                  max: 100.0,
                  onChanged: null,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // 5. Date & Time Pickers Card
          _buildComponentCard(
            title: 'Date & Time Pickers',
            child: Wrap(
              spacing: 16.0,
              runSpacing: 16.0,
              children: [
                ElevatedButton.icon(
                  onPressed: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2030),
                    );
                    if (picked != null && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Selected Date: ${picked.toLocal().toString().split(' ')[0]}')),
                      );
                    }
                  },
                  icon: const Icon(Icons.calendar_month),
                  label: const Text('Show Date Picker'),
                ),
                ElevatedButton.icon(
                  onPressed: () async {
                    final TimeOfDay? picked = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                    );
                    if (picked != null && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Selected Time: ${picked.format(context)}')),
                      );
                    }
                  },
                  icon: const Icon(Icons.access_time),
                  label: const Text('Show Time Picker'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComponentCard({required String title, required Widget child}) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: Theme.of(context).colorScheme.outlineVariant,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const Divider(height: 24.0),
            child,
          ],
        ),
      ),
    );
  }
}

class SelectionScreenMaterial extends StatefulWidget {
  const SelectionScreenMaterial({super.key});

  @override
  State<SelectionScreenMaterial> createState() => _SelectionScreenMaterialState();
}

class _SelectionScreenMaterialState extends State<SelectionScreenMaterial> {
  // Checkbox States
  bool _checkboxVal1 = false;
  bool _checkboxVal2 = true;
  bool? _parentCheckboxVal = false;
  bool _childCheckboxVal1 = false;
  bool _childCheckboxVal2 = false;

  // Radio States
  int _radioValue = 1;

  // Switch States
  bool _switchVal1 = false;
  bool _switchVal2 = true;
  bool _switchVal3 = false;
  bool _switchVal4 = true;

  // Slider States
  double _sliderVal1 = 30.0;
  double _sliderVal2 = 2.0;
  RangeValues _rangeSliderVal = const RangeValues(20.0, 80.0);

  void _updateParentCheckbox() {
    setState(() {
      if (_childCheckboxVal1 && _childCheckboxVal2) {
        _parentCheckboxVal = true;
      } else if (!_childCheckboxVal1 && !_childCheckboxVal2) {
        _parentCheckboxVal = false;
      } else {
        _parentCheckboxVal = null; // Tristate intermediate state
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Selection Controls',
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 8.0),
          Text(
            'Selection controls allow users to select options, toggle settings, or adjust values. They include checkboxes, radio buttons, switches, and sliders.',
            style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24.0),

          // 1. Checkboxes & CheckboxListTile Card
          _buildComponentCard(
            title: 'Checkboxes & CheckboxListTile',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 16.0,
                  runSpacing: 8.0,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Checkbox(
                          value: _checkboxVal1,
                          onChanged: (val) {
                            setState(() => _checkboxVal1 = val ?? false);
                          },
                        ),
                        const Text('Unselected'),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Checkbox(
                          value: _checkboxVal2,
                          onChanged: (val) {
                            setState(() => _checkboxVal2 = val ?? false);
                          },
                        ),
                        const Text('Selected'),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Checkbox(
                          value: false,
                          onChanged: null,
                        ),
                        Text(
                          'Disabled Unselected',
                          style: TextStyle(color: theme.disabledColor),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Checkbox(
                          value: true,
                          onChanged: null,
                        ),
                        Text(
                          'Disabled Selected',
                          style: TextStyle(color: theme.disabledColor),
                        ),
                      ],
                    ),
                  ],
                ),
                const Divider(height: 24.0),
                Text(
                  'Parent-Child Tristate Checkboxes:',
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 8.0),
                Row(
                  children: [
                    Checkbox(
                      tristate: true,
                      value: _parentCheckboxVal,
                      onChanged: (val) {
                        setState(() {
                          _parentCheckboxVal = val;
                          _childCheckboxVal1 = val ?? false;
                          _childCheckboxVal2 = val ?? false;
                        });
                      },
                    ),
                    const Text('Parent (Select All)'),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 24.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: _childCheckboxVal1,
                            onChanged: (val) {
                              setState(() {
                                _childCheckboxVal1 = val ?? false;
                                _updateParentCheckbox();
                              });
                            },
                          ),
                          const Text('Child Item 1'),
                        ],
                      ),
                      Row(
                        children: [
                          Checkbox(
                            value: _childCheckboxVal2,
                            onChanged: (val) {
                              setState(() {
                                _childCheckboxVal2 = val ?? false;
                                _updateParentCheckbox();
                              });
                            },
                          ),
                          const Text('Child Item 2'),
                        ],
                      ),
                    ],
                  ),
                ),
                const Divider(height: 24.0),
                Text(
                  'CheckboxListTile (Native Full Row Selection):',
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 8.0),
                CheckboxListTile(
                  title: const Text('Enable Push Notifications'),
                  subtitle: const Text('Receive real-time alerts on your device'),
                  value: _checkboxVal1,
                  onChanged: (val) => setState(() => _checkboxVal1 = val ?? false),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // 2. Radio Buttons & RadioListTile Card
          _buildComponentCard(
            title: 'Radio Buttons & RadioListTile',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 16.0,
                  runSpacing: 8.0,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Radio<int>(
                          value: 1,
                          groupValue: _radioValue,
                          onChanged: (val) {
                            setState(() => _radioValue = val ?? 1);
                          },
                        ),
                        const Text('Option 1'),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Radio<int>(
                          value: 2,
                          groupValue: _radioValue,
                          onChanged: (val) {
                            setState(() => _radioValue = val ?? 1);
                          },
                        ),
                        const Text('Option 2'),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Radio<int>(
                          value: 3,
                          groupValue: 1,
                          onChanged: null,
                        ),
                        Text(
                          'Disabled Radio',
                          style: TextStyle(color: theme.disabledColor),
                        ),
                      ],
                    ),
                  ],
                ),
                const Divider(height: 24.0),
                Text(
                  'RadioListTile (Native Option Selection):',
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 8.0),
                RadioListTile<int>(
                  title: const Text('Standard Delivery'),
                  subtitle: const Text('Arrives in 3-5 business days (Free)'),
                  value: 1,
                  groupValue: _radioValue,
                  onChanged: (val) => setState(() => _radioValue = val ?? 1),
                ),
                RadioListTile<int>(
                  title: const Text('Express Delivery'),
                  subtitle: const Text('Arrives tomorrow morning (+\$15.00)'),
                  value: 2,
                  groupValue: _radioValue,
                  onChanged: (val) => setState(() => _radioValue = val ?? 1),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // 3. Switches & SwitchListTile Card
          _buildComponentCard(
            title: 'Switches & SwitchListTile',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 24.0,
                  runSpacing: 16.0,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Switch(
                          value: _switchVal1,
                          onChanged: (val) {
                            setState(() => _switchVal1 = val);
                          },
                        ),
                        const SizedBox(width: 8.0),
                        const Text('Basic Switch'),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Switch(
                          value: _switchVal2,
                          thumbIcon: WidgetStateProperty.resolveWith<Icon?>(
                            (states) {
                              if (states.contains(WidgetState.selected)) {
                                return const Icon(Icons.check);
                              }
                              return const Icon(Icons.close);
                            },
                          ),
                          onChanged: (val) {
                            setState(() => _switchVal2 = val);
                          },
                        ),
                        const SizedBox(width: 8.0),
                        const Text('Thumb Check/Close Icons'),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Switch(
                          value: _switchVal3,
                          thumbIcon: WidgetStateProperty.resolveWith<Icon?>(
                            (states) => const Icon(Icons.nights_stay),
                          ),
                          onChanged: (val) {
                            setState(() => _switchVal3 = val);
                          },
                        ),
                        const SizedBox(width: 8.0),
                        const Text('Custom Night Icon'),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Switch(
                          value: false,
                          onChanged: null,
                        ),
                        const SizedBox(width: 8.0),
                        Text(
                          'Disabled Off',
                          style: TextStyle(color: theme.disabledColor),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Switch(
                          value: true,
                          onChanged: null,
                        ),
                        const SizedBox(width: 8.0),
                        Text(
                          'Disabled On',
                          style: TextStyle(color: theme.disabledColor),
                        ),
                      ],
                    ),
                  ],
                ),
                const Divider(height: 24.0),
                Text(
                  'SwitchListTile (Setting Item Tile):',
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 8.0),
                SwitchListTile(
                  secondary: const Icon(Icons.dark_mode_outlined),
                  title: const Text('Automatic Dark Mode'),
                  subtitle: const Text('Adjust color palette dynamically based on system time'),
                  value: _switchVal4,
                  onChanged: (val) => setState(() => _switchVal4 = val),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // 4. Sliders Card
          _buildComponentCard(
            title: 'Sliders (Continuous, Discrete, RangeSlider)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Continuous Slider: ${_sliderVal1.round()}'),
                Slider(
                  value: _sliderVal1,
                  min: 0.0,
                  max: 100.0,
                  onChanged: (val) {
                    setState(() => _sliderVal1 = val);
                  },
                ),
                const SizedBox(height: 16.0),
                Text('Discrete Slider (5 Divisions): ${_sliderVal2.round()}'),
                Slider(
                  value: _sliderVal2,
                  min: 0.0,
                  max: 5.0,
                  divisions: 5,
                  label: _sliderVal2.round().toString(),
                  onChanged: (val) {
                    setState(() => _sliderVal2 = val);
                  },
                ),
                const SizedBox(height: 16.0),
                Text(
                  'Range Slider: ${_rangeSliderVal.start.round()} - ${_rangeSliderVal.end.round()}',
                ),
                RangeSlider(
                  values: _rangeSliderVal,
                  min: 0.0,
                  max: 100.0,
                  divisions: 10,
                  labels: RangeLabels(
                    _rangeSliderVal.start.round().toString(),
                    _rangeSliderVal.end.round().toString(),
                  ),
                  onChanged: (values) {
                    setState(() => _rangeSliderVal = values);
                  },
                ),
                const SizedBox(height: 16.0),
                Text(
                  'Disabled Slider:',
                  style: TextStyle(color: theme.disabledColor),
                ),
                const Slider(
                  value: 40.0,
                  min: 0.0,
                  max: 100.0,
                  onChanged: null,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // 5. Date & Time Pickers Card
          _buildComponentCard(
            title: 'Date & Time Pickers',
            child: Wrap(
              spacing: 16.0,
              runSpacing: 16.0,
              children: [
                ElevatedButton.icon(
                  onPressed: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2030),
                    );
                    if (picked != null && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Selected Date: ${picked.toLocal().toString().split(' ')[0]}')),
                      );
                    }
                  },
                  icon: const Icon(Icons.calendar_month),
                  label: const Text('Show Date Picker'),
                ),
                ElevatedButton.icon(
                  onPressed: () async {
                    final TimeOfDay? picked = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                    );
                    if (picked != null && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Selected Time: ${picked.format(context)}')),
                      );
                    }
                  },
                  icon: const Icon(Icons.access_time),
                  label: const Text('Show Time Picker'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComponentCard({required String title, required Widget child}) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: Theme.of(context).colorScheme.outlineVariant,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const Divider(height: 24.0),
            child,
          ],
        ),
      ),
    );
  }
}
