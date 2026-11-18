// pubspec.yaml dependencies required:
//   pdf: ^3.11.1
//   printing: ^5.13.3
//
// Run: flutter pub add pdf printing
//
// `pdf` builds the PDF document itself (fonts, tables, layout).
// `printing` gives you ready-made share/print/preview/save actions
// for the bytes `pdf` produces, on both mobile and desktop/web.

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

/// ----- Models (reuse yours if you already have them) -----

class StudentProfile {
  final String name;
  final String regNumber;
  final String studentClass;
  final String gender;
  final DateTime dateEnrolled;
  final String program;

  StudentProfile({
    required this.name,
    required this.regNumber,
    required this.studentClass,
    required this.gender,
    required this.dateEnrolled,
    required this.program,
  });
}

class SubjectGrade {
  final String subject;
  final double score;
  final String grade;
  final String remark;

  SubjectGrade({
    required this.subject,
    required this.score,
    required this.grade,
    this.remark = '',
  });
}

/// ----- PDF builder -----

class ReportCardPdfBuilder {
  /// Builds the report card as PDF bytes. Pass [schoolName] / [logoBytes]
  /// to brand it; logoBytes is optional raw image bytes (e.g. from an
  /// asset loaded with rootBundle.load).
  static Future<Uint8List> build({
    required StudentProfile student,
    required List<SubjectGrade> grades,
    required String term,
    required String academicYear,
    String schoolName = 'Mzuzu University',
    Uint8List? logoBytes,
    String? classTeacherRemark,
  }) async {
    final doc = pw.Document();

    final average = grades.isEmpty
        ? 0.0
        : grades.fold<double>(0, (sum, g) => sum + g.score) / grades.length;

    final logoImage = logoBytes != null ? pw.MemoryImage(logoBytes) : null;

    doc.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              _buildHeader(schoolName, logoImage, term, academicYear),
              pw.SizedBox(height: 16),
              pw.Divider(color: PdfColors.grey400),
              pw.SizedBox(height: 12),
              _buildStudentInfo(student),
              pw.SizedBox(height: 18),
              pw.Text(
                'Academic Performance',
                style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
              ),
              pw.SizedBox(height: 8),
              _buildGradesTable(grades),
              pw.SizedBox(height: 16),
              _buildSummaryRow(average, grades.length),
              if (classTeacherRemark != null && classTeacherRemark.isNotEmpty) ...[
                pw.SizedBox(height: 20),
                pw.Text(
                  'Class Teacher\'s Remark',
                  style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold),
                ),
                pw.SizedBox(height: 4),
                pw.Text(classTeacherRemark, style: const pw.TextStyle(fontSize: 10)),
              ],
              pw.Spacer(),
              _buildSignatureRow(),
              pw.SizedBox(height: 8),
              pw.Divider(color: PdfColors.grey300),
              pw.Text(
                'Generated on ${_formatDate(DateTime.now())}',
                style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey500),
              ),
            ],
          );
        },
      ),
    );

    return doc.save();
  }

  static pw.Widget _buildHeader(
    String schoolName,
    pw.MemoryImage? logo,
    String term,
    String academicYear,
  ) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Row(
          children: [
            if (logo != null) ...[
              pw.Container(height: 40, width: 40, child: pw.Image(logo)),
              pw.SizedBox(width: 10),
            ],
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  schoolName,
                  style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
                ),
                pw.Text(
                  'Student Report Card',
                  style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                ),
              ],
            ),
          ],
        ),
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.end,
          children: [
            pw.Text(term, style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
            pw.Text(academicYear, style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700)),
          ],
        ),
      ],
    );
  }

  static pw.Widget _buildStudentInfo(StudentProfile s) {
    pw.Widget row(String label, String value) => pw.Padding(
          padding: const pw.EdgeInsets.only(bottom: 4),
          child: pw.Row(
            children: [
              pw.SizedBox(
                width: 100,
                child: pw.Text(label, style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey600)),
              ),
              pw.Text(value, style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
            ],
          ),
        );

    return pw.Container(
      padding: const pw.EdgeInsets.all(10),
      decoration: pw.BoxDecoration(
        color: PdfColors.grey100,
        borderRadius: pw.BorderRadius.circular(6),
      ),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                row('Name', s.name),
                row('Reg. Number', s.regNumber),
              ],
            ),
          ),
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                row('Class', s.studentClass),
                row('Gender', s.gender),
              ],
            ),
          ),
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                row('Program', s.program),
                row('Enrolled', _formatDate(s.dateEnrolled)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildGradesTable(List<SubjectGrade> grades) {
    return pw.Table(
      border: pw.TableBorder.all(color: PdfColors.grey300, width: 0.5),
      columnWidths: const {
        0: pw.FlexColumnWidth(3),
        1: pw.FlexColumnWidth(1.4),
        2: pw.FlexColumnWidth(1),
        3: pw.FlexColumnWidth(2.2),
      },
      children: [
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.indigo),
          children: [
            _headerCell('Subject'),
            _headerCell('Score (%)'),
            _headerCell('Grade'),
            _headerCell('Remark'),
          ],
        ),
        for (final g in grades)
          pw.TableRow(
            children: [
              _cell(g.subject),
              _cell(g.score.toStringAsFixed(0), align: pw.Alignment.center),
              _cell(g.grade, align: pw.Alignment.center, bold: true),
              _cell(g.remark.isNotEmpty ? g.remark : _autoRemark(g.score)),
            ],
          ),
      ],
    );
  }

  static String _autoRemark(double score) {
    if (score >= 75) return 'Excellent';
    if (score >= 60) return 'Good';
    if (score >= 50) return 'Fair';
    return 'Needs Improvement';
  }

  static pw.Widget _headerCell(String text) => pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: pw.Text(
          text,
          style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: PdfColors.white),
        ),
      );

  static pw.Widget _cell(String text, {pw.Alignment align = pw.Alignment.centerLeft, bool bold = false}) {
    return pw.Container(
      alignment: align,
      padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: pw.Text(
        text,
        style: pw.TextStyle(fontSize: 9, fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal),
      ),
    );
  }

  static pw.Widget _buildSummaryRow(double average, int subjectCount) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.end,
      children: [
        pw.Text('Subjects: $subjectCount', style: const pw.TextStyle(fontSize: 10)),
        pw.SizedBox(width: 20),
        pw.Text(
          'Overall Average: ${average.toStringAsFixed(1)}%',
          style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold, color: PdfColors.indigo),
        ),
      ],
    );
  }

  static pw.Widget _buildSignatureRow() {
    pw.Widget line(String label) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Container(width: 140, height: 0.6, color: PdfColors.grey500),
            pw.SizedBox(height: 4),
            pw.Text(label, style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600)),
          ],
        );

    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        line('Class Teacher'),
        line('Head of Department'),
        line('Date'),
      ],
    );
  }

  static String _formatDate(DateTime d) => '${d.day}/${d.month}/${d.year}';
}

