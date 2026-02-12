// To parse this JSON data, do
//
//     final schoolClassesModel = schoolClassesModelFromJson(jsonString);

import 'dart:convert';

SchoolClassesModel schoolClassesModelFromJson(String str) =>
    SchoolClassesModel.fromJson(json.decode(str));

String schoolClassesModelToJson(SchoolClassesModel data) =>
    json.encode(data.toJson());

class SchoolClassesModel {
  bool? status;
  int? statusCode;
  String? message;
  List<ClassData>? data;
  dynamic errors;

  SchoolClassesModel({
    this.status,
    this.statusCode,
    this.message,
    this.data,
    this.errors,
  });

  factory SchoolClassesModel.fromJson(Map<String, dynamic> json) =>
      SchoolClassesModel(
        status: json["status"],
        statusCode: json["statusCode"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<ClassData>.from(
                json["data"]!.map((x) => ClassData.fromJson(x)),
              ),
        errors: json["errors"],
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusCode": statusCode,
    "message": message,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
    "errors": errors,
  };
}

class ClassData {
  int? id;
  String? name;

  ClassData({this.id, this.name});

  factory ClassData.fromJson(Map<String, dynamic> json) =>
      ClassData(id: json["id"], name: json["name"]);

  Map<String, dynamic> toJson() => {"id": id, "name": name};
}
