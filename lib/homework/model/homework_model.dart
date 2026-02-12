// To parse this JSON data, do
//
//     final homeWorkModel = homeWorkModelFromJson(jsonString);

import 'dart:convert';

HomeWorkModel homeWorkModelFromJson(String str) => HomeWorkModel.fromJson(json.decode(str));

String homeWorkModelToJson(HomeWorkModel data) => json.encode(data.toJson());

class HomeWorkModel {
  bool? status;
  int? statusCode;
  String? message;
  HomeworkData? data;

  HomeWorkModel({
    this.status,
    this.statusCode,
    this.message,
    this.data,
  });

  factory HomeWorkModel.fromJson(Map<String, dynamic> json) => HomeWorkModel(
    status: json["status"],
    statusCode: json["statusCode"],
    message: json["message"],
    data: json["data"] == null ? null : HomeworkData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusCode": statusCode,
    "message": message,
    "data": data?.toJson(),
  };
}

class HomeworkData {
  int? sessionId;
  int? classId;
  int? sectionId;
  List<Homework>? homeworks;

  HomeworkData({
    this.sessionId,
    this.classId,
    this.sectionId,
    this.homeworks,
  });

  factory HomeworkData.fromJson(Map<String, dynamic> json) => HomeworkData(
    sessionId: json["session_id"],
    classId: json["class_id"],
    sectionId: json["section_id"],
    homeworks: json["homeworks"] == null ? [] : List<Homework>.from(json["homeworks"]!.map((x) => Homework.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "session_id": sessionId,
    "class_id": classId,
    "section_id": sectionId,
    "homeworks": homeworks == null ? [] : List<dynamic>.from(homeworks!.map((x) => x.toJson())),
  };
}

class Homework {
  int? homeworkId;
  String? title;
  String? homeworkDate;
  String? image;
  List<String>? audience;
  String? postedBy;
  List<Subject>? subjects;

  Homework({
    this.homeworkId,
    this.title,
    this.homeworkDate,
    this.image,
    this.audience,
    this.postedBy,
    this.subjects,
  });

  factory Homework.fromJson(Map<String, dynamic> json) => Homework(
    homeworkId: json["homework_id"],
    title: json["title"],
    homeworkDate: json["homework_date"],
    image: json["image"],
    audience: json["audience"] == null ? [] : List<String>.from(json["audience"]!.map((x) => x)),
    postedBy: json["posted_by"],
    subjects: json["subjects"] == null ? [] : List<Subject>.from(json["subjects"]!.map((x) => Subject.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "homework_id": homeworkId,
    "title": title,
    "homework_date": homeworkDate,
    "image": image,
    "audience": audience == null ? [] : List<dynamic>.from(audience!.map((x) => x)),
    "posted_by": postedBy,
    "subjects": subjects == null ? [] : List<dynamic>.from(subjects!.map((x) => x.toJson())),
  };
}

class Subject {
  int? subjectId;
  String? subjectName;
  String? title;
  String? homeworkDate;
  String? image;
  String? className;
  String? sectionName;

  Subject({
    this.subjectId,
    this.subjectName,
    this.title,
    this.homeworkDate,
    this.image,
    this.className,
    this.sectionName
  });

  factory Subject.fromJson(Map<String, dynamic> json) => Subject(
    subjectId: json["subject_id"],
    subjectName: json["subject_name"],
    title: json["title"],
    homeworkDate: json["homework_date"],
    image: json["image"],
    className: json["class_name"],
    sectionName: json["section_name"]
  );

  Map<String, dynamic> toJson() => {
    "subject_id": subjectId,
    "subject_name": subjectName,
    "title": title,
    "homework_date": homeworkDate,
    "image": image,
    "class_name": className,
    "section_name": sectionName
  };
}
