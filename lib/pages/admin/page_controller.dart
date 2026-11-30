import 'package:student_manager/pages/admin/home_page.dart';
import 'package:student_manager/pages/admin/report_page.dart';
import 'package:student_manager/pages/admin/settings_page.dart';
import 'package:student_manager/pages/admin/student_page_controller.dart';
import 'package:student_manager/pages/admin/teachers_screen.dart';
import 'package:student_manager/pages/admin/timetable_screen.dart';
import 'grade_entry.dart';
import 'fees_page.dart';
import 'package:flutter/material.dart';

class HomeController extends StatefulWidget {
  const HomeController({super.key});

  @override
  State<HomeController> createState() => _HomeControllerState();
}

class _HomeControllerState extends State<HomeController> {
  int selectedDestination = 0;
  final selectedColor = const Color.fromARGB(230, 23, 23, 164);

  // Order must match the destinations list below (same indexes).
  final List<Widget> pages = const [
    HomePage(),
    TimetableDemo(),
    GradesEntryPage(),
    FeesPage(),
    StudentPageController(),
    ReportPage(),
    TeachersScreen(),
    SettingsPage(),
  ];

  static const List<String> titles = [
    'Dashboard',
    'Timetables',
    'Grades Entry',
    'Fees collections',
    'Students',
    'Reports',
    'Teachers',
    'Settings',
  ];

  static const List<IconData> icons = [
    Icons.dashboard_outlined,
    Icons.calendar_month_outlined,
    Icons.grade_outlined,
    Icons.account_balance_wallet_outlined,
    Icons.people_outlined,
    Icons.bar_chart_outlined,
    Icons.person_outline,
    Icons.settings_outlined,
  ];

  static const List<IconData> selectedIcons = [
    Icons.dashboard,
    Icons.calendar_month,
    Icons.grade,
    Icons.account_balance_wallet,
    Icons.people,
    Icons.bar_chart,
    Icons.person,
    Icons.settings,
  ];

  void switchPage(int index) {
    setState(() {
      selectedDestination = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              child: Row(
                children: [
                  Icon(Icons.school, size: 32, color: Color(0xFF1E3A8A)),
                  SizedBox(width: 12),
                  Text(
                    'EduManager',
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            for (int i = 0; i < titles.length; i++)
              ListTile(
                leading: Icon(
                  i == selectedDestination ? selectedIcons[i] : icons[i],
                  color: i == selectedDestination ? selectedColor : null,
                ),
                title: Text(titles[i]),
                selected: i == selectedDestination,
                onTap: () {
                  switchPage(i);
                  Navigator.pop(context); // close the drawer
                },
              ),
          ],
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // ---------- Narrow screens (phones) ----------
          if (constraints.maxWidth <= 800) {
            return SafeArea(
              child: Stack(
                children: [
                  // Only the selected page is built on small screens.
                  Positioned.fill(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 48),
                      child: pages[selectedDestination],
                    ),
                  ),
                  Positioned(
                    top: 4,
                    left: 4,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: const [
                          BoxShadow(
                            color: Color.fromARGB(67, 158, 158, 158),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Builder(
                        builder: (context) {
                          return IconButton(
                            onPressed: () => Scaffold.of(context).openDrawer(),
                            icon: const Icon(Icons.menu),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          // ---------- Wide screens (desktop / tablet / web) ----------
          return Row(
            children: [
              NavigationRail(
                extended: true,
                minExtendedWidth: 240,
                backgroundColor: const Color(0xFFF5F6FA),
                selectedIndex: selectedDestination,
                selectedLabelTextStyle: TextStyle(color: selectedColor),
                onDestinationSelected: switchPage,
                leading: const Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
                  child: Row(
                    children: [
                      Icon(Icons.school, size: 32, color: Color(0xFF1E3A8A)),
                      SizedBox(width: 12),
                      Text(
                        'EduManager',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                destinations: [
                  for (int i = 0; i < titles.length; i++)
                    NavigationRailDestination(
                      icon: Icon(icons[i]),
                      selectedIcon: Icon(selectedIcons[i], color: selectedColor),
                      label: Text(titles[i]),
                    ),
                ],
                trailing: Expanded(
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor:
                                Theme.of(context).colorScheme.primary,
                            child:
                                const Icon(Icons.person, color: Colors.white),
                          ),
                          const SizedBox(width: 12),
                          const Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Admin Account',
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                              Text('System Access',
                                  style: TextStyle(
                                      fontSize: 12, color: Colors.grey)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const VerticalDivider(thickness: 1, width: 1),
              Expanded(
                child: Container(
                  color: Theme.of(context).colorScheme.surfaceContainerLowest,
                  padding: const EdgeInsets.all(8.0),
                  child: IndexedStack(
                    index: selectedDestination,
                    children: pages,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
