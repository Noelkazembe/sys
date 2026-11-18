class Student {
  final String regNo;
  final String fName;
  final String lname;
  final String studentClass;
  final String gender;
  final String feesStatus;
  final String studentStatus;
  final String dateEnrolled;

  Student({
    required this.regNo,
    required this.fName,
    required this.lname,
    required this.studentClass,
    required this.gender,
    required this.feesStatus,
    required this.studentStatus,
    required this.dateEnrolled
  });


  Map<String, dynamic> toMap(){
    return {
      'regNo' : regNo,
      'fName' : fName,
      'lname' : lname,
      'studentClass' : studentClass,
      'gender' : gender,
      'feesStatus' : feesStatus,
      'studentStatus' : studentStatus,
      'dateEnrolled' : dateEnrolled,
    };
  }

  factory Student.fromMap(Map<String, dynamic> maped){
    return Student(
      regNo: maped["regNo"], 
      fName: maped["fName"].toString(), 
      lname: maped["lname"], 
      studentClass: maped["studentClass"].toString(), 
      gender: maped["gender"], 
      feesStatus: maped["feesStatus"], 
      studentStatus: maped["studentStatus"], 
      dateEnrolled: maped["dateEnrolled"]
    );
  }
}