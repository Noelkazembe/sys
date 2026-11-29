
import 'package:flutter/material.dart';
import 'package:student_manager/util/title_text.dart';

class GradesEntryPage extends StatefulWidget {
  const GradesEntryPage({super.key});

  @override
  State<GradesEntryPage> createState() => _GradesEntryPageState();
}

class _GradesEntryPageState extends State<GradesEntryPage> {
  static const Color primary = Color(0xFF4F46E5);
  static const Color background = Color(0xFFF8FAFC);

  String selectedCourse = 'Mathematics';
  String selectedExam = 'Form 1';

  bool viewOnly = false;

  final List<StudentGrade> students = [
    StudentGrade('John Banda', 'ICT001', '78'),
    StudentGrade('Mary Phiri', 'ICT002', '85'),
    StudentGrade('Peter Chirwa', 'ICT003', ''),
    StudentGrade('Grace Mbewe', 'ICT004', '92'),
    StudentGrade('James Zulu', 'ICT005', '67'),
    StudentGrade('David Zulu', 'ICT006', ''),
    StudentGrade('Sarah Phiri', 'ICT007', '81'),
  ];

  int get totalStudents => students.length;

  int get enteredMarks => students
      .where((s) => s.mark.text.trim().isNotEmpty)
      .length;

  double get progress =>
      totalStudents == 0 ? 0 : enteredMarks / totalStudents;

  @override
  void dispose() {
    for (final student in students) {
      student.mark.dispose();
    }
    super.dispose();
  }

  void uploadMarks() {
    for (final student in students) {
      final value = student.mark.text.trim();
      final mark = double.tryParse(value);

      if (mark == null || mark < 0 || mark > 100) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please enter valid marks for all students (0-100).'),
          ),
        );
        return;
      }
    }

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Upload Marks'),
        content: const Text(
          'Are you sure you want to submit these marks?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Marks ready for submission!'),
                ),
              );
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .all(10),
      decoration: BoxDecoration(
        borderRadius: .circular(15),
        color: const Color(0xFFF5F6FA),
      ),
        child: SafeArea(
          child: ListView(
            shrinkWrap: true,
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
          
              const SizedBox(height: 24),
          
              _buildSelectors(),
          
              const SizedBox(height: 20),
          
              _buildProgress(),
          
              const SizedBox(height: 24),
          
              _buildMarksTable(),
          
              const SizedBox(height: 20),
          
              _buildUploadButton(),
            ],
          ),
        ),
    );
  }

  // HEADER
  Widget _buildHeader() {
    return Row(
      children: [       

        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitleText(title: "Students grade entry",),
              SizedBox(height: 3),
              Text(
                'Manage student examination results',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),

        Column(
          children: [
            const Icon(
              Icons.edit_outlined,
              color: primary,
              size: 20,
            ),
            Switch(
              value: viewOnly,
              onChanged: (value) {
                setState(() => viewOnly = value);
              },
            ),
          ],
        ),
      ],
    );
  }

  // COURSE AND EXAM SELECTION
  Widget _buildSelectors() {
    return Row(
      
      children: [
        Expanded(
          child: SizedBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Subject',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                
                const SizedBox(height: 8),
                
                _dropdown(
                  value: selectedCourse,
                  items: [
                    'Mathematics',
                    'English',
                    'Biology',
                    'Chemistry',
                    'Chichewa'
                  ],
                  onChanged: (value) {
                    setState(() => selectedCourse = value!);
                  },
                ),
              ],
            ),
          ),
        ),

        const SizedBox(width: 16),

        Expanded(
          child: SizedBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Class',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                
                const SizedBox(height: 8),
                
                _dropdown(
                  value: selectedExam,
                  items: [
                    'Form 1',
                    'Form 2',
                    'Form 3',
                    'Form 4'
                  ],
                  onChanged: (value) {
                    setState(() => selectedExam = value!);
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _dropdown({
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(9),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          items: items.map((item) {
            return DropdownMenuItem(
              value: item,
              child: Text(
                item,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 14),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  // STUDENT COUNT AND PROGRESS
  Widget _buildProgress() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _stat(
                  'Total Students',
                  '$totalStudents',
                  Icons.people_outline,
                  primary,
                ),
              ),

              Container(
                width: 1,
                height: 45,
                color: Colors.grey.shade200,
              ),

              const SizedBox(width: 16),

              Expanded(
                child: _stat(
                  'Marks Entered',
                  '$enteredMarks / $totalStudents',
                  Icons.check_circle_outline,
                  Colors.green,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Entry Progress',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),

              Text(
                '${(progress * 100).round()}%',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: primary,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 9,
              backgroundColor: Colors.grey.shade200,
              color: primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Row(
      children: [
        Icon(icon, color: color, size: 27),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                value,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // MARKS TABLE
  Widget _buildMarksTable() {
    return Expanded(
      child: Container(
        padding: .all(1),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.blue.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [      
            DataTable(
              
              headingRowColor:
                  WidgetStateProperty.all(const Color(0xFFF1F5F9)),
                  
              columnSpacing: 30,
              horizontalMargin: 30,
                  
              columns: [
                const DataColumn(label: Text('Student'), columnWidth: FlexColumnWidth(2)),
                const DataColumn(label: Text('Student Reg No.'), columnWidth: FlexColumnWidth(1)),
                DataColumn(label: Text('$selectedCourse (/100)'), columnWidth: FixedColumnWidth(200)),
                const DataColumn(label: Text('Grade'), columnWidth: FixedColumnWidth(100)),
              ],
                  
              rows: students.map((student) {
                return DataRow(
                  cells: [
                    DataCell(
                      Text(
                        student.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  
                    DataCell(Text(student.registrationNumber)),
                  
                    DataCell(
                      SizedBox(
                        width: 100,
                        child: TextField(
                          controller: student.mark,
                          readOnly: viewOnly,
                          keyboardType:
                              const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          onChanged: (_) {
                            setState(() {});
                          },
                          decoration: InputDecoration(
                            hintText: 'Enter mark',
                            filled: true,
                            fillColor: const Color(0xFFF3F4F6),
                            contentPadding:
                                const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 9,
                            ),
                            border: InputBorder.none,
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: primary,
                                width: 1.5,
                              ),
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ),
                    ),
                  
                    DataCell(
                      Text(
                        student.mark.text.trim().isEmpty
                            ? '-'
                            : student.mark.text.trim(),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
      
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Showing ${students.length} students',
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // UPLOAD BUTTON
  Widget _buildUploadButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton.icon(
        onPressed: viewOnly ? null : uploadMarks,
        icon: const Icon(Icons.cloud_upload_outlined),
        label: const Text('Upload Marks'),
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }
}

class StudentGrade {
  final String name;
  final String registrationNumber;
  final TextEditingController mark;

  StudentGrade(
    this.name,
    this.registrationNumber,
    String initialMark,
  ) : mark = TextEditingController(text: initialMark);
}
