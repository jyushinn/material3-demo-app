import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AlarmFormContent extends StatefulWidget {
  final VoidCallback onCancel;
  final ValueChanged<Map<String, dynamic>> onSave;

  const AlarmFormContent({
    super.key,
    required this.onCancel,
    required this.onSave,
  });

  @override
  State<AlarmFormContent> createState() => _AlarmFormContentState();
}

class _AlarmFormContentState extends State<AlarmFormContent> {
  int _selectedHour = 7;
  int _selectedMinute = 0;
  String _selectedPeriod = 'AM';
  String _label = 'Alarm';
  final List<bool> _repeatDays = List.generate(7, (_) => false);
  bool _snooze = true;
  bool _vibrate = true;

  final List<String> _weekdays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: Colors.transparent,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppBar(
            elevation: 0,
            scrolledUnderElevation: 0,
            backgroundColor: Colors.transparent,
            centerTitle: true,
            leading: IconButton(
              onPressed: widget.onCancel,
              icon: const Icon(Icons.close),
              color: theme.colorScheme.error,
              tooltip: 'Cancel',
            ),
            title: Text(
              'New Alarm',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  widget.onSave({
                    'time': '$_selectedHour:${_selectedMinute.toString().padLeft(2, '0')} $_selectedPeriod',
                    'label': _label,
                    'repeat': _repeatDays,
                    'snooze': _snooze,
                    'vibrate': _vibrate,
                  });
                },
                icon: const Icon(Icons.check),
                color: theme.colorScheme.primary,
                tooltip: 'Save',
              ),
            ],
          ),
          const Divider(height: 1),

          // Scrollable content
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                // iOS Cupertino style Wheel Time Picker
                Container(
                  height: 180,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Hour Wheel
                      SizedBox(
                        width: 70,
                        child: CupertinoPicker(
                          itemExtent: 40,
                          scrollController: FixedExtentScrollController(initialItem: 6), // 7
                          onSelectedItemChanged: (index) {
                            setState(() => _selectedHour = index + 1);
                          },
                          children: List.generate(12, (index) => Center(
                            child: Text(
                              '${index + 1}',
                              style: theme.textTheme.titleLarge?.copyWith(
                                color: theme.colorScheme.onSurface,
                              ),
                            ),
                          )),
                        ),
                      ),
                      Text(':', style: theme.textTheme.titleLarge),
                      // Minute Wheel
                      SizedBox(
                        width: 70,
                        child: CupertinoPicker(
                          itemExtent: 40,
                          scrollController: FixedExtentScrollController(initialItem: 0),
                          onSelectedItemChanged: (index) {
                            setState(() => _selectedMinute = index);
                          },
                          children: List.generate(60, (index) => Center(
                            child: Text(
                              index.toString().padLeft(2, '0'),
                              style: theme.textTheme.titleLarge?.copyWith(
                                color: theme.colorScheme.onSurface,
                              ),
                            ),
                          )),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // AM / PM Wheel
                      SizedBox(
                        width: 70,
                        child: CupertinoPicker(
                          itemExtent: 40,
                          scrollController: FixedExtentScrollController(initialItem: 0),
                          onSelectedItemChanged: (index) {
                            setState(() => _selectedPeriod = index == 0 ? 'AM' : 'PM');
                          },
                          children: [
                            Center(
                              child: Text(
                                'AM',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: theme.colorScheme.onSurface,
                                ),
                              ),
                            ),
                            Center(
                              child: Text(
                                'PM',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: theme.colorScheme.onSurface,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Label field
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Label',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.label_outline),
                  ),
                  onChanged: (value) => setState(() => _label = value),
                ),
                const SizedBox(height: 20),

                // Repeat Choice Chips
                Text(
                  'Repeat',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(7, (index) {
                    final isSelected = _repeatDays[index];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _repeatDays[index] = !isSelected;
                        });
                      },
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected
                              ? theme.colorScheme.primaryContainer
                              : theme.colorScheme.surfaceContainerHigh,
                          border: Border.all(
                            color: isSelected
                                ? theme.colorScheme.primary
                                : theme.colorScheme.outlineVariant,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          _weekdays[index],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: isSelected
                                ? theme.colorScheme.onPrimaryContainer
                                : theme.colorScheme.onSurface,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 24),

                // Switches
                Card(
                  elevation: 0,
                  color: theme.colorScheme.surfaceContainerLow,
                  child: Column(
                    children: [
                      SwitchListTile(
                        title: const Text('Snooze'),
                        subtitle: const Text('Allow repeat reminders'),
                        value: _snooze,
                        onChanged: (val) => setState(() => _snooze = val),
                      ),
                      const Divider(height: 1, indent: 16, endIndent: 16),
                      SwitchListTile(
                        title: const Text('Vibrate'),
                        subtitle: const Text('Vibrate on alert'),
                        value: _vibrate,
                        onChanged: (val) => setState(() => _vibrate = val),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
