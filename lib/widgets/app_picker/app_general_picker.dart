import 'package:flutter/material.dart';
import 'app_wheel_picker.dart';

/// Generic Single or Multi-Column Data Picker.
class AppGeneralPicker extends StatefulWidget {
  final List<List<String>> columns;
  final List<String>? suffixes;
  final List<int> selectedIndices;
  final ValueChanged<List<int>> onSelectionChanged;

  const AppGeneralPicker({
    super.key,
    required this.columns,
    this.suffixes,
    required this.selectedIndices,
    required this.onSelectionChanged,
  });

  @override
  State<AppGeneralPicker> createState() => _AppGeneralPickerState();
}

class _AppGeneralPickerState extends State<AppGeneralPicker> {
  late List<int> _currentIndices;

  @override
  void initState() {
    super.initState();
    _currentIndices = List<int>.from(widget.selectedIndices);
  }

  @override
  void didUpdateWidget(covariant AppGeneralPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    _currentIndices = List<int>.from(widget.selectedIndices);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(widget.columns.length, (colIdx) {
        final columnData = widget.columns[colIdx];
        final suffix = (widget.suffixes != null && colIdx < widget.suffixes!.length)
            ? widget.suffixes![colIdx]
            : '';
        final selectedIndex = _currentIndices.length > colIdx ? _currentIndices[colIdx] : 0;

        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: AppWheelPicker(
              items: columnData,
              selectedIndex: selectedIndex,
              suffix: suffix,
              width: double.infinity,
              onSelectedItemChanged: (newIdx) {
                setState(() {
                  _currentIndices[colIdx] = newIdx;
                });
                widget.onSelectionChanged(_currentIndices);
              },
            ),
          ),
        );
      }),
    );
  }
}