/// ----- Widget hook: button that generates + lets the user preview/share/save -----

class ExportReportCardButton extends StatelessWidget {
  final StudentProfile student;
  final List<SubjectGrade> grades;
  final String term;
  final String academicYear;

  const ExportReportCardButton({
    super.key,
    required this.student,
    required this.grades,
    required this.term,
    required this.academicYear,
  });

  Future<void> _export(BuildContext context) async {
    final bytes = await ReportCardPdfBuilder.build(
      student: student,
      grades: grades,
      term: term,
      academicYear: academicYear,
    );

    // Opens the platform print/share sheet (Save as PDF, AirPrint, share, etc.)
    // `Printing` also exposes `Printing.sharePdf(...)` if you only want to share,
    // or `Printing.layoutPdf(...)` to go straight to the print dialog.
    await Printing.layoutPdf(
      onLayout: (format) async => bytes,
      name: 'ReportCard_${student.regNumber}.pdf',
    );
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () => _export(context),
      icon: const Icon(Icons.picture_as_pdf_outlined),
      label: const Text('Export to PDF'),
      style: ElevatedButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
      ),
    );
  }
}

/// ----- Preview screen: shows the PDF inline with its own print/share bar -----

class ReportCardPreviewScreen extends StatelessWidget {
  final StudentProfile student;
  final List<SubjectGrade> grades;
  final String term;
  final String academicYear;

  const ReportCardPreviewScreen({
    super.key,
    required this.student,
    required this.grades,
    required this.term,
    required this.academicYear,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Report Card Preview'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: PdfPreview(
        build: (format) => ReportCardPdfBuilder.build(
          student: student,
          grades: grades,
          term: term,
          academicYear: academicYear,
        ),
        pdfFileName: 'ReportCard_${student.regNumber}.pdf',
        canChangeOrientation: false,
        canChangePageFormat: false,
      ),
    );
  }
}

/// ----- Example usage -----

class ReportCardPdfDemo extends StatelessWidget {
  const ReportCardPdfDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final student = StudentProfile(
      name: 'Chisomo Banda',
      regNumber: 'BSC/CS/2023/014',
      studentClass: 'BSc Computer Science - Year 3',
      gender: 'Male',
      dateEnrolled: DateTime(2023, 9, 4),
      program: 'BSc Computer Science',
    );

    final grades = [
      SubjectGrade(subject: 'EDUF 1202', score: 78, grade: 'B+'),
      SubjectGrade(subject: 'CSC 2105', score: 65, grade: 'B'),
      SubjectGrade(subject: 'GEN 1101', score: 54, grade: 'C'),
      SubjectGrade(subject: 'MTH 2101', score: 88, grade: 'A'),
      SubjectGrade(subject: 'CSC 2110', score: 42, grade: 'D'),
    ];

    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.indigo, useMaterial3: true),
      home: Scaffold(
        appBar: AppBar(title: const Text('Student')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ExportReportCardButton(
                student: student,
                grades: grades,
                term: 'Semester 1',
                academicYear: '2025/2026',
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ReportCardPreviewScreen(
                        student: student,
                        grades: grades,
                        term: 'Semester 1',
                        academicYear: '2025/2026',
                      ),
                    ),
                  );
                },
                child: const Text('Preview Report Card'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
