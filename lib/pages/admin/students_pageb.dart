import 'package:flutter/material.dart';
import 'package:student_manager/pages/admin/controllers/student_controller.dart';
import 'package:student_manager/pages/admin/storage/student_database.dart';
import 'package:student_manager/util/models/student.dart';
import 'package:student_manager/util/new_student_entry.dart';
import 'package:student_manager/util/status_builder.dart';
import 'package:student_manager/util/title_text.dart';

class StudentsPageb extends StatefulWidget {
  final void Function (Student studentInfo) onStudentSelected;
  const StudentsPageb({super.key, required this.onStudentSelected});

  @override
  State<StudentsPageb> createState() => _StudentsPagebState();
}

class _StudentsPagebState extends State<StudentsPageb> {
  String selectedClass = 'Form 1';
  bool gender = true;
  List filterByClass = [];
  // List<Student> studentsList = [];

  //controlller to handle new student inputs 


  final controller = StudentController();

  void saveStudent(Student student){
    // setState(() {
    //   StudentDatabase().saveStudent(student);
    // });

    controller.saveStudent(student);
  }

  void filteredList() async{
    final FilteredStudentsList = await controller.studentByClass(selectedClass);
    setState(() {      
      filterByClass = FilteredStudentsList;
    });
  }

  // void getStudents() async{
  //   final allStudents = await StudentDatabase().getAllStudents();
  //   setState(() {
  //     studentsList =  allStudents.map((student){
  //       return student;
  //     }).toList();
  //   });
  // }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void initState() {
    // controller.loadStudents();
    filteredList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final studentsList = controller.students;

    

    final boysList = filterByClass.where((student) => student.gender == "Male").toList();
    
    return Container(
      padding: .all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6FA),
        borderRadius: .circular(15)
      ),
      child: Column(
        mainAxisAlignment: .start,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              TitleText(title: "All students"),
              
              SizedBox(
                width: 25,
              ),

              Expanded(
                child: Container(
                  padding: EdgeInsets.only(left: 15),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: TextField(
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hint: Row(
                        children: [
                          Icon(Icons.search),
                          SizedBox(
                            width: 10,
                          ),
                          Text("Search Student..... ")
                        ],
                      ),
                      
                    ),
                  ),
                )
              ),

              SizedBox(
                width: 25,
              ),
              
              ElevatedButton.icon(
                onPressed: () {                  
                  showDialog(
                    context: context, 
                    builder: (context){
                      return Container(
                        color: Colors.grey,
                        height: 100,
                        width: 100,
                      );
                    }
                  );
                },
                icon: Icon(Icons.add),
                label:  Text("Add New Student",),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade700,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                ),
              ),

              SizedBox(
                width: 10,
              ),

              PopupMenuButton(
                itemBuilder: (context){
                  return [
                    PopupMenuItem(
                      child: ListTile(
                        title: Text("Export student list"),
                        leading: Icon(Icons.picture_as_pdf_outlined,),
                      ),
                    ),

                    PopupMenuItem(
                      child: ListTile(
                        title: Text("Import students"),
                        leading: Icon(Icons.input)
                      ),
                    ),

                    PopupMenuItem(
                      child: ListTile(
                        title: Text("Export student list"),
                        leading: Icon(Icons.picture_as_pdf,),
                      ),
                    ),

                  ];
                }
              )
             
            ],
          ),
      
          SizedBox(height: 15,),
      
          Row(
            children: ['Form 1', 'Form 2', 'Form 3', 'Form 4'].map((status) {
              final isSelected = selectedClass == status;
              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: ChoiceChip(
                  label: Text(status),
                  selected: isSelected,
                  onSelected: (val) async{
                    if (val) {
                      setState(() => selectedClass = status);
                      filteredList();
                    }
                  },
                ),
              );
            }).toList(),
          ),
          
          SizedBox(height: 15,),
      
          Card(
            elevation: 0,
            color: Colors.blue.shade50.withValues(alpha: 0.5),
            shape: RoundedRectangleBorder(side: BorderSide(color: Colors.blue.shade100)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children:  [
                      Text('Number of students in $selectedClass', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('${filterByClass.length}', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: filterByClass.isNotEmpty? boysList.length/filterByClass.length: 0,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(8),
                    backgroundColor: Colors.blue.shade300,
                    color: Colors.indigo,
                  ),
      
                  SizedBox(
                    height: 15,
                  ),
      
                  Row(
                    mainAxisAlignment: .start,
                    children: [
                      Card(
                        color: Color(0xFF1E3A8A),
                        child: SizedBox(
                          height: 15,
                          width: 15,      
                        ),
                      ),
      
                      SizedBox(
                        width: 15,
                      ),
      
                      Text('Boys', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                    ],
                  ),
      
                  SizedBox(
                    height: 15,
                  ),
      
                  Row(
                    mainAxisAlignment: .start,
                    children: [
                      Card(
                        child: SizedBox(
                          height: 15,
                          width: 15,
                          
                        ),
                      ),
      
                      SizedBox(
                        width: 15,
                      ),
      
                      Text('Girls', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                    ],
                  )
                ],
              ),
            ),
          ),
      
          SizedBox(
            height: 15,
          ),

          Expanded(
            child: Container(
              decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: .circular(15),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: .04), blurRadius: 10, offset: const Offset(0, 4)),
              ],
              ),

              child: FutureBuilder(
                future: StudentDatabase().getAllStudents(),
                builder: (context, asyncSnapshot) {
                    if (asyncSnapshot.hasData) {
                      return SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: SizedBox(
                        width: double.infinity,
                        child: DataTable(
                          horizontalMargin: 24,
                          columns: const [
                            DataColumn(label: Text('Student ID', style: TextStyle(fontWeight: FontWeight.bold))),
                            DataColumn(label: Text('Student Name', style: TextStyle(fontWeight: FontWeight.bold))),
                            DataColumn(label: Text('Class', style: TextStyle(fontWeight: FontWeight.bold))),
                            DataColumn(label: Text('Payment Status', style: TextStyle(fontWeight: FontWeight.bold))),
                            DataColumn(label: Text('Actions', style: TextStyle(fontWeight: FontWeight.bold))),
                          ],
                          
                          rows: filterByClass.map((student){
                            return DataRow(
                              cells: [
                                DataCell(SelectableText(
                                  student.regNo, 
                                  style: TextStyle(
                                    fontWeight: .bold,
                                    color: Colors.blueGrey
                                  ),
                                  ),
                                ),
                                DataCell(Wrap(
                                  children: [
                                    SelectableText(
                                      "${student.fName} ${student.lname}",
                                      minLines: 1,
                                      maxLines: 5,
                                      
                                      style: TextStyle(
                                        fontWeight: .bold,
                                        color: const Color.fromARGB(255, 27, 40, 63)
                                      ),
                                    ),
                                  ],
                                )),
                                DataCell(Text(student.studentClass)),
                                DataCell(                                 
                                  buildStatusBadge(student.feesStatus)
                                ),
                                DataCell(
                                  IconButton(
                                    tooltip: "View student details",
                                    onPressed: (){
                                      widget.onStudentSelected(student);
                                      // StudentsInfo().getStudentDetail(student['id']);
                                    }, 
                                    icon: Icon(Icons.arrow_circle_right_outlined)
                                  )
                                )
                              ]
                            );
                          }).toList(),
                        ),
                      ),
                    );
                    } else if(asyncSnapshot.connectionState == ConnectionState.waiting) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: Colors.indigo,
                        ),
                      );
                    }

                    else{
                      return Text(
                        asyncSnapshot.error.toString()
                      );
                    }
                }
              ),
            ),
          ),
        ],
      ),
    );
  }
}