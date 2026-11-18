import 'package:flutter/material.dart';
import 'package:student_manager/pages/admin/student_profile_performance_screen.dart';
import 'package:student_manager/pages/admin/students_pageb.dart';
import 'package:student_manager/util/models/student.dart';

class StudentPageController extends StatefulWidget {
  const StudentPageController({super.key});

  @override
  State<StudentPageController> createState() => _StudentPageControllerState();
}

class _StudentPageControllerState extends State<StudentPageController> {
  Student studentDetails = Student(
    regNo: "unknown", 
    fName: "unknown", 
    lname: "unknown", 
    studentClass: "unknown", 
    gender: "unknown", 
    feesStatus: "unknown", 
    studentStatus: "unknown", 
    dateEnrolled: "unknown"
  );


  int pageIndex = 0;
  @override
  Widget build(BuildContext context) {
    return IndexedStack(
      index: pageIndex,
      children: [
        StudentsPageb(
          onStudentSelected: (details){
            final info = details;
            setState(() {
              studentDetails = info;
              pageIndex = 1;
              //  selectedStudent = StudentsInfo().getStudentDetail(regNumber);
            });            
          },
        ),

        // StudentDetailsPage(student: Student(
        //   name: "Noel Kazmebe", 
        //   regNumber: "hkuxs", 
        //   program: 'program', 
        //   faculty: 'faculty', 
        //   yearOfStudy: 'yearOfStudy', 
        //   email: 'email', 
        //   phone: 'phone', 
        //   address: 'address'))

        StudentProfilePerformanceScreen(
          details: studentDetails,
          currentGrades: [
          SubjectGrade(subject: 'Mathematics', score: 78, grade: 'B+'),
          SubjectGrade(subject: 'Physics', score: 65, grade: 'B'),
          SubjectGrade(subject: 'Chemistry', score: 70, grade: 'C'),
          SubjectGrade(subject: 'Biology', score: 88, grade: 'A'),
          SubjectGrade(subject: 'English', score: 42, grade: 'D'),
          SubjectGrade(subject: "Agriculture", score: 80, grade: 'A')
        ],
        
        termHistory: [
          TermResult(term: 'Term 1', average: 88),
          TermResult(term: 'Term 2', average: 63),
          TermResult(term: 'Term 3', average: 60),
          // TermResult(term: 'Yr2 S2', average: 68),
          // TermResult(term: 'Yr3 S1', average: 71),
        ],
        onBackButtonPressed: () {
          setState(() {
            pageIndex = 0;
          });
        },
        ),
      ],
    );
  }
}