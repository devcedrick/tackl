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
    return Row(
      children: [
        ActionChip(
          avatar: Icon(
            Icons.calendar_today_rounded,
            size: 16,
            color: colorScheme.primary,
          ),
          label: Text(
            _selectedDate == null
                ? 'Set Date'
                : '${_selectedDate!.month}/${_selectedDate!.day}',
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
        ),
        const SizedBox(width: 8),
        ActionChip(
          avatar: Icon(
            Icons.access_time_rounded,
            size: 16,
            color: colorScheme.primary,
          ),
          label: Text(
            _selectedTime == null ? 'Set Time' : _selectedTime!.format(context),
          ),
          onPressed: () async {
            final picked = await showTimePicker(
              context: context,
              initialTime: TimeOfDay.now(),
            );
            if (picked != null) {
              setState(() => _selectedTime = picked);
              widget.onTimeSelected(_selectedTime);
            }
          },
        ),
      ],
    );
  }
}
