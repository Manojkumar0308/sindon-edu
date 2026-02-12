// To parse this JSON data, do
//
//     final SchoolSectionModel = SchoolSectionModelFromJson(jsonString);

import 'dart:convert';

SchoolSectionModel SchoolSectionModelFromJson(String str) =>
    SchoolSectionModel.fromJson(json.decode(str));

String SchoolSectionModelToJson(SchoolSectionModel data) =>
    json.encode(data.toJson());

class SchoolSectionModel {
  bool? status;
  int? statusCode;
  String? message;
  List<SectionData>? data;
  dynamic errors;

  SchoolSectionModel({
    this.status,
    this.statusCode,
    this.message,
    this.data,
    this.errors,
  });

  factory SchoolSectionModel.fromJson(Map<String, dynamic> json) =>
      SchoolSectionModel(
        status: json["status"],
        statusCode: json["statusCode"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<SectionData>.from(
                json["data"]!.map((x) => SectionData.fromJson(x)),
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

class SectionData {
  int? id;
  String? name;
  int? classId;

  SectionData({this.id, this.name, this.classId});

  factory SectionData.fromJson(Map<String, dynamic> json) => SectionData(
    id: json["id"],
    name: json["name"],
    classId: json["class_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "class_id": classId,
  };
}
