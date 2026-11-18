// pubspec.yaml dependency required:
//   fl_chart: ^0.68.0
//
// Run: flutter pub add fl_chart

import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

/// ----- Simple data models for the dashboard -----

class DashboardStats {
  final int totalStudents;
  final int totalLecturers;
  final int totalCourses;
  final double averagePerformance; // 0-100
  final List<double> enrollmentTrend; // last N months, student count

  DashboardStats({
    required this.totalStudents,
    required this.totalLecturers,
    required this.totalCourses,
    required this.averagePerformance,
    required this.enrollmentTrend,
  });
}

class ActivityItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final DateTime time;

  ActivityItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.time,
  });
}

class AdminUser {
  final String name;
  final String role;
  final String imageUrl;

  AdminUser({required this.name, required this.role, this.imageUrl = ''});
}

/// ----- Dashboard screen -----

class AdminDashboardScreen extends StatelessWidget {
  final AdminUser admin;
  final DashboardStats stats;
  final List<ActivityItem> recentActivity;

  // Optional callbacks for quick actions / nav items — wire these to your
  // existing screens (StudentDetailsScreen, GradesEntryScreen, etc).
  final VoidCallback? onAddStudent;
  final VoidCallback? onEnterGrades;
  final VoidCallback? onViewTimetable;
  final VoidCallback? onViewReports;
  final VoidCallback? onViewStudents;

