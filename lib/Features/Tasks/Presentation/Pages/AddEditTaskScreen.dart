import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

import '../../Domain/Entities/Task.dart';
import '../Bloc/TaskBloc.dart';
import '../Bloc/TaskEvent.dart';
import '../../../../Core/Constants/AppConstants.dart';
import '../../../../Core/Utils/DateFormatter.dart';
import '../../../../Core/Utils/ResponsiveHelper.dart';

/// Add/Edit task screen with responsive form layout
/// Adapts to mobile (single column) and desktop (wider form)
class AddEditTaskScreen extends StatefulWidget {
  final Task? task; // null for add, non-null for edit

  const AddEditTaskScreen({Key? key, this.task}) : super(key: key);

  @override
  State<AddEditTaskScreen> createState() => _AddEditTaskScreenState();
}

class _AddEditTaskScreenState extends State<AddEditTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late String _selectedPriority;
  late DateTime _selectedDate;
  String? _imagePath;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task?.title ?? '');
    _descriptionController = TextEditingController(
      text: widget.task?.description ?? '',
    );
    _selectedPriority = widget.task?.priority ?? AppConstants.priorityMedium;
    _selectedDate = widget.task?.dueDate ?? DateTime.now();
    _imagePath = widget.task?.imagePath;
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image != null) {
        setState(() {
          _imagePath = image.path;
        });
      }
    } catch (e) {
      _showErrorSnackbar('Failed to pick image: $e');
    }
  }

  void _showImageSourceDialog() {
    // Desktop: Show dialog, Mobile: Show bottom sheet
    if (ResponsiveHelper.isDesktop(context)) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Select Image Source'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Camera'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
            ],
          ),
        ),
      );
    } else {
      showModalBottomSheet(
        context: context,
        builder: (context) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Camera'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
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
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _saveTask() {
    if (_formKey.currentState!.validate()) {
      final task = Task(
        id: widget.task?.id ?? const Uuid().v4(),
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        priority: _selectedPriority,
        dueDate: _selectedDate,
        imagePath: _imagePath,
        createdAt: widget.task?.createdAt ?? DateTime.now(),
      );

      if (widget.task == null) {
        context.read<TaskBloc>().add(AddTaskEvent(task));
      } else {
        context.read<TaskBloc>().add(UpdateTaskEvent(task));
      }

      Navigator.of(context).pop();
    }
  }

  void _showErrorSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveHelper.isDesktop(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.task == null ? 'Add Task' : 'Edit Task'),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Desktop: Centered form with max width
            if (isDesktop) {
              return Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 800),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(32),
                    child: _buildForm(context),
                  ),
                ),
              );
            }

            // Mobile/Tablet: Full width form with scroll
            return SingleChildScrollView(
              padding: ResponsiveHelper.getResponsivePadding(context),
              child: _buildForm(context),
            );
          },
        ),
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title Field
          TextFormField(
            controller: _titleController,
            decoration: const InputDecoration(
              labelText: 'Title *',
              hintText: 'Enter task title',
              prefixIcon: Icon(Icons.title),
            ),
            style: TextStyle(
              fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter a title';
              }
              if (value.trim().length > 100) {
                return 'Title must be less than 100 characters';
              }
              return null;
            },
            maxLength: 100,
          ),
          SizedBox(height: isMobile ? 16 : 24),

          // Description Field
          TextFormField(
            controller: _descriptionController,
            decoration: const InputDecoration(
              labelText: 'Description *',
              hintText: 'Enter task description',
              prefixIcon: Icon(Icons.description),
              alignLabelWithHint: true,
            ),
            style: TextStyle(
              fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16),
            ),
            maxLines: isMobile ? 4 : 6,
            maxLength: 500,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter a description';
              }
              if (value.trim().length > 500) {
                return 'Description must be less than 500 characters';
              }
              return null;
            },
          ),
          SizedBox(height: isMobile ? 16 : 24),

          // Priority and Date Row (responsive)
          if (ResponsiveHelper.isDesktop(context))
            Row(
              children: [
                Expanded(child: _buildPriorityDropdown()),
                const SizedBox(width: 24),
                Expanded(child: _buildDatePicker()),
              ],
            )
          else ...[
            _buildPriorityDropdown(),
            SizedBox(height: isMobile ? 16 : 24),
            _buildDatePicker(),
          ],

          SizedBox(height: isMobile ? 16 : 24),

          // Image Picker
          _buildImagePicker(context),

          SizedBox(height: isMobile ? 24 : 32),

          // Save Button (responsive)
          ElevatedButton(
            onPressed: _saveTask,
            style: ElevatedButton.styleFrom(
              minimumSize: Size(
                double.infinity,
                ResponsiveHelper.isMobile(context) ? 50 : 56,
              ),
            ),
            child: Text(
              widget.task == null ? 'Add Task' : 'Update Task',
              style: TextStyle(
                fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16),
              ),
            ),
          ),

          // Bottom padding for keyboard
          SizedBox(height: MediaQuery.of(context).viewInsets.bottom + 16),
        ],
      ),
    );
  }

  Widget _buildPriorityDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedPriority,
      decoration: const InputDecoration(
        labelText: 'Priority *',
        prefixIcon: Icon(Icons.flag),
      ),
      items: AppConstants.priorities.map((priority) {
        return DropdownMenuItem(
          value: priority,
          child: Text(priority),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          _selectedPriority = value!;
        });
      },
    );
  }

  Widget _buildDatePicker() {
    return InkWell(
      onTap: _selectDate,
      child: InputDecorator(
        decoration: const InputDecoration(
          labelText: 'Due Date *',
          prefixIcon: Icon(Icons.calendar_today),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              DateFormatter.formatDate(_selectedDate),
              style: TextStyle(
                fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16),
              ),
            ),
            const Icon(Icons.arrow_drop_down),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePicker(BuildContext context) {
    if (_imagePath != null && _imagePath!.isNotEmpty) {
      return _buildImagePreview();
    } else {
      return OutlinedButton.icon(
        onPressed: _showImageSourceDialog,
        icon: const Icon(Icons.add_a_photo),
        label: const Text('Add Image (Optional)'),
        style: OutlinedButton.styleFrom(
          minimumSize: Size(
            double.infinity,
            ResponsiveHelper.isMobile(context) ? 50 : 56,
          ),
        ),
      );
    }
  }

  Widget _buildImagePreview() {
    final imageHeight = ResponsiveHelper.getResponsiveValue<double>(
      context: context,
      mobile: 200,
      tablet: 250,
      desktop: 300,
    );

    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: kIsWeb
              ? Image.network(
            _imagePath!,
            height: imageHeight,
            width: double.infinity,
            fit: BoxFit.cover,
          )
              : Image.file(
            File(_imagePath!),
            height: imageHeight,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          top: 8,
          right: 8,
          child: IconButton(
            icon: const Icon(Icons.close, color: Colors.white),
            onPressed: () {
              setState(() {
                _imagePath = null;
              });
            },
            style: IconButton.styleFrom(
              backgroundColor: Colors.black54,
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}
