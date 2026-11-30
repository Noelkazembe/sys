import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:student_manager/util/models/student.dart';

class StudentDatabase {
  static Future<Database>? _dbFuture;

  Future<Database> get database => _dbFuture ??= initDatabase();

  Future<Database> initDatabase() async {
    final path = kIsWeb
        ? 'students.db'
        : join(await getDatabasesPath(), 'students.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: onCreateDatabase,
    );
  }

  Future<void> onCreateDatabase(Database db, int version) async {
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

  Future<int> saveStudent(Student student) async {
    final db = await database;
    return await db.insert(
      'students',
      student.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Student>> getAllStudents() async {
    final db = await database;
    final mapped = await db.query('students');
    return mapped.map((student) => Student.fromMap(student)).toList();
  }

  Future<Student?> getStudentDetails(String regNumber) async {
    final db = await database;
    final mapped = await db.query(
      'students',
      where: 'regNo = ?',
      whereArgs: [regNumber],
    );
    return mapped.isNotEmpty ? Student.fromMap(mapped.first) : null;
  }
}