  const AdminDashboardScreen({
    super.key,
    required this.admin,
    required this.stats,
    required this.recentActivity,
    this.onAddStudent,
    this.onEnterGrades,
    this.onViewTimetable,
    this.onViewReports,
    this.onViewStudents,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      drawer: _AdminDrawer(admin: admin),
      appBar: AppBar(
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          // TODO: reload stats from backend
          await Future.delayed(const Duration(milliseconds: 600));
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _GreetingHeader(admin: admin),
            const SizedBox(height: 18),

            // Stat cards grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.6,
              children: [
                _StatCard(
                  label: 'Total Students',
                  value: '${stats.totalStudents}',
                  icon: Icons.groups_outlined,
                  color: Colors.indigo,
                  onTap: onViewStudents,
                ),
                _StatCard(
                  label: 'Lecturers',
                  value: '${stats.totalLecturers}',
                  icon: Icons.person_outline,
                  color: Colors.teal,
                ),
                _StatCard(
                  label: 'Courses',
                  value: '${stats.totalCourses}',
                  icon: Icons.menu_book_outlined,
                  color: Colors.orange,
                ),
                _StatCard(
                  label: 'Avg Performance',
                  value: '${stats.averagePerformance.toStringAsFixed(1)}%',
                  icon: Icons.insights_outlined,
                  color: Colors.purple,
                ),
              ],
            ),
            const SizedBox(height: 22),

            // Quick actions
            const _SectionTitle('Quick Actions'),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _QuickAction(
                    icon: Icons.person_add_alt_1,
                    label: 'Add Student',
                    color: Colors.indigo,
                    onTap: onAddStudent,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _QuickAction(
                    icon: Icons.edit_note,
                    label: 'Enter Grades',
                    color: Colors.teal,
                    onTap: onEnterGrades,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _QuickAction(
                    icon: Icons.calendar_month,
                    label: 'Timetable',
                    color: Colors.orange,
                    onTap: onViewTimetable,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _QuickAction(
                    icon: Icons.picture_as_pdf_outlined,
                    label: 'Reports',
                    color: Colors.red,
                    onTap: onViewReports,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),

            // Enrollment trend
            const _SectionTitle('Enrollment Trend'),
            const SizedBox(height: 10),
            Container(
              height: 190,
              padding: const EdgeInsets.fromLTRB(12, 20, 20, 12),
              decoration: _cardDecoration(),
              child: stats.enrollmentTrend.isEmpty
                  ? const Center(child: Text('No data yet'))
                  : LineChart(
                      LineChartData(
                        gridData: FlGridData(
                          show: true,
                          drawVerticalLine: false,
                          getDrawingHorizontalLine: (v) =>
                              FlLine(color: Colors.grey.shade200, strokeWidth: 1),
                        ),
                        titlesData: FlTitlesData(
                          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          bottomTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 34,
                              getTitlesWidget: (value, meta) => Text(
                                value.toInt().toString(),
                                style: TextStyle(fontSize: 10, color: Colors.grey.shade500),
                              ),
                            ),
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        lineBarsData: [
                          LineChartBarData(
                            spots: [
                              for (int i = 0; i < stats.enrollmentTrend.length; i++)
                                FlSpot(i.toDouble(), stats.enrollmentTrend[i]),
                            ],
                            isCurved: true,
                            color: theme.colorScheme.primary,
                            barWidth: 3,
                            dotData: const FlDotData(show: false),
                            belowBarData: BarAreaData(
                              show: true,
                              color: theme.colorScheme.primary.withOpacity(0.1),
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
            const SizedBox(height: 22),

            // Recent activity
            const _SectionTitle('Recent Activity'),
            const SizedBox(height: 10),
            Container(
              decoration: _cardDecoration(),
              child: Column(
                children: List.generate(recentActivity.length, (i) {
                  final item = recentActivity[i];
                  return Column(
                    children: [
                      ListTile(
                        leading: CircleAvatar(
                          backgroundColor: item.color.withOpacity(0.1),
                          child: Icon(item.icon, color: item.color, size: 20),
                        ),
                        title: Text(item.title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                        subtitle: Text(item.subtitle, style: const TextStyle(fontSize: 12)),
                        trailing: Text(
                          _timeAgo(item.time),
                          style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                        ),
                      ),
                      if (i != recentActivity.length - 1)
                        Divider(height: 1, indent: 16, color: Colors.grey.shade200),
                    ],
                  );
                }),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  BoxDecoration _cardDecoration() => BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      );

  String _timeAgo(DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }
}

/// ----- Pieces -----

class _GreetingHeader extends StatelessWidget {
  final AdminUser admin;
  const _GreetingHeader({required this.admin});

  @override
  Widget build(BuildContext context) {
    final hour = DateTime.now().hour;
    final greeting = hour < 12 ? 'Good morning' : (hour < 17 ? 'Good afternoon' : 'Good evening');

    return Row(
      children: [
        CircleAvatar(
          radius: 26,
          backgroundColor: Colors.indigo.shade50,
          backgroundImage: admin.imageUrl.isNotEmpty ? NetworkImage(admin.imageUrl) : null,
          child: admin.imageUrl.isEmpty
              ? Text(
                  admin.name.isNotEmpty ? admin.name[0].toUpperCase() : '?',
                  style: TextStyle(color: Colors.indigo.shade400, fontWeight: FontWeight.bold, fontSize: 18),
                )
              : null,
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('$greeting,', style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
            Text(admin.name, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87));
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: color, size: 18),
            ),
            Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(label, style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
          ],
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 3)),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}

class _AdminDrawer extends StatelessWidget {
  final AdminUser admin;
  const _AdminDrawer({required this.admin});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget item(IconData icon, String label, {VoidCallback? onTap}) {
      return ListTile(
        leading: Icon(icon, color: Colors.grey.shade700),
        title: Text(label, style: const TextStyle(fontSize: 14)),
        onTap: onTap ?? () => Navigator.pop(context),
      );
    }

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: theme.colorScheme.primary),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: Colors.white,
                  child: Text(
                    admin.name.isNotEmpty ? admin.name[0].toUpperCase() : '?',
                    style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(admin.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      Text(admin.role, style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          item(Icons.dashboard_outlined, 'Dashboard'),
          item(Icons.groups_outlined, 'Students'),
          item(Icons.badge_outlined, 'Lecturers'),
          item(Icons.menu_book_outlined, 'Courses'),
          item(Icons.edit_note, 'Grades'),
          item(Icons.calendar_month_outlined, 'Timetable'),
          item(Icons.picture_as_pdf_outlined, 'Reports'),
          const Divider(),
          item(Icons.settings_outlined, 'Settings'),
          item(Icons.logout, 'Log out'),
        ],
      ),
    );
  }
}

/// ----- Example usage -----

class AdminDashboardDemo extends StatelessWidget {
  const AdminDashboardDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.indigo, useMaterial3: true),
      home: AdminDashboardScreen(
        admin: AdminUser(name: 'Grace Mvula', role: 'System Administrator'),
        stats: DashboardStats(
          totalStudents: 1248,
          totalLecturers: 86,
          totalCourses: 142,
          averagePerformance: 68.4,
          enrollmentTrend: [900, 980, 1020, 1105, 1180, 1248],
        ),
        recentActivity: [
          ActivityItem(
            title: 'New student registered',
            subtitle: 'Chisomo Banda - BSC/CS/2023/014',
            icon: Icons.person_add_alt_1,
            color: Colors.indigo,
            time: DateTime.now().subtract(const Duration(minutes: 20)),
          ),
          ActivityItem(
            title: 'Grades submitted',
            subtitle: 'EDUF 1202 - 54 students',
            icon: Icons.edit_note,
            color: Colors.teal,
            time: DateTime.now().subtract(const Duration(hours: 3)),
          ),
          ActivityItem(
            title: 'Report card exported',
            subtitle: 'Semester 1 - BSc Computer Science',
            icon: Icons.picture_as_pdf_outlined,
            color: Colors.red,
            time: DateTime.now().subtract(const Duration(hours: 9)),
          ),
          ActivityItem(
            title: 'Timetable updated',
            subtitle: 'Faculty of Information Science',
            icon: Icons.calendar_month,
            color: Colors.orange,
            time: DateTime.now().subtract(const Duration(days: 1)),
          ),
        ],
      ),
    );
  }
}
