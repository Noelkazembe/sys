
import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:student_manager/util/models/student.dart';

class StudentDatabase{
    static Database? _database;

    Future<Database> get database async {
        if (_database != null) {
          return _database!;
        }

        _database = await initDatabase();
        return _database!;

    }

    Future<Database> initDatabase() async{
        final path = kIsWeb? "Students.db": join( await getDatabasesPath(), "students.db");
        return await openDatabase(
            path,
            version: 1,
            onCreate: (db, version) => onCreateDatabase(db, version),
        );
    }

    Future<void> onCreateDatabase(Database db, int version) async{
        await db.execute('''
            CREATE TABLE students(
                regNo TEXT PRIMARY KEY,
                fName TEXT,
                lname TEXT,
                studentClass TEXT,
                gender TEXT,
                feesStatus TEXT,
                studentStatus TEXT,
                dateEnrolled TEXT
            )
        ''');
    }

    Future<int> saveStudent(Student student) async{
        final db = await database;
         
        return await db.insert(
            'students',
            student.toMap()
        );
    }

    Future<List<Student>> getAllStudents() async{
        final db = await database;
        final mapped = await db.query('students');
        final allStudents  = mapped.map((student) {
            return Student.fromMap(student);
        }).toList();

        return allStudents;
    }

    Future<Student> getStudentDetails(String regNumber) async{
        final db = await database;
        final mapped = await db.query(
            "students",
            where: "regNo = ?",
            whereArgs: [regNumber]
        );
        if (mapped.isNotEmpty) {
          return Student.fromMap(mapped[0]);
        } else {
          return Student(
            regNo: "unkasdxnown", 
            fName: "unknosedfwn", 
            lname: "unknoewsdfwn", 
            studentClass: "unknown", 
            gender: "unknown", 
            feesStatus: "unknown", 
            studentStatus: "unknown", 
            dateEnrolled: "unknown"
            );
        }
        
    }
}