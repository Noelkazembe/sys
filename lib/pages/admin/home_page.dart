import 'package:flutter/material.dart';
import 'package:student_manager/pages/admin/controllers/student_controller.dart';
import 'package:student_manager/pages/admin/storage/student_database.dart';
import 'package:student_manager/util/models/student.dart';
import 'package:student_manager/util/new_student_entry.dart';
import 'package:student_manager/util/title_text.dart';
import 'package:student_manager/util/action/page_switch.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int numberOfStudents = 1;
  int colums = 1;
  final controller = StudentController();


  Future<void> getNumberOfStudents() async{
    final number = await controller.getNumberOfStudents();
    setState(() {
      numberOfStudents = number;
    });
  }

  @override
  void initState() {
    controller.loadStudents();
    getNumberOfStudents();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: EdgeInsets.only(left: 15, right: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6FA),
        borderRadius: .circular(15)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TitleText(title: 'Welcome Back, Admin'),
      
                  const Text('Here is what requires your attention today'),
                ],
              ),
              ElevatedButton.icon(
                onPressed: () {
                  showModalBottomSheet(
                    context: context, 
                    builder: ((context) {
                      return NewStudentEntry(onSaveStudent: getNumberOfStudents);
                    }
                  )
                );
                },
                icon: const Icon(Icons.add),
                label: const Text('Enroll New Student'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E3A8A),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                ),
              )
            ],
          ),
          const SizedBox(height: 32),
      
          LayoutBuilder(
            builder: (context, constraints) {
              int crossAxisCount = constraints.maxWidth > 1200 ? 4 : 2;
              return GridView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  mainAxisExtent: 150,
                  childAspectRatio: 2.2,
                ),
                children:  [
                  GestureDetector(
                    onTap: ()=> PageSwitch().switchPage(4),
                    child: MetricSummaryCard(
                      title: 'Total Students',
                      value: numberOfStudents.toString(),
                      subtitle: '-----',
                      icon: Icons.people,
                      color: Colors.blue,
                    ),
                  ),
                  
                  MetricSummaryCard(
                    title: 'Active Teachers',
                    value: '23',
                    subtitle: '-----',
                    icon: Icons.co_present,
                    color: Colors.teal,
                  ),
                  MetricSummaryCard(
                    title: 'Collected Fees',
                    value: 'MWK 78,450',
                    subtitle: '------',
                    icon: Icons.account_balance,
                    color: Colors.green,
                  ),
                  MetricSummaryCard(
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
   
                Flexible(
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: .all(10),
                          decoration: BoxDecoration(
                            borderRadius: .circular(15),
                            color: Colors.white,
                          ),
                  
                          child: Column(
                            crossAxisAlignment: .start,
                            children: [
                              Text(
                                "Best performing students",
                                style: TextStyle(
                                  fontWeight: .bold,
                                  fontSize: 16,
                                ),
                              ),
                  
                              SizedBox(
                                height: 5,
                              ),
                  
                              Expanded(
                                child: ListView.builder(
                                  itemCount: 10,
                                  itemBuilder: (context, index){
                                    return ListTile(
                                      title: Text(
                                        "Noel Kazembe",
                                        style: TextStyle(
                                          
                                        ),
                                      ),
                                
                                      leading: Text(
                                        '${index + 1}'
                                      ),
                                    );
                                  }
                                ),
                              )
                            ],
                          ),
                        )
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),
      
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    padding: .all(12),
                    decoration: BoxDecoration(
                      color: Colors.white70,
                      borderRadius: .circular(15),
    
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Recent Administrative Activity',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const Divider(height: 24),
                          Expanded(
                            child: ListView(
                              children: const [
                                ActivityLogTile(
                                  message: 'Grade matrix finalized for Class 10A by Mr. Harrison',
                                  time: '10 mins ago',
                                  icon: Icons.assignment_turned_in_outlined,
                                ),
                                ActivityLogTile(
                                  message: 'New Timetable schedule generated for Science Department',
                                  time: '1 hour ago',
                                  icon: Icons.calendar_today_outlined,
                                ),
                                ActivityLogTile(
                                  message: 'Fee transaction confirmation generated for Student ID #9982',
                                  time: '2 hours ago',
                                  icon: Icons.receipt_long_outlined,
                                ),
                                
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                
    
                const SizedBox(width: 16),
                Expanded(
                  flex: 1,
                  child: Card(color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha:  0.3),
      elevation: 0,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: .circular(14),
          boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: .01), blurRadius: 10, offset: const Offset(0, 4)),
      ],
            ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
          const Text(
            'Pending approvals',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 12),
          // const Row(
          //   children: [
          //     Icon(Icons.cloud_done, color: Colors.green),
          //     SizedBox(width: 8),
          //     Text('All local data backed up to cloud'),
          //   ],
          // ),
    
          ListTile(
            title: Text(
              "New registration",
            ),
    
            leading: Icon(
              Icons.verified,
              color: Colors.orange,
            ),
    
            subtitle: Text(
              "Maxwell manda registered waiting approval (Maths, physics and biology",
                overflow: .ellipsis,
              ),
    
              // trailing: Row(
              //   children: [
              //     ElevatedButton.icon(onPressed: (){}, label: Text("Approve"), icon: Icon(Icons.done)),
              //     ElevatedButton.icon(onPressed: (){}, label: Text("Reject"), icon: Icon(Icons.cancel)),
              //   ],
              // )
            ),
            
          const Spacer(),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.sync),
            label: const Text('Force Backup Now'),
          )
                ],
          ),
        ),
      ),
      ),
      ),
      ],
      ),
      )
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
    super.key,required 
    this.message,required 
    this.time,required 
    this.icon,
    });
    
    @override Widget build(BuildContext context) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            Icon(
              icon, 
              size: 20, 
              color: Colors.grey
            ),
            const SizedBox(
              width: 12
            ),
            
            Expanded(
              child: Text(
                message, 
                style: const TextStyle(
                  fontSize: 14
                  )
                ),
            ),
                
            Text(
              time, 
              style: const TextStyle(
                fontSize: 12, 
                color: Colors.grey)),
              ],
            ),
        );
    }
}


