// To parse this JSON data, do
//
//     final autoLoginModel = autoLoginModelFromJson(jsonString);

import 'dart:convert';

AutoLoginModel autoLoginModelFromJson(String str) => AutoLoginModel.fromJson(json.decode(str));

String autoLoginModelToJson(AutoLoginModel data) => json.encode(data.toJson());

class AutoLoginModel {
  bool? status;
  int? statusCode;
  String? message;
  Data? data;

  AutoLoginModel({
    this.status,
    this.statusCode,
    this.message,
    this.data,
  });

  factory AutoLoginModel.fromJson(Map<String, dynamic> json) => AutoLoginModel(
    status: json["status"],
    statusCode: json["statusCode"],
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusCode": statusCode,
    "message": message,
    "data": data?.toJson(),
  };
}

class Data {
  String? token;
  User? user;
  List<Ward>? wards;
  String? version;

  Data({
    this.token,
    this.user,
    this.wards,
    this.version,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    token: json["token"],
    user: json["user"] == null ? null : User.fromJson(json["user"]),
    wards: json["wards"] == null ? [] : List<Ward>.from(json["wards"]!.map((x) => Ward.fromJson(x))),
    version: json["version"],
  );

  Map<String, dynamic> toJson() => {
    "token": token,
    "user": user?.toJson(),
    "wards": wards == null ? [] : List<dynamic>.from(wards!.map((x) => x.toJson())),
    "version": version,
  };
}

class User {
  int? id;
  String? name;
  String? mobile;
  dynamic email;
  dynamic otpExpiresAt;
  dynamic profile;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<ParentDevice>? parentDevices;

  User({
    this.id,
    this.name,
    this.mobile,
    this.email,
    this.otpExpiresAt,
    this.profile,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.parentDevices,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    name: json["name"],
    mobile: json["mobile"],
    email: json["email"],
    otpExpiresAt: json["otp_expires_at"],
    profile: json["profile"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    parentDevices: json["parent_devices"] == null ? [] : List<ParentDevice>.from(json["parent_devices"]!.map((x) => ParentDevice.fromJson(x))),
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
    "parent_devices": parentDevices == null ? [] : List<dynamic>.from(parentDevices!.map((x) => x.toJson())),
  };
}

class ParentDevice {
  int? id;
  int? parentUserId;
  String? deviceId;
  String? fcmToken;
  DateTime? lastLoginAt;
  DateTime? createdAt;
  DateTime? updatedAt;

  ParentDevice({
    this.id,
    this.parentUserId,
    this.deviceId,
    this.fcmToken,
    this.lastLoginAt,
    this.createdAt,
    this.updatedAt,
  });

  factory ParentDevice.fromJson(Map<String, dynamic> json) => ParentDevice(
    id: json["id"],
    parentUserId: json["parent_user_id"],
    deviceId: json["device_id"],
    fcmToken: json["fcm_token"],
    lastLoginAt: json["last_login_at"] == null ? null : DateTime.parse(json["last_login_at"]),
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "parent_user_id": parentUserId,
    "device_id": deviceId,
    "fcm_token": fcmToken,
    "last_login_at": lastLoginAt?.toIso8601String(),
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

class Ward {
  int? studentSessionId;
  int? studentId;
  String? firstName;
  String? lastName;
  String? fatherName;
  String? motherName;
  String? mobile;
  dynamic email;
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

  Ward({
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

  factory Ward.fromJson(Map<String, dynamic> json) => Ward(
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
