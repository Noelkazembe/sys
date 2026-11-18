import 'package:flutter/material.dart';
import 'package:student_manager/pages/admin/storage/student_database.dart';
import 'package:student_manager/util/models/student.dart';

class StudentController extends ChangeNotifier {
  bool isLoading = false;
  final database = StudentDatabase();
  List<Student> students = [];
  int numberOfStudents = 1;

  
  Future <int> getNumberOfStudents() async{  
    notifyListeners();
    await loadStudents();
    numberOfStudents = students.length;
    notifyListeners();

    return numberOfStudents;    
  }

  Future<void> loadStudents() async{
    isLoading = true;
    notifyListeners();

    students = await database.getAllStudents();
    isLoading = false;
    notifyListeners();
  }

  Future<void> saveStudent(Student student) async{
    await database.saveStudent(student);
    await loadStudents();
  }

  Future <List<Student>> studentByClass(String className) async{
    notifyListeners();

    
    await loadStudents();
    print("$className studens loading.......................");
    
    final filterByClass = students.where((form) {
      return form.studentClass == className;
    }).toList();

    return filterByClass;
  }

}