import 'package:flutter/material.dart';
import 'package:studentvault/core/app_colors.dart';
import 'package:studentvault/data/student_database.dart';
import 'package:studentvault/models/student.dart';
import 'package:studentvault/widgets/primary_button.dart';
import 'package:studentvault/widgets/student_photo_picker.dart';
import 'package:studentvault/widgets/student_text_field.dart';

class StudentFormScreen extends StatefulWidget {
  const StudentFormScreen({
    this.entry,
    super.key,
  });

  final StudentEntry? entry;

  @override
  State<StudentFormScreen> createState() => _StudentFormScreenState();
}

class _StudentFormScreenState extends State<StudentFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _rollController;
  late final TextEditingController _classController;
  late final TextEditingController _phoneController;
  late final TextEditingController _emailController;
  String? _imagePath;

  bool get _isEditing => widget.entry != null;

  @override
  void initState() {
    super.initState();
    final student = widget.entry?.student;
    _nameController = TextEditingController(text: student?.name ?? '');
    _rollController = TextEditingController(text: student?.rollNumber ?? '');
    _classController = TextEditingController(text: student?.studentClass ?? '');
    _phoneController = TextEditingController(text: student?.phoneNumber ?? '');
    _emailController = TextEditingController(text: student?.email ?? '');
    _imagePath = student?.imagePath;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _rollController.dispose();
    _classController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _saveStudent() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final student = Student(
      name: _nameController.text.trim(),
      rollNumber: _rollController.text.trim(),
      studentClass: _classController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
      email: _emailController.text.trim(),
      imagePath: _imagePath,
    );

    if (_isEditing) {
      await StudentDatabase.updateStudent(widget.entry!.key, student);
    } else {
      await StudentDatabase.addStudent(student);
    }

    if (!mounted) {
      return;
    }

    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isEditing ? 'Student updated' : 'Student added'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Student' : 'Add Student'),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              Text(
                _isEditing
                    ? 'Update student information'
                    : 'Create a new student profile',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 18),
              StudentPhotoPicker(
                imagePath: _imagePath,
                onChanged: (path) => setState(() => _imagePath = path),
              ),
              const SizedBox(height: 16),
              StudentTextField(
                controller: _nameController,
                label: 'Name',
                icon: Icons.person_outline,
                validator: _requiredValidator,
              ),
              const SizedBox(height: 14),
              StudentTextField(
                controller: _rollController,
                label: 'Roll Number',
                icon: Icons.confirmation_number_outlined,
                validator: _requiredValidator,
              ),
              const SizedBox(height: 14),
              StudentTextField(
                controller: _classController,
                label: 'Class',
                icon: Icons.school_outlined,
                validator: _requiredValidator,
              ),
              const SizedBox(height: 14),
              StudentTextField(
                controller: _phoneController,
                label: 'Phone Number',
                icon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
                validator: _phoneValidator,
              ),
              const SizedBox(height: 14),
              StudentTextField(
                controller: _emailController,
                label: 'Email',
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                validator: _emailValidator,
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                label: _isEditing ? 'Update Student' : 'Save Student',
                icon: _isEditing ? Icons.save_outlined : Icons.add,
                onPressed: _saveStudent,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  String? _phoneValidator(String? value) {
    final requiredMessage = _requiredValidator(value);
    if (requiredMessage != null) {
      return requiredMessage;
    }
    final phone = value!.trim();
    if (phone.length < 7) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  String? _emailValidator(String? value) {
    final requiredMessage = _requiredValidator(value);
    if (requiredMessage != null) {
      return requiredMessage;
    }
    final email = value!.trim();
    final pattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!pattern.hasMatch(email)) {
      return 'Enter a valid email address';
    }
    return null;
  }
}
