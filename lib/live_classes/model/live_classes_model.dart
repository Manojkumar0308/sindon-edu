// To parse this JSON data, do
//
//     final liveClassesModel = liveClassesModelFromJson(jsonString);

import 'dart:convert';

LiveClassesModel liveClassesModelFromJson(String str) => LiveClassesModel.fromJson(json.decode(str));

String liveClassesModelToJson(LiveClassesModel data) => json.encode(data.toJson());

class LiveClassesModel {
  bool? status;
  int? statusCode;
  String? message;
  LiveClassData? data;

  LiveClassesModel({
    this.status,
    this.statusCode,
    this.message,
    this.data,
  });

  factory LiveClassesModel.fromJson(Map<String, dynamic> json) => LiveClassesModel(
    status: json["status"],
    statusCode: json["statusCode"],
    message: json["message"],
    data: json["data"] == null ? null : LiveClassData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusCode": statusCode,
    "message": message,
    "data": data?.toJson(),
  };
}

class LiveClassData {
  int? sessionId;
  int? classId;
  int? sectionId;
  List<LiveClass>? liveClasses;

  LiveClassData({
    this.sessionId,
    this.classId,
    this.sectionId,
    this.liveClasses,
  });

  factory LiveClassData.fromJson(Map<String, dynamic> json) => LiveClassData(
    sessionId: json["session_id"],
    classId: json["class_id"],
    sectionId: json["section_id"],
    liveClasses: json["live_classes"] == null ? [] : List<LiveClass>.from(json["live_classes"]!.map((x) => LiveClass.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "session_id": sessionId,
    "class_id": classId,
    "section_id": sectionId,
    "live_classes": liveClasses == null ? [] : List<dynamic>.from(liveClasses!.map((x) => x.toJson())),
  };
}

class LiveClass {
  int? liveClassId;
  String? title;
  String? periodName;
  String? fromTime;
  String? toTime;
  String? meetingLink;
  String? meetingCode;
  String? staffName;
  String? createdBy;
  String? className;
  String? sectionName;
  bool? isLiveNow;

  LiveClass({
    this.liveClassId,
    this.title,
    this.periodName,
    this.fromTime,
    this.toTime,
    this.meetingLink,
    this.meetingCode,
    this.staffName,
    this.createdBy,
    this.className,
    this.sectionName,
    this.isLiveNow,
  });

  factory LiveClass.fromJson(Map<String, dynamic> json) => LiveClass(
    liveClassId: json["live_class_id"],
    title: json["title"],
    periodName: json["period_name"],
    fromTime: json["from_time"],
    toTime: json["to_time"],
    meetingLink: json["meeting_link"],
    meetingCode: json["meeting_code"],
    staffName: json["staff_name"],
    createdBy: json["created_by"],
    className: json["class_name"],
    sectionName: json["section_name"],
    isLiveNow: json["is_live_now"],
  );

  Map<String, dynamic> toJson() => {
    "live_class_id": liveClassId,
    "title": title,
    "period_name": periodName,
    "from_time": fromTime,
    "to_time": toTime,
    "meeting_link": meetingLink,
    "meeting_code": meetingCode,
    "staff_name": staffName,
    "created_by": createdBy,
    "class_name": className,
    "section_name": sectionName,
    "is_live_now": isLiveNow,
  };
}
