import 'package:flutter/material.dart';

class DateTimeWidget extends StatefulWidget {
  final Function(DateTime? date) onDateSelected;
  final Function(TimeOfDay? time) onTimeSelected;

  const DateTimeWidget({
    super.key,
    required this.onDateSelected,
    required this.onTimeSelected,
  });

  @override
  State<DateTimeWidget> createState() => _DateTimeWidgetState();
}

class _DateTimeWidgetState extends State<DateTimeWidget> {
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDateSet = _selectedDate != null;
    final isTimeSet = _selectedTime != null;

    final ButtonStyle buttonStyle = OutlinedButton.styleFrom(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      side: BorderSide(
        color: colorScheme.outline.withValues(alpha: 0.3),
      ),
      backgroundColor: colorScheme.surfaceContainerLow,
    );

    return Row(
      children: [
        // --- DATE PICKER ---
        Expanded(
          child: OutlinedButton.icon(
            style: buttonStyle.copyWith(
              backgroundColor: isDateSet
                  ? WidgetStatePropertyAll(colorScheme.primaryContainer)
                  : null,
              side: isDateSet
                  ? WidgetStatePropertyAll(BorderSide(color: colorScheme.primary))
                  : null,
            ),
            onPressed: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime.now(),
                lastDate: DateTime(2100),
              );
              if (picked != null) {
                setState(() => _selectedDate = picked);
                widget.onDateSelected(_selectedDate);
              }
            },
            icon: Icon(
              Icons.calendar_today_rounded,
              size: 18,
              color: isDateSet ? colorScheme.onPrimaryContainer : colorScheme.primary,
            ),
            label: Text(
              isDateSet
                  ? "${_selectedDate!.month}/${_selectedDate!.day}"
                  : 'Set Date',
              style: TextStyle(
                color: isDateSet ? colorScheme.onPrimaryContainer : colorScheme.onSurface,
                fontWeight: isDateSet ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ),

        const SizedBox(width: 12),

        // --- TIME PICKER ---
        Expanded(
          child: OutlinedButton.icon(
            style: buttonStyle.copyWith(
              backgroundColor: isTimeSet
                  ? WidgetStatePropertyAll(colorScheme.primaryContainer)
                  : null,
              side: isTimeSet
                  ? WidgetStatePropertyAll(BorderSide(color: colorScheme.primary))
                  : null,
            ),
            onPressed: () async {
              final picked = await showTimePicker(
                context: context,
                initialTime: TimeOfDay.now(),
                initialEntryMode: TimePickerEntryMode.dialOnly,
                orientation: .portrait,
              );
              if (picked != null) {
                setState(() => _selectedTime = picked);
                widget.onTimeSelected(_selectedTime);
              }
            },
            icon: Icon(
              Icons.access_time_rounded,
              size: 18,
              color: isTimeSet ? colorScheme.onPrimaryContainer : colorScheme.primary,
            ),
            label: Text(
              isTimeSet ? _selectedTime!.format(context) : 'Set Time',
              style: TextStyle(
                color: isTimeSet ? colorScheme.onPrimaryContainer : colorScheme.onSurface,
                fontWeight: isTimeSet ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ),
      ],
    );
  }
}