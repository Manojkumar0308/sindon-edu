// To parse this JSON data, do
//
//     final getStudentModel = getStudentModelFromJson(jsonString);

import 'dart:convert';

GetStudentModel getStudentModelFromJson(String str) => GetStudentModel.fromJson(json.decode(str));

String getStudentModelToJson(GetStudentModel data) => json.encode(data.toJson());

class GetStudentModel {
  bool? status;
  int? statusCode;
  String? message;
  List<GetStudentData>? data;

  GetStudentModel({
    this.status,
    this.statusCode,
    this.message,
    this.data,
  });

  factory GetStudentModel.fromJson(Map<String, dynamic> json) => GetStudentModel(
    status: json["status"],
    statusCode: json["statusCode"],
    message: json["message"],
    data: json["data"] == null ? [] : List<GetStudentData>.from(json["data"]!.map((x) => GetStudentData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusCode": statusCode,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class GetStudentData {
  int? studentSessionId;
  int? studentId;
  String? firstName;
  String? lastName;
  String? fatherName;
  String? motherName;
  String? mobile;
  String? email;
  String? admissionNo;
  String? dob;
  String? photo;
  String? studentStatus;
  String? studentSessionStatus;
  String? rollNo;
  int? isTransport;
  String? concessionType;
  int? ots;
  int? classId;
  String? className;
  int? sectionId;
  String? sectionName;
  int? sessionId;
  String? sessionName;
  int? totalPendingFee;
  String? lastFeeMonth;
  String? finalFeeStatus;

  GetStudentData({
    this.studentSessionId,
    this.studentId,
    this.firstName,
    this.lastName,
    this.fatherName,
    this.motherName,
    this.mobile,
    this.email,
    this.admissionNo,
    this.dob,
    this.photo,
    this.studentStatus,
    this.studentSessionStatus,
    this.rollNo,
    this.isTransport,
    this.concessionType,
    this.ots,
    this.classId,
    this.className,
    this.sectionId,
    this.sectionName,
    this.sessionId,
    this.sessionName,
    this.totalPendingFee,
    this.lastFeeMonth,
    this.finalFeeStatus,
  });

  factory GetStudentData.fromJson(Map<String, dynamic> json) => GetStudentData(
    studentSessionId: json["student_session_id"],
    studentId: json["student_id"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    fatherName: json["father_name"],
    motherName: json["mother_name"],
    mobile: json["mobile"],
    email: json["email"],
    admissionNo: json["admission_no"],
    dob: json["dob"],
    photo: json["photo"],
    studentStatus: json["student_status"],
    studentSessionStatus: json["student_session_status"],
    rollNo: json["roll_no"],
    isTransport: json["is_transport"],
    concessionType: json["concession_type"],
    ots: json["ots"],
    classId: json["class_id"],
    className: json["class_name"],
    sectionId: json["section_id"],
    sectionName: json["section_name"],
    sessionId: json["session_id"],
    sessionName: json["session_name"],
    totalPendingFee: json["total_pending_fee"],
    lastFeeMonth: json["last_fee_month"],
    finalFeeStatus: json["final_fee_status"],
  );

  Map<String, dynamic> toJson() => {
    "student_session_id": studentSessionId,
    "student_id": studentId,
    "first_name": firstName,
    "last_name": lastName,
    "father_name": fatherName,
    "mother_name": motherName,
    "mobile": mobile,
    "email": email,
    "admission_no": admissionNo,
    "dob": dob,
    "photo": photo,
    "student_status": studentStatus,
    "student_session_status": studentSessionStatus,
    "roll_no": rollNo,
    "is_transport": isTransport,
    "concession_type": concessionType,
    "ots": ots,
    "class_id": classId,
    "class_name": className,
    "section_id": sectionId,
    "section_name": sectionName,
    "session_id": sessionId,
    "session_name": sessionName,
    "total_pending_fee": totalPendingFee,
    "last_fee_month": lastFeeMonth,
    "final_fee_status": finalFeeStatus,
  };
}
