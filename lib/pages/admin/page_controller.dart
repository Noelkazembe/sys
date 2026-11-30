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

  void openDrawer(){
    
  }


  void switchPage(int index){
    setState(() {
      selectedDestination = index;
    });
  }

  List<Widget> pages = [
    HomePage(),
    TimetableDemo(),
    GradesEntryPage(),
    FeesPage(),
    StudentPageController(),
    ReportPage(),
    TeachersScreen(),
    SettingsPage(),
  ];
  int selectedDestination = 0;
  bool extendNavRail = true;
  final selectedColor = Color.fromARGB(230, 23, 23, 164);
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(child: Text("Edu manager")),

            Text("Contents cominng soon")
          ],
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {

          if(constraints.maxWidth <= 800){
            return Stack(
              children: [
                

                Expanded(
                child: Container(
                  child: pages[selectedDestination],
                ),
              ),

              Positioned(
                  top: 0.5,
                  left: 0.1,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: .circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: const Color.fromARGB(67, 158, 158, 158),
                        )
                      ]
                    ),
                    child: Builder(
                      builder: (context) {
                        return IconButton(
                          onPressed: ()=> Scaffold.of(context).openDrawer(), 
                          icon: Icon(Icons.menu),
                        );
                      }
                    ),
                  )
                ),

              ],
            );
          }
          return Expanded(
            child: Row(
              children: [
                NavigationRail(
                  extended: true,
                  minExtendedWidth: 240,
                  backgroundColor: const Color(0xFFF5F6FA),
                  selectedIndex: selectedDestination,
                  selectedLabelTextStyle: TextStyle(
                    color: Color.fromARGB(230, 23, 23, 164),
                  ),
                  onDestinationSelected: switchPage,
                  leading: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
                    child: Row(
                      children: [
                        Icon(Icons.school, size: 32, color: Color(0xFF1E3A8A)),
                        SizedBox(width: 12),
                        Text(
                          'EduManager',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.dashboard_outlined,),
                      selectedIcon: Icon(Icons.dashboard, color: Color.fromARGB(230, 23, 23, 164)),      
                      label: Text('Dashboard'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.calendar_month_outlined),
                      selectedIcon: Icon(Icons.calendar_month, color: Color.fromARGB(230, 23, 23, 164)),
                      label: Text('Timetables'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.grade_outlined),
                      selectedIcon: Icon(Icons.grade, color: Color.fromARGB(230, 23, 23, 164)),
                      label: Text('Grades Entry'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.account_balance_wallet_outlined),
                      selectedIcon: Icon(Icons.account_balance_wallet, color: Color.fromARGB(230, 23, 23, 164)),
                      label: Text('Fees collections'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.people_outlined), 
                      selectedIcon: Icon(Icons.people, color: Color.fromARGB(230, 23, 23, 164)),
                      label: Text('Students')
                    ),
            
                    NavigationRailDestination(
                      icon: Icon(Icons.person_outline),
                      selectedIcon: Icon(Icons.person, color: Color.fromARGB(230, 23, 23, 164)),
                      label: Text('Teacher'),
                    ),
            
                    NavigationRailDestination(
                      icon: Icon(Icons.settings_outlined),
                      selectedIcon: Icon(Icons.settings, color: Color.fromARGB(230, 23, 23, 164)),
                      label: Text('Settings'),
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
                              backgroundColor: Theme.of(context).colorScheme.primary,
                              child: const Icon(Icons.person, color: Colors.white),
                            ),
                            const SizedBox(width: 12),
                            const Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Admin Account', style: TextStyle(fontWeight: FontWeight.bold)),
                                Text('System Access', style: TextStyle(fontSize: 12, color: Colors.grey)),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                
                const VerticalDivider(thickness: 1, width: 1),
                
                // 💻 Main Scalable WorkSpace Window Frame
                Expanded(
                  child: Container(
                    color: Theme.of(context).colorScheme.surfaceContainerLowest,
                    padding: const EdgeInsets.all(8.0),
                    // child: AnimatedSwitcher(
                    //   duration: const Duration(seconds: 1),
                    //   child: pages[selectedDestination],
                    // ),
                    child: IndexedStack(
                      index: selectedDestination,
                      children: pages
                    ),
                  ),
                ),
              ],
            ),
          );
        }
      )
    );
  }
}
