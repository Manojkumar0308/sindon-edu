// To parse this JSON data, do
//
//     final sendOtpModel = sendOtpModelFromJson(jsonString);

import 'dart:convert';

SendOtpModel sendOtpModelFromJson(String str) => SendOtpModel.fromJson(json.decode(str));

String sendOtpModelToJson(SendOtpModel data) => json.encode(data.toJson());

class SendOtpModel {
  bool? status;
  int? statusCode;
  String? message;
  Data? data;
  dynamic errors;

  SendOtpModel({
    this.status,
    this.statusCode,
    this.message,
    this.data,
    this.errors,
  });

  factory SendOtpModel.fromJson(Map<String, dynamic> json) => SendOtpModel(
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
  String? mobile;
  int? otp;

  Data({
    this.mobile,
    this.otp,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    mobile: json["mobile"],
    otp: json["otp"],
  );

  Map<String, dynamic> toJson() => {
    "mobile": mobile,
    "otp": otp,
  };
}
