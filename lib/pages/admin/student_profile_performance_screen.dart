
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:student_manager/pages/admin/report_card_pdf_export.dart';
import 'package:student_manager/pages/admin/storage/student_database.dart';
import 'package:student_manager/util/action/student_report_card_builder.dart';
import 'package:student_manager/util/models/stat_card.dart';
import 'package:student_manager/util/models/student.dart';
import 'package:student_manager/util/title_text.dart';

class SubjectGrade {
  final String subject;
  final double score; // 0-100
  final String grade; // letter grade

  SubjectGrade({required this.subject, required this.score, required this.grade});
}

class TermResult {
  final String term; // e.g. "Sem 1"
  final double average;

  TermResult({required this.term, required this.average});
}

/// ----- Screen -----

class StudentProfilePerformanceScreen extends StatefulWidget {
  // final Student student;
  final Student details;
  final List<SubjectGrade> currentGrades;
  final List<TermResult> termHistory;
  final void Function() onBackButtonPressed;

  const StudentProfilePerformanceScreen({
    super.key,
    // required this.student,
    required this.details,
    required this.currentGrades,
    required this.termHistory,
    required this.onBackButtonPressed,
  });

  @override
  State<StudentProfilePerformanceScreen> createState() =>
      _StudentProfilePerformanceScreenState();
}

class _StudentProfilePerformanceScreenState
    extends State<StudentProfilePerformanceScreen>
    with SingleTickerProviderStateMixin {

  double get _average {
    if (widget.currentGrades.isEmpty) return 0;
    final total = widget.currentGrades.fold<double>(0, (sum, g) => sum + g.score);
    return total / widget.currentGrades.length;
  }
  
  @override
  void initState() {  
    super.initState();
    
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = widget.details;
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: LayoutBuilder(
        builder: (context, Size) {
          return Column(
            crossAxisAlignment: .start,
            children: [
              
              SizedBox(
                height: 15,
              ),
              Size.maxWidth >= 750? Expanded(

                child: Row(
                  children: [
                    Expanded(
                      flex: 1, 
                      child: _ProfileTab(
                        studentDetails: widget.details, 
                        backClicked: widget.onBackButtonPressed,
                        )
                      ),
                    Expanded(
                      flex: 2,
                      child: _PerformanceTab(
                        grades: widget.currentGrades,
                        termHistory: widget.termHistory,
                        average: _average,
                        regNum: widget.details.regNo,
                      ),
                    ),
                  ],
                ),
              ): 
              
              Expanded(
                child: ListView(
                  // mainAxisSize: .max,               
                  children: [
                    
                    SizedBox(
                      height: 700,
                      child: Expanded(
                        // fit: FlexFit.loose,
                        child: _ProfileTab(
                          studentDetails: widget.details, 
                          backClicked: widget.onBackButtonPressed,
                          ),
                      ),
                    ),

                    Expanded(
                      // fit: FlexFit.loose,
                      child: _PerformanceTab(
                        grades: widget.currentGrades,
                        termHistory: widget.termHistory,
                        average: _average,
                        regNum: widget.details.regNo,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        }
      ),
    );
  }
}




class _ProfileTab extends StatefulWidget {
  final Student studentDetails;
  final void Function() backClicked;
  const _ProfileTab({required this.studentDetails, required this.backClicked});

  @override
  State<_ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<_ProfileTab> {  

  @override
  Widget build(BuildContext context) {
    final s = widget.studentDetails;

    return Column(
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: TextButton.icon(
            onPressed: ()=> widget.backClicked(), 
            label: Text("Back"), 
            icon: Icon(Icons.arrow_back),
          ),
        ),

        Expanded(
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.all(16),
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.white,                
                child: Text(
                  s.fName.isNotEmpty ? s.fName[0].toUpperCase() : '?',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,                    
                  ),
                )

              ),
              const SizedBox(height: 10),
              Text(
                "${s.fName} ${s.lname}",
                style: const TextStyle(
                  color: Colors.blueGrey,
                  fontSize: 19,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${s.regNo}· ${s.studentClass}',
                style: TextStyle(color: Colors.grey.withValues(alpha: .85), fontSize: 12),
              ),
          
              SizedBox(height: 10,),
                          
                      
              _sectionTitle('Personal Information'),
              const SizedBox(height: 8),
              _infoCard([
                _InfoRow(Icons.wc, 'Gender', s.gender),
                _InfoRow(Icons.badge_outlined, 'Registration No.', s.regNo),
                _InfoRow(Icons.class_outlined, 'Class', s.studentClass),
                
              ]),
              const SizedBox(height: 20),
              _sectionTitle('Academic Information'),
              const SizedBox(height: 8),
              _infoCard([
                _InfoRow(Icons.co_present_outlined, "Status", s.studentStatus),
                _InfoRow(Icons.event_available, 'Date Enrolled', s.dateEnrolled),
                _InfoRow(Icons.receipt_long_outlined, "Fees status", s.feesStatus)
              ]),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }

  Widget _sectionTitle(String title) => Text(
        title,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87),
      );

  Widget _infoCard(List<_InfoRow> rows) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha:  0.04), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      
      child: Column(
        children: List.generate(rows.length, (i) {
          final row = rows[i];
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    Icon(row.icon, size: 20, color: Colors.grey.shade600),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(row.label, style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                          const SizedBox(height: 2),
                          Text(row.value.isNotEmpty ? row.value : '—',
                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (i != rows.length - 1) Divider(height: 1, indent: 50, color: Colors.grey.shade200),
            ],
          );
        }),
      ),
    );
  }
}

class _InfoRow {
  final IconData icon;
  final String label;
  final String value;
  _InfoRow(this.icon, this.label, this.value);
}

/// ----- Performance tab -----

class _PerformanceTab extends StatefulWidget {
  final List<SubjectGrade> grades;
  final List<TermResult> termHistory;
  final double average;
  final String regNum;

  const _PerformanceTab({
    required this.grades,
    required this.termHistory,
    required this.average,
    required this.regNum,
  });

  @override
  State<_PerformanceTab> createState() => _PerformanceTabState();
}

class _PerformanceTabState extends State<_PerformanceTab> {
  Color _gradeColor(double score) {
    if (score >= 75) return Colors.green;
    if (score >= 60) return Colors.indigo;
    if (score >= 50) return Colors.orange;
    return Colors.red;
  }

  String currentTerm = 'Term 1';



  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      padding: const EdgeInsets.all(16),
      children: [
        // Summary cards
        Row(
          children: [
            TitleText(title: "Performance overview"),
            Spacer(),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(125, 63, 81, 181),
                padding: .all(15),
                foregroundColor: Colors.white
              ),
              onPressed: (){
                StudentReportCardBuilder().expotReportCard(
                  context: context,
                  studentInfo: Student(regNo: "regNo", fName: "fName", lname: "lname", studentClass: "studentClass", gender: "gender", feesStatus: "feesStatus", studentStatus: "studentStatus", dateEnrolled: "dateEnrolled"), 
                  term: currentTerm, 
                  headTeachersName: "Mr Phiri"
                );
              }, 
              label: Text("Report card"), 
              icon: Icon(Icons.print),
            )
          ],
        ),

        SizedBox(
          height: 20,
        ),

        _sectionTitle("Term selection"),

        SizedBox(
          height: 10,
        ),

        Row(
          children: ['Term 1', 'Term 2', 'Term 3'].map((term){
            final isSelected = term == currentTerm;
            return Padding(
              padding: EdgeInsetsGeometry.all(8),
              child: ChoiceChip(
                label: Text(term), 
                selected: isSelected,
                onSelected: (value) {
                  if (value) {
                    setState(() {
                      currentTerm = term;
                    });
                  }
                },
              ),
            );
          }).toList(),
        ),

        SizedBox(
          height: 10,
        ),
        
        _sectionTitle("Overall stats"),

        SizedBox(
          height: 10,
        ),

        Row(
          children: [
            Expanded(
              child: StatCard(
                label: 'Average',
                value: widget.average.toStringAsFixed(1),
                icon: Icons.percent,
                color: _gradeColor(widget.average),
              ),
            ),

            const SizedBox(width: 12,),
            Expanded(
              child: StatCard(
                label: "Overall", 
                value: widget.average>= 50?  "Passed": "Failed", 
                icon: Icons.grade, 
                color: widget.average>= 50?  Colors.green: Colors.red, 
              )
            ),

            const SizedBox(width: 12),
            Expanded(
              child: StatCard(
                label: 'Subjects',
                value: '${widget.grades.length}',
                icon: Icons.menu_book,
                color: Colors.teal,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Trend chart across terms
        _sectionTitle('Performance Trend'),
        const SizedBox(height: 10),
        Container(
          height: 200,
          padding: const EdgeInsets.fromLTRB(12, 20, 20, 12),
          decoration: _cardDecoration(),
          child: widget.termHistory.isEmpty
              ? const Center(child: Text('No term history yet'))
              : LineChart(
                  LineChartData(
                    minY: 0,
                    maxY: 100,
                    gridData: FlGridData(
                      show: true,
                      horizontalInterval: 20,
                      drawVerticalLine: false,
                      getDrawingHorizontalLine: (v) =>
                          FlLine(color: Colors.grey.shade200, strokeWidth: 1),
                    ),
                    titlesData: FlTitlesData(
                      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 20,
                          reservedSize: 32,
                          getTitlesWidget: (value, meta) => Text(
                            value.toInt().toString(),
                            style: TextStyle(fontSize: 10, color: Colors.grey.shade500),
                          ),
                        ),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 1,
                          getTitlesWidget: (value, meta) {
                            final i = value.toInt();
                            if (i < 0 || i >= widget.termHistory.length) return const SizedBox();
                            return Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(
                                widget.termHistory[i].term,
                                style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    lineBarsData: [
                      LineChartBarData(
                        spots: [
                          for (int i = 0; i < widget.termHistory.length; i++)
                            FlSpot(i.toDouble(), widget.termHistory[i].average),
                        ],
                        isCurved: true,
                        color: Colors.indigo,
                        barWidth: 3,
                        dotData: const FlDotData(show: true),
                        belowBarData: BarAreaData(
                          show: true,
                          color: Colors.indigo.withOpacity(0.1),
                        ),
                      ),
                    ],
                  ),
                ),
        ),
        const SizedBox(height: 20),

        // Per-subject bar chart
        _sectionTitle('Grades by Subject'),
        const SizedBox(height: 10),
        Container(
          height: 220,
          padding: const EdgeInsets.fromLTRB(8, 20, 16, 12),
          decoration: _cardDecoration(),
          child: widget.grades.isEmpty
              ? const Center(child: Text('No grades recorded yet'))
              : BarChart(
                  BarChartData(
                    maxY: 100,
                    gridData: FlGridData(
                      show: true,
                      horizontalInterval: 20,
                      drawVerticalLine: false,
                      getDrawingHorizontalLine: (v) =>
                          FlLine(color: Colors.grey.shade200, strokeWidth: 1),
                    ),
                    titlesData: FlTitlesData(
                      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 20,
                          reservedSize: 30,
                          getTitlesWidget: (value, meta) => Text(
                            value.toInt().toString(),
                            style: TextStyle(fontSize: 10, color: Colors.grey.shade500),
                          ),
                        ),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            final i = value.toInt();
                            if (i < 0 || i >= widget.grades.length) return const SizedBox();
                            final label = widget.grades[i].subject;
                            final short = label.length > 6 ? label.substring(0, 6) : label;
                            return Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(
                                short,
                                style: TextStyle(fontSize: 9, color: Colors.grey.shade600),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    barGroups: [
                      for (int i = 0; i < widget.grades.length; i++)
                        BarChartGroupData(
                          x: i,
                          barRods: [
                            BarChartRodData(
                              toY: widget.grades[i].score,
                              color: _gradeColor(widget.grades[i].score),
                              width: 16,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
        ),
        const SizedBox(height: 20),

        // Detailed grade list
        _sectionTitle('Grade Details'),
        const SizedBox(height: 10),
        Container(
          decoration: _cardDecoration(),
          child: Column(
            children: List.generate(widget.grades.length, (i) {
              final g = widget.grades[i];
              return Column(
                children: [
                  ListTile(
                    dense: true,
                    title: Text(g.subject, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                    subtitle: Text('${g.score.toStringAsFixed(0)}%', style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: _gradeColor(g.score).withValues(alpha:  0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        g.grade,
                        style: TextStyle(fontWeight: FontWeight.bold, color: _gradeColor(g.score)),
                      ),
                    ),
                  ),
                  if (i != widget.grades.length - 1) Divider(height: 1, indent: 16, color: Colors.grey.shade200),
                ],
              );
            }),
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  BoxDecoration _cardDecoration() => BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      );

  Widget _sectionTitle(String title) => Text(
        title,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87),
      );
}