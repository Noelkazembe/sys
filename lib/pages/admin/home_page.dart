import 'package:flutter/material.dart';
import 'package:student_manager/pages/admin/controllers/student_controller.dart';
import 'package:student_manager/util/new_student_entry.dart';
import 'package:student_manager/util/title_text.dart';
import 'package:student_manager/util/action/page_switch.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int numberOfStudents = 0;
  final controller = StudentController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  // Wrapped in try/catch so a database problem (e.g. missing sqlite3.wasm
  // on web) can't leave the dashboard blank.
  Future<void> _load() async {
    try {
      await controller.loadStudents();
      final number = await controller.getNumberOfStudents();
      if (mounted) setState(() => numberOfStudents = number);
    } catch (e) {
      debugPrint('DB error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6FA),
        borderRadius: BorderRadius.circular(15),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 15, right: 10, bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------- Header ----------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TitleText(title: 'Welcome Back, Admin'),
                      Text('Here is what requires your attention today'),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (context) {
                        return NewStudentEntry(onSaveStudent: _load);
                      },
                    );
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Enroll New Student'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E3A8A),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // ---------- Metric cards ----------
            LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth;
                final crossAxisCount = w > 1200 ? 4 : (w > 600 ? 2 : 1);
                return GridView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    mainAxisExtent: 110,
                  ),
                  children: [
                    GestureDetector(
                      onTap: () => PageSwitch().switchPage(4),
                      child: MetricSummaryCard(
                        title: 'Total Students',
                        value: numberOfStudents.toString(),
                        subtitle: '-----',
                        icon: Icons.people,
                        color: Colors.blue,
                      ),
                    ),
                    const MetricSummaryCard(
                      title: 'Active Teachers',
                      value: '23',
                      subtitle: '-----',
                      icon: Icons.co_present,
                      color: Colors.teal,
                    ),
                    const MetricSummaryCard(
                      title: 'Collected Fees',
                      value: 'MWK 78,450',
                      subtitle: '------',
                      icon: Icons.account_balance,
                      color: Colors.green,
                    ),
                    const MetricSummaryCard(
                      title: 'Pending Requests',
                      value: '9',
                      subtitle: 'Requires immediate follow-up',
                      icon: Icons.assignment_late,
                      color: Colors.orange,
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 32),

            // ---------- Best performing students ----------
            SizedBox(
              height: 320,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.white,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Best performing students',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Expanded(
                      child: ListView.builder(
                        itemCount: 10,
                        itemBuilder: (context, index) {
                          return ListTile(
                            title: const Text('Noel Kazembe'),
                            leading: Text('${index + 1}'),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),

            // ---------- Activity + approvals ----------
            LayoutBuilder(
              builder: (context, constraints) {
                final activity = _buildActivityPanel(context);
                final approvals = _buildApprovalsPanel(context);

                if (constraints.maxWidth < 800) {
                  // Narrow screens: stack vertically.
                  return Column(
                    children: [
                      SizedBox(height: 380, child: activity),
                      const SizedBox(height: 16),
                      SizedBox(height: 300, child: approvals),
                    ],
                  );
                }
                return SizedBox(
                  height: 380,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 2, child: activity),
                      const SizedBox(width: 16),
                      Expanded(flex: 1, child: approvals),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityPanel(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white70,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recent Administrative Activity',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const Divider(height: 24),
          Expanded(
            child: ListView(
              children: const [
                ActivityLogTile(
                  message:
                      'Grade matrix finalized for Class 10A by Mr. Harrison',
                  time: '10 mins ago',
                  icon: Icons.assignment_turned_in_outlined,
                ),
                ActivityLogTile(
                  message:
                      'New Timetable schedule generated for Science Department',
                  time: '1 hour ago',
                  icon: Icons.calendar_today_outlined,
                ),
                ActivityLogTile(
                  message:
                      'Fee transaction confirmation generated for Student ID #9982',
                  time: '2 hours ago',
                  icon: Icons.receipt_long_outlined,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildApprovalsPanel(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .01),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pending approvals',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 12),
          const ListTile(
            title: Text('New registration'),
            leading: Icon(Icons.verified, color: Colors.orange),
            subtitle: Text(
              'Maxwell Manda registered, waiting approval (Maths, Physics and Biology)',
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
          ),
          const Spacer(),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.sync),
            label: const Text('Force Backup Now'),
          ),
        ],
      ),
    );
  }
}

class ActivityLogTile extends StatelessWidget {
  final String message;
  final String time;
  final IconData icon;

  const ActivityLogTile({
    super.key,
    required this.message,
    required this.time,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey),
          const SizedBox(width: 12),
          Expanded(
            child: Text(message, style: const TextStyle(fontSize: 14)),
          ),
          const SizedBox(width: 8),
          Text(
            time,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

/// Reusable metric display widget
class MetricSummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;

  const MetricSummaryCard({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .01),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                  Text(
                    value,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 22),
                  ),
                  Text(
                    subtitle,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: color, fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
