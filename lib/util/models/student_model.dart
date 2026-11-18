class StudentModel {

  Map<String, dynamic> student(
    String id,
    String firstname,
    String  surname,
    String form,
    String feesStatus,
    String gender,
  ){
    return{
      "id": id,
      'firstname': firstname,
      'surname': surname,
      'className': form,
      'fees status': feesStatus,
      'gender': gender
    };
  }

}