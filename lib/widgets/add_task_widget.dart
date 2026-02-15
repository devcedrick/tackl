import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:telos/providers/todo_provider.dart';
import '../widgets/datetime_widget.dart';
import '../models/todo_model.dart';

class AddTaskSheet extends StatefulWidget {
  const AddTaskSheet({super.key});

  @override
  State<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  final _controller = TextEditingController();
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  Priority _selectedPriority = Priority.upcoming;


  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.removeListener(() {
      setState(() {});
    });
    _controller.dispose();
    super.dispose();
  }

  void _submitData() {
    final title = _controller.text.trim();

    // ✅ ADD THESE DEBUG PRINTS
    print('🔍 Title: "$title"');
    print('🔍 Date: $_selectedDate');
    print('🔍 Time: $_selectedTime');
    print('🔍 Priority: $_selectedPriority');

    if (title.isEmpty || _selectedDate == null || _selectedTime == null) {
      print('❌ Validation failed!');
      return;
    }

    print('✅ Creating task...');

    final fullDateTime = DateTime(
      _selectedDate!.year,
      _selectedDate!.month,
      _selectedDate!.day,
      _selectedTime!.hour,
      _selectedTime!.minute,
    );

    print('✅ Full DateTime: $fullDateTime');

    Provider.of<TodoProvider>(context, listen: false).addTask(
      title,
      fullDateTime,
      _selectedPriority,
    );

    print('✅ Task added, closing sheet...');
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        top: 24,
        left: 24,
        right: 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: colorScheme.outlineVariant.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: _controller,
            autofocus: true,
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.done,
            style: TextStyle(fontSize: 16, color: colorScheme.onSurface),
            decoration: InputDecoration(
              hintText: 'I want to...',
              hintStyle: TextStyle(
                color: colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 16),
          DateTimeWidget(
            onDateSelected: (date) {
              setState(() => _selectedDate = date);
            },
            onTimeSelected: (time) {
              setState(() => _selectedTime = time);
            },
          ),
          SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<Priority>(
                segments: const <ButtonSegment<Priority>> [
                  ButtonSegment<Priority> (
                    value: Priority.urgent,
                    label: Text(
                      'Urgent',
                    ),
                  ),
                  ButtonSegment<Priority> (
                    value: Priority.important,
                    label: Text('Important'),
                  ),
                  ButtonSegment<Priority> (
                    value: Priority.upcoming,
                    label: Text('Upcoming'),
                  ),
                ],
                selected: {_selectedPriority}, // The 'selected' property requires a Set
                onSelectionChanged: (Set<Priority> newSelection) {
                  setState(() {
                    _selectedPriority = newSelection.first; // Update the state when a new button is chosen
                  });
                },
                style: SegmentedButton.styleFrom(
                  selectedBackgroundColor: switch (_selectedPriority) {
                    Priority.urgent => colorScheme.errorContainer,
                    Priority.important => Colors.orange.shade200,
                    Priority.upcoming => Colors.green.shade200,
                  },
                  selectedForegroundColor: switch (_selectedPriority) {
                    Priority.urgent => colorScheme.onErrorContainer,
                    Priority.important => Colors.orange.shade900,
                    Priority.upcoming => Colors.green.shade900,
                  },
                  backgroundColor: colorScheme.surfaceContainerHighest,
                  foregroundColor: colorScheme.onSurfaceVariant,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                showSelectedIcon: false,
              )
          ),
          const SizedBox(height: 24),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.tonal(
              onPressed:
                  (_selectedDate != null &&
                      _selectedTime != null &&
                      _controller.text.trim().isNotEmpty)
                  ? _submitData
                  : null,
              child: const Text('Save Task'),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
