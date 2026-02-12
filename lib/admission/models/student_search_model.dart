// To parse this JSON data, do
//
//     final studentSearchModel = studentSearchModelFromJson(jsonString);

import 'dart:convert';

StudentSearchModel studentSearchModelFromJson(String str) => StudentSearchModel.fromJson(json.decode(str));

String studentSearchModelToJson(StudentSearchModel data) => json.encode(data.toJson());

class StudentSearchModel {
  bool? status;
  int? statusCode;
  String? message;
  List<StudentData>? data;
  dynamic errors;

  StudentSearchModel({
    this.status,
    this.statusCode,
    this.message,
    this.data,
    this.errors,
  });

  factory StudentSearchModel.fromJson(Map<String, dynamic> json) => StudentSearchModel(
    status: json["status"],
    statusCode: json["statusCode"],
    message: json["message"],
    data: json["data"] == null ? [] : List<StudentData>.from(json["data"]!.map((x) => StudentData.fromJson(x))),
    errors: json["errors"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusCode": statusCode,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "errors": errors,
  };
}

class StudentData {
  String? id;
  String? studentSessionId;
  String? session;
  String? firstName;
  String? lastName;
  String? fatherName;
  String? motherName;
  String? mobile;
  String? email;
  String? admissionNo;
  String? dob;
  String? photo;
  String? studentClass;
  String? section;
  String? rollNo;
  String? sessionId;
  String? classId;
  String? sectionId;
  String? studentStatus;
  String? sessionStudentStatus;

  StudentData({
    this.id,
    this.studentSessionId,
    this.session,
    this.firstName,
    this.lastName,
    this.fatherName,
    this.motherName,
    this.mobile,
    this.email,
    this.admissionNo,
    this.dob,
    this.photo,
    this.studentClass,
    this.section,
    this.rollNo,
    this.sessionId,
    this.classId,
    this.sectionId,
    this.studentStatus,
    this.sessionStudentStatus,
  });

  factory StudentData.fromJson(Map<String, dynamic> json) => StudentData(
    id: json["id"],
    studentSessionId: json["student_session_id"],
    session: json["session"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    fatherName: json["father_name"],
    motherName: json["mother_name"],
    mobile: json["mobile"],
    email: json["email"],
    admissionNo: json["admission_no"],
    dob: json["dob"],
    photo: json["photo"],
    studentClass: json["class"],
    section: json["section"],
    rollNo: json["roll_no"],
    sessionId: json["session_id"],
    classId: json["class_id"],
    sectionId: json["section_id"],
    studentStatus: json["Student_status"],
    sessionStudentStatus: json["Session_student_status"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "student_session_id": studentSessionId,
    "session": session,
    "first_name": firstName,
    "last_name": lastName,
    "father_name": fatherName,
    "mother_name": motherName,
    "mobile": mobile,
    "email": email,
    "admission_no": admissionNo,
    "dob": dob,
    "photo": photo,
    "class": studentClass,
    "section": section,
    "roll_no": rollNo,
    "session_id": sessionId,
    "class_id": classId,
    "section_id": sectionId,
    "Student_status": studentStatus,
    "Session_student_status": sessionStudentStatus,
  };
}
