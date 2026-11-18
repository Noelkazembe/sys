import 'package:flutter/material.dart';
import 'package:student_manager/pages/admin/controllers/student_controller.dart';
import 'package:student_manager/util/models/student.dart';

class NewStudentEntry extends StatefulWidget {
  final void Function() onSaveStudent;
  const NewStudentEntry({super.key, required this.onSaveStudent});

  @override
  State<NewStudentEntry> createState() => _NewStudentEntryState();
}

class _NewStudentEntryState extends State<NewStudentEntry> {
    final TextEditingController fname = TextEditingController();
    final TextEditingController sname = TextEditingController();
    final TextEditingController className = TextEditingController();
    final TextEditingController genderTextController = TextEditingController();

    int studentsInClass = 0;

    Future<void> numberOfStudentsInClass(String className) async{
      final listed = await StudentController().studentByClass(className);
      setState(() {
        studentsInClass = listed.length;
      });
    }

  @override
  void dispose() {
    fname.dispose();
    sname.dispose();
    className.dispose();
    genderTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:// return NewStudentEntryDemo();
        Container(
        height: 300,
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.only(bottom: 25),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: BoxBorder.all(color: const Color.fromARGB(128, 158, 158, 158), width: 1)
        ),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.person_add,
                  color: Colors.indigo,
                  ),
                  SizedBox(
                  width: 10,
                  ),
                Text(
                  "New Student Details",
                  style: TextStyle(
                    fontWeight: .bold,
                    fontSize: 20,
                  ),
                ),
              ],
            ),

            SizedBox(
              height: 20,
            ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: fname,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.person),
                      label: Text("full Name"),
                      border: OutlineInputBorder(                                   
                      )
                    ),
                  ),
                ),

                SizedBox(
                  width: 15,
                ),

                Expanded(
                  child: TextField(
                    controller: sname,
                    decoration: InputDecoration(
                      label: Text("Surname"),
                      border: OutlineInputBorder(
                      
                      )
                    ),
                  ),
                )
              ],
            ),

            SizedBox(
              height: 15,
            ),
            
            Row(
              children: [
                Expanded(
                  child: DropdownMenu(
                    width: 300,
                    leadingIcon: Icon(Icons.class_sharp),
                    controller: className,
                    label: Text("----select class"),
                    enableFilter: true,
                    enableSearch: true,
                    dropdownMenuEntries: <DropdownMenuEntry<String>>[
                      DropdownMenuEntry(value: "form 1", label: "Form 1"),
                      DropdownMenuEntry(value: "form 2", label: "Form 2"),
                      DropdownMenuEntry(value: "form 3", label: "Form 3"),
                      DropdownMenuEntry(value: "form 4", label: "Form 4")
                    ]
                  ),
                ),
                
                SizedBox(
                  width: 15,
                ),

                Expanded(
                  child: DropdownMenu(
                    width: 300,
                    leadingIcon: Icon(Icons.wc),
                    controller: genderTextController,
                    label: Text("----select gender"),
                    enableFilter: true,
                    enableSearch: true,
                    dropdownMenuEntries: <DropdownMenuEntry<String>>[
                      DropdownMenuEntry(value: "male", label: "Male"),
                      DropdownMenuEntry(value: "female", label: "Female"),
                    ]
                  ),
                )
                
              ],
            ),

            Expanded(
              child: SizedBox(
              )
            ),

            Row(
              mainAxisAlignment: .end,
              children: [
                ElevatedButton.icon(
                  onPressed: (){
                    //closing the bottomsheet
                    Navigator.pop(context);
                  }, 
                  label: Text("Cancel"),
                  icon: Icon(Icons.cancel),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade400,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  ),
                ),

                SizedBox(
                  width: 10,
                ),

                ElevatedButton.icon(
                  onPressed: ()async {
                    if (fname.text.trim().isNotEmpty && genderTextController.text.trim().isNotEmpty && className.text.trim().isNotEmpty ) {
                      // final newStudent = StudentModel().student("ST0${studentsList.length}${DateTime.now().year}", fname.text.trim().toUpperCase(), sname.text.trim().toUpperCase(), className.text.trim(), 'paid', 'male');
                        final form = className.text.replaceFirst("Form", " ").trim();
                        await numberOfStudentsInClass(className.text);

                        setState(() {
                          saveStudent(
                            Student(
                              regNo: "S/$form/$studentsInClass/${DateTime.now().year.toString().replaceFirst("20", '').trim()}", 
                              fName: fname.text.trim().toUpperCase(), 
                              lname: sname.text.trim().toUpperCase(), 
                              studentClass: className.text.trim(), 
                              gender: genderTextController.text.trim(), 
                              feesStatus: 'Paid', 
                              studentStatus: 'ACTIVE', 
                              dateEnrolled: "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}"
                            )
                          );
                        });
                        
                      widget.onSaveStudent();
                      sname.text = "";
                      fname.text = "";
                      className.text = "";

                      Navigator.pop(context);
                    }
                    
                  }, 
                  label: Text("Save"),
                  icon: Icon(Icons.done),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade400,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  ),
                )
              ],
            )
          ],
        ),
      )
    );
  }

  void saveStudent(Student student) {
    StudentController().saveStudent(student);
  }
}