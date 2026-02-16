import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:telos/providers/todo_provider.dart';
import '../widgets/datetime_widget.dart';
import '../models/todo_model.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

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
  String? _imagePath;
  final ImagePicker _picker = ImagePicker();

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

    if (title.isEmpty || _selectedDate == null || _selectedTime == null) {
      return;
    }

    final fullDateTime = DateTime(
      _selectedDate!.year,
      _selectedDate!.month,
      _selectedDate!.day,
      _selectedTime!.hour,
      _selectedTime!.minute,
    );

    Provider.of<TodoProvider>(context, listen: false).addTask(
      title,
      fullDateTime,
      _selectedPriority,
      _imagePath,
    );
    Navigator.of(context).pop();
  }

  Future<void> _pickImage(ImageSource src) async {
    try{
      final XFile? image = await _picker.pickImage(
        source: src,
        maxHeight: 1080,
        maxWidth: 1920,
        imageQuality: 85
      );

      if (image != null) {
        setState(() {
          _imagePath = image.path;
        });
      }
    } catch (e) {
      print('Error picking image: $e');
    }
  }

  void _showImageSourceDialog() {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Take Photo'),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Choose from Gallery'),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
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
      child: SingleChildScrollView(  // ✅ Add this for scrolling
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
            const SizedBox(height: 16),

            // ADD IMAGE SECTION
            if (_imagePath != null)
              Container(
                height: 150,
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: FileImage(File(_imagePath!)),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 8,
                      right: 8,
                      child: IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.black54,
                        ),
                        onPressed: () {
                          setState(() => _imagePath = null);
                        },
                      ),
                    ),
                  ],
                ),
              ),

            // ✅ Attach Image Button
            OutlinedButton.icon(
              onPressed: _showImageSourceDialog,
              icon: const Icon(Icons.attach_file),
              label: Text(_imagePath == null ? 'Attach Image' : 'Change Image'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
            ),
            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: SegmentedButton<Priority>(
                segments: const <ButtonSegment<Priority>>[
                  ButtonSegment<Priority>(
                    value: Priority.urgent,
                    label: Text('Urgent'),
                  ),
                  ButtonSegment<Priority>(
                    value: Priority.important,
                    label: Text('Important'),
                  ),
                  ButtonSegment<Priority>(
                    value: Priority.upcoming,
                    label: Text('Upcoming'),
                  ),
                ],
                selected: {_selectedPriority},
                onSelectionChanged: (Set<Priority> newSelection) {
                  setState(() {
                    _selectedPriority = newSelection.first;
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
              ),
            ),
            const SizedBox(height: 24),

            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.tonal(
                onPressed: (_selectedDate != null &&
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
      ),
    );
  }
}
