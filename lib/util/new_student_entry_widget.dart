import 'package:flutter/material.dart';

/// Data returned when the form is submitted.
class NewStudentData {
  final String name;
  final String regNumber;
  final String studentClass;
  final String gender;
  final DateTime dateEnrolled;
  final String program;
  final String email;
  final String phone;

  NewStudentData({
    required this.name,
    required this.regNumber,
    required this.studentClass,
    required this.gender,
    required this.dateEnrolled,
    required this.program,
    required this.email,
    required this.phone,
  });
}

/// A self-contained "New Student Entry" form, packaged as a plain Container
/// (no Scaffold/AppBar) so it can be dropped into a dialog, bottom sheet,
/// side panel, or any existing page.
class NewStudentEntryForm extends StatefulWidget {
  /// Called with the collected data when the user taps Save and validation passes.
  final void Function(NewStudentData data) onSubmit;

  /// Called when the user taps Cancel (optional — omit to hide the button).
  final VoidCallback? onCancel;

  const NewStudentEntryForm({
    super.key,
    required this.onSubmit,
    this.onCancel,
  });

  @override
  State<NewStudentEntryForm> createState() => _NewStudentEntryFormState();
}

class _NewStudentEntryFormState extends State<NewStudentEntryForm> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _regController = TextEditingController();
  final _classController = TextEditingController();
  final _programController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();

  String? _gender;
  DateTime? _dateEnrolled;
  bool _submitting = false;

  final _genderOptions = const ['Male', 'Female', 'Other'];

  @override
  void dispose() {
    _nameController.dispose();
    _regController.dispose();
    _classController.dispose();
    _programController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _dateEnrolled ?? now,
      firstDate: DateTime(now.year - 10),
      lastDate: DateTime(now.year + 1),
    );
    if (picked != null) {
      setState(() => _dateEnrolled = picked);
    }
  }

  void _handleSubmit() {
    final valid = _formKey.currentState?.validate() ?? false;
    if (!valid) return;
    if (_gender == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a gender')),
      );
      return;
    }
    if (_dateEnrolled == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a date enrolled')),
      );
      return;
    }

    setState(() => _submitting = true);

    final data = NewStudentData(
      name: _nameController.text.trim(),
      regNumber: _regController.text.trim(),
      studentClass: _classController.text.trim(),
      gender: _gender!,
      dateEnrolled: _dateEnrolled!,
      program: _programController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
    );

    widget.onSubmit(data);

    if (mounted) setState(() => _submitting = false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dateLabel = _dateEnrolled == null
        ? 'Select date'
        : '${_dateEnrolled!.day}/${_dateEnrolled!.month}/${_dateEnrolled!.year}';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.person_add_alt_1, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                const Text(
                  'New Student Entry',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 18),

            _field(
              controller: _nameController,
              label: 'Full Name',
              icon: Icons.person_outline,
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Name is required' : null,
            ),
            const SizedBox(height: 14),

            _field(
              controller: _regController,
              label: 'Registration Number',
              icon: Icons.badge_outlined,
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Reg number is required' : null,
            ),
            const SizedBox(height: 14),

            Row(
              children: [
                Expanded(
                  child: _field(
                    controller: _classController,
                    label: 'Class / Year',
                    icon: Icons.class_outlined,
                    hint: 'e.g. BSc CS - Yr 3',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _gender,
                    decoration: InputDecoration(
                      labelText: 'Gender',
                      prefixIcon: const Icon(Icons.wc, size: 20),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                    ),
                    items: _genderOptions
                        .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                        .toList(),
                    onChanged: (v) => setState(() => _gender = v),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            InkWell(
              onTap: _pickDate,
              borderRadius: BorderRadius.circular(10),
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: 'Date Enrolled',
                  prefixIcon: const Icon(Icons.event_available, size: 20),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                ),
                child: Text(
                  dateLabel,
                  style: TextStyle(
                    color: _dateEnrolled == null ? Colors.grey.shade600 : Colors.black87,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),

            _field(
              controller: _programController,
              label: 'Program',
              icon: Icons.school_outlined,
              hint: 'e.g. BSc Computer Science',
            ),
            const SizedBox(height: 14),

            _field(
              controller: _emailController,
              label: 'Email',
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              validator: (v) {
                if (v == null || v.trim().isEmpty) return null; // optional
                final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim());
                return ok ? null : 'Enter a valid email';
              },
            ),
            const SizedBox(height: 14),

            _field(
              controller: _phoneController,
              label: 'Phone',
              icon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 22),

            Row(
              children: [
                if (widget.onCancel != null) ...[
                  Expanded(
                    child: OutlinedButton(
                      onPressed: widget.onCancel,
                      style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _submitting ? null : _handleSubmit,
                    icon: _submitting
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                          )
                        : const Icon(Icons.save),
                    label: Text(_submitting ? 'Saving...' : 'Save'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.colorScheme.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? hint,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, size: 20),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      ),
    );
  }
}

/// ----- Example usage -----
/// Shows the form inside a modal bottom sheet and inside a dialog,
/// since as a plain Container it drops into either.
class NewStudentEntryDemo extends StatelessWidget {
  const NewStudentEntryDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.indigo, useMaterial3: true),
      home: Scaffold(
        backgroundColor: const Color(0xFFF5F6FA),
        appBar: AppBar(title: const Text('Students')),
        body: Center(
          child: ElevatedButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (ctx) => Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(ctx).viewInsets.bottom,
                    left: 16,
                    right: 16,
                    top: 40,
                  ),
                  child: SingleChildScrollView(
                    child: NewStudentEntryForm(
                      onSubmit: (data) {
                        Navigator.pop(ctx);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Saved ${data.name}')),
                        );
                        // TODO: persist `data` to backend / local DB
                      },
                      onCancel: () => Navigator.pop(ctx),
                    ),
                  ),
                ),
              );
            },
            child: const Text('Add New Student'),
          ),
        ),
      ),
    );
  }
}
