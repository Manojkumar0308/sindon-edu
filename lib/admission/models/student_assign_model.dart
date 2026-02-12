// To parse this JSON data, do
//
//     final studentAssignModel = studentAssignModelFromJson(jsonString);

import 'dart:convert';

StudentAssignModel studentAssignModelFromJson(String str) => StudentAssignModel.fromJson(json.decode(str));

String studentAssignModelToJson(StudentAssignModel data) => json.encode(data.toJson());

class StudentAssignModel {
  bool? status;
  int? statusCode;
  String? message;
  Data? data;
  dynamic errors;

  StudentAssignModel({
    this.status,
    this.statusCode,
    this.message,
    this.data,
    this.errors,
  });

  factory StudentAssignModel.fromJson(Map<String, dynamic> json) => StudentAssignModel(
    status: json["status"],
    statusCode: json["statusCode"],
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
    errors: json["errors"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusCode": statusCode,
    "message": message,
    "data": data?.toJson(),
    "errors": errors,
  };
}

class Data {
  int? id;
  int? studentId;
  int? sessionId;
  String? parentUserId;
  int? classId;
  int? sectionId;
  String? rollNo;
  int? isSiblings;
  int? isTransport;
  dynamic lastExamMarks;
  dynamic concessionType;
  int? ots;
  dynamic otsApprovedBy;
  dynamic otsRemark;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  Student? student;
  ParentUser? parentUser;

  Data({
    this.id,
    this.studentId,
    this.sessionId,
    this.parentUserId,
    this.classId,
    this.sectionId,
    this.rollNo,
    this.isSiblings,
    this.isTransport,
    this.lastExamMarks,
    this.concessionType,
    this.ots,
    this.otsApprovedBy,
    this.otsRemark,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.student,
    this.parentUser,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    studentId: json["student_id"],
    sessionId: json["session_id"],
    parentUserId: json["parent_user_id"],
    classId: json["class_id"],
    sectionId: json["section_id"],
    rollNo: json["roll_no"],
    isSiblings: json["is_siblings"],
    isTransport: json["is_transport"],
    lastExamMarks: json["last_exam_marks"],
    concessionType: json["concession_type"],
    ots: json["ots"],
    otsApprovedBy: json["ots_approved_by"],
    otsRemark: json["ots_remark"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    student: json["student"] == null ? null : Student.fromJson(json["student"]),
    parentUser: json["parent_user"] == null ? null : ParentUser.fromJson(json["parent_user"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "student_id": studentId,
    "session_id": sessionId,
    "parent_user_id": parentUserId,
    "class_id": classId,
    "section_id": sectionId,
    "roll_no": rollNo,
    "is_siblings": isSiblings,
    "is_transport": isTransport,
    "last_exam_marks": lastExamMarks,
    "concession_type": concessionType,
    "ots": ots,
    "ots_approved_by": otsApprovedBy,
    "ots_remark": otsRemark,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "student": student?.toJson(),
    "parent_user": parentUser?.toJson(),
  };
}

class ParentUser {
  int? id;
  String? name;
  String? mobile;
  dynamic email;
  dynamic otpExpiresAt;
  dynamic profile;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  ParentUser({
    this.id,
    this.name,
    this.mobile,
    this.email,
    this.otpExpiresAt,
    this.profile,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory ParentUser.fromJson(Map<String, dynamic> json) => ParentUser(
    id: json["id"],
    name: json["name"],
    mobile: json["mobile"],
    email: json["email"],
    otpExpiresAt: json["otp_expires_at"],
    profile: json["profile"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "mobile": mobile,
    "email": email,
    "otp_expires_at": otpExpiresAt,
    "profile": profile,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

class Student {
  int? id;
  String? admissionNo;
  String? firstName;
  String? lastName;
  String? dob;
  String? gender;
  String? fatherName;
  String? motherName;
  String? guardianName;
  String? address;
  String? city;
  String? state;
  String? pincode;
  String? mobile;
  String? email;
  String? photo;
  int? classId;
  int? sectionId;
  int? sessionId;
  String? rollNo;
  String? admissionDate;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? aadharNo;
  int? categoryId;
  int? casteId;
  int? bloodGroupsId;
  String? isEws;
  String? familyId;
  String? motherMobile;
  String? categoryName;
  String? casteName;
  String? bloodGroupName;
  int? siblingsCount;

  Student({
    this.id,
    this.admissionNo,
    this.firstName,
    this.lastName,
    this.dob,
    this.gender,
    this.fatherName,
    this.motherName,
    this.guardianName,
    this.address,
    this.city,
    this.state,
    this.pincode,
    this.mobile,
    this.email,
    this.photo,
    this.classId,
    this.sectionId,
    this.sessionId,
    this.rollNo,
    this.admissionDate,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.aadharNo,
    this.categoryId,
    this.casteId,
    this.bloodGroupsId,
    this.isEws,
    this.familyId,
    this.motherMobile,
    this.categoryName,
    this.casteName,
    this.bloodGroupName,
    this.siblingsCount,
  });

  factory Student.fromJson(Map<String, dynamic> json) => Student(
    id: json["id"],
    admissionNo: json["admission_no"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    dob: json["dob"],
    gender: json["gender"],
    fatherName: json["father_name"],
    motherName: json["mother_name"],
    guardianName: json["guardian_name"],
    address: json["address"],
    city: json["city"],
    state: json["state"],
    pincode: json["pincode"],
    mobile: json["mobile"],
    email: json["email"],
    photo: json["photo"],
    classId: json["class_id"],
    sectionId: json["section_id"],
    sessionId: json["session_id"],
    rollNo: json["roll_no"],
    admissionDate: json["admission_date"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    aadharNo: json["aadhar_no"],
    categoryId: json["category_id"],
    casteId: json["caste_id"],
    bloodGroupsId: json["blood_groups_id"],
    isEws: json["is_ews"],
    familyId: json["family_id"],
    motherMobile: json["mother_mobile"],
    categoryName: json["category_name"],
    casteName: json["caste_name"],
    bloodGroupName: json["blood_group_name"],
    siblingsCount: json["siblings_count"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "admission_no": admissionNo,
    "first_name": firstName,
    "last_name": lastName,
    "dob": dob,
    "gender": gender,
    "father_name": fatherName,
    "mother_name": motherName,
    "guardian_name": guardianName,
    "address": address,
    "city": city,
    "state": state,
    "pincode": pincode,
    "mobile": mobile,
    "email": email,
    "photo": photo,
    "class_id": classId,
    "section_id": sectionId,
    "session_id": sessionId,
    "roll_no": rollNo,
    "admission_date": admissionDate,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "aadhar_no": aadharNo,
    "category_id": categoryId,
    "caste_id": casteId,
    "blood_groups_id": bloodGroupsId,
    "is_ews": isEws,
    "family_id": familyId,
    "mother_mobile": motherMobile,
    "category_name": categoryName,
    "caste_name": casteName,
    "blood_group_name": bloodGroupName,
    "siblings_count": siblingsCount,
  };
}
