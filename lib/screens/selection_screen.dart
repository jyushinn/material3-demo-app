import 'package:flutter/material.dart';

class SelectionScreen extends StatefulWidget {
  const SelectionScreen({super.key});

  @override
  State<SelectionScreen> createState() => _SelectionScreenState();
}

class _SelectionScreenState extends State<SelectionScreen> {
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
        _parentCheckboxVal = null; // Tristate (null represents intermediate state)
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Selection Controls',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8.0),
          Text(
            'Selection controls allow users to select options, toggle settings, or adjust values. They include checkboxes, radio buttons, switches, and sliders.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24.0),

          // Checkbox Card
          _buildComponentCard(
            title: 'Checkboxes',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Checkbox(
                      value: _checkboxVal1,
                      onChanged: (val) {
                        setState(() => _checkboxVal1 = val ?? false);
                      },
                    ),
                    const Text('Unselected Checkbox'),
                  ],
                ),
                Row(
                  children: [
                    Checkbox(
                      value: _checkboxVal2,
                      onChanged: (val) {
                        setState(() => _checkboxVal2 = val ?? false);
                      },
                    ),
                    const Text('Selected Checkbox'),
                  ],
                ),
                Row(
                  children: [
                    const Checkbox(
                      value: false,
                      onChanged: null,
                    ),
                    Text(
                      'Disabled Checkbox',
                      style: TextStyle(
                        color: Theme.of(context).disabledColor,
                      ),
                    ),
                  ],
                ),
                const Divider(height: 24.0),
                const Text(
                  'Parent-Child (Tristate) Checkboxes:',
                  style: TextStyle(fontWeight: FontWeight.w500),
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
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Radio Buttons Card
          _buildComponentCard(
            title: 'Radio Buttons',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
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
                  children: [
                    Radio<int>(
                      value: 3,
                      groupValue: _radioValue,
                      onChanged: (val) {
                        setState(() => _radioValue = val ?? 1);
                      },
                    ),
                    const Text('Option 3'),
                  ],
                ),
                Row(
                  children: [
                    const Radio<int>(
                      value: 4,
                      groupValue: 1,
                      onChanged: null,
                    ),
                    Text(
                      'Disabled Option',
                      style: TextStyle(
                        color: Theme.of(context).disabledColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Switches Card
          _buildComponentCard(
            title: 'Switches',
            child: Wrap(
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
                    const Text('Switch with Thumb Icons'),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Switch(
                      value: _switchVal3,
                      thumbIcon: WidgetStateProperty.resolveWith<Icon?>(
                        (states) {
                          return const Icon(Icons.nights_stay);
                        },
                      ),
                      onChanged: (val) {
                        setState(() => _switchVal3 = val);
                      },
                    ),
                    const SizedBox(width: 8.0),
                    const Text('Custom Icon'),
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
                      'Disabled Switch',
                      style: TextStyle(
                        color: Theme.of(context).disabledColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Sliders Card
          _buildComponentCard(
            title: 'Sliders',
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
                Text('Discrete Slider (with tick marks): ${_sliderVal2.round()}'),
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
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Date & Time Pickers Card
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
                    if (picked != null) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Selected Date: ${picked.toLocal().toString().split(' ')[0]}')),
                        );
                      }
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
                    if (picked != null) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Selected Time: ${picked.format(context)}')),
                        );
                      }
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