/// 📇 Reusable Metric Display Widgets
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
        borderRadius: .circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: .01), blurRadius: 10, offset: const Offset(0, 4)),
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
                  Text(title, style: const TextStyle(color: Colors.grey, fontSize: 14, overflow: .ellipsis)),
                  Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22, overflow: .ellipsis)),
                  Text(subtitle, style: TextStyle(color: color, fontSize: 11, overflow: .ellipsis)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

/// 📋 Activity Logging Items


//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Dashboard",
//           style: TextStyle(
//             fontWeight: .bold,
//             fontSize: 30,
//           ),
//         ),
//       ),

//       body: Padding(
//         padding: const EdgeInsets.all(15),
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               Container(
//                 padding: EdgeInsets.all(10),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: .circular(20)
//                 ),
//                 child: LayoutBuilder(
//                   builder:(context, constraints) {
//                     if (constraints.maxWidth >= 700) {                 
//                         colums = 3;                  
//                     } else {                 
//                         colums = 1;                  
//                     }
//                   return GridView.builder(
//                     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                       crossAxisCount: colums,
//                       //  childAspectRatio: 4,
//                       mainAxisSpacing: 16,
//                       crossAxisSpacing: 16,
//                       mainAxisExtent: 120
//                     ),
//                     shrinkWrap: true,
//                     physics: NeverScrollableScrollPhysics(),
//                     itemCount: 3,
//                     itemBuilder: (context, index){
//                       return  Container(                                       
//                         decoration: BoxDecoration(
//                           borderRadius: .circular(20),
//                           color: const Color.fromARGB(47, 110, 191, 205),
//                         ),
//                         child: Padding(
//                           padding: const EdgeInsets.all(10),
//                           child: Row(
//                             children: [
//                               Text('Students')
//                             ],
//                           )
//                         )
//                       );
//                     }
//                   );
//                   }
//                 ),
//               ),
//               SizedBox(
//                 height: 20,
//               ),
//               Row(
//                 children: [
//                   Expanded(
//                     flex: 2,
//                     child: Container(
//                       padding: .all(15),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: .circular(20)
//                       ),
//                       child: Column(
//                         children: [
//                           Text(
//                             "Overall class pass rate",
//                             style: TextStyle(
//                               fontWeight: .bold,
//                               fontSize: 20,
//                               color: Colors.black87
//                             ),
//                           ),
//                           SizedBox(
//                             height: 15,
//                           ),
//                           PassRateGrath(),
//                         ],
//                       )
//                     )
//                   ),

//                   SizedBox(
//                     width: 20,
//                   ),

//                   Expanded(
//                     flex: 1, 
//                     child: Container(
//                       padding: .all(15),                      
//                       height: 200,
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: .circular(20)
//                       ),
//                     ),
//                   ),                  
//                 ],
//               ),

//               SizedBox(
//                     height: 20,
//                   ),
//                   Container(
//                     padding: EdgeInsets.all(15),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       // border:Border.all(
//                       //   strokeAlign: 1,
//                       //   color: const Color.fromARGB(96, 158, 158, 158)
//                       // ),
//                       borderRadius: .circular(20)
//                     ),

                    
//                     child: LayoutBuilder(
//                       builder:(context, constraints) {      
//                       return Column(
//                         children: [
//                           Text(
//                             "Top Stundents for Term 2",
//                             style: TextStyle(
//                               fontWeight: .bold,
//                               fontSize: 20,
//                               color: Colors.black87
//                             ),
//                           ),
//                           SizedBox(
//                             height: 15,
//                           ),
//                           Row(
//                             mainAxisAlignment: .spaceAround,
//                             children: [
//                               Text("Pos.",
//                                 style: TextStyle(
//                                   fontWeight: .bold,
//                                 ),
//                               ),
//                               Text("Full Name",
//                                 style: TextStyle(
//                                   fontWeight: .bold,
//                                 ),
//                               ),
//                               Text("Form",
//                                 style: TextStyle(
//                                   fontWeight: .bold,
//                                 ),
//                               ),
//                               Text("Average",
//                                 style: TextStyle(
//                                   fontWeight: .bold,
//                                 ),
//                               ),
//                               Text("",
//                                 style: TextStyle(
//                                   fontWeight: .bold,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           SizedBox(
//                             height: 10,
//                           ),

//                           ListView.builder(
//                             physics: NeverScrollableScrollPhysics(),
//                             shrinkWrap: true,
//                             itemCount: 10,
//                             itemBuilder: (context, index){
//                               return Container(
//                                 color: index %2 == 0? const Color.fromARGB(72, 52, 74, 85): null,
//                                 padding: EdgeInsets.only(top: 10, bottom: 10  ),
//                                 child: Row(
//                                   mainAxisAlignment: .spaceAround,
//                                   children: [
//                                   Text('${index + 1}'),
//                                     Text("Noel Kazembe $index"),
//                                     Text("3"),
//                                     Text("450"),
//                                     Text('Passed')
//                                   ],
//                                 ),
//                               );
//                           }),
//                         ],
//                       );
//                       }
//                     ),
//                   )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }