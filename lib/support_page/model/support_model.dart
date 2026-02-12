// To parse this JSON data, do
//
//     final supportModel = supportModelFromJson(jsonString);

import 'dart:convert';

SupportModel supportModelFromJson(String str) => SupportModel.fromJson(json.decode(str));

String supportModelToJson(SupportModel data) => json.encode(data.toJson());

class SupportModel {
  bool? status;
  int? statusCode;
  String? message;
  Data? data;

  SupportModel({
    this.status,
    this.statusCode,
    this.message,
    this.data,
  });

  factory SupportModel.fromJson(Map<String, dynamic> json) => SupportModel(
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
  String? address;
  String? mapScript;
  String? whatsappNumber;
  List<String>? mobiles;
  List<String>? emails;
  String? version;

  Data({
    this.address,
    this.mapScript,
    this.whatsappNumber,
    this.mobiles,
    this.emails,
    this.version,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    address: json["address"],
    mapScript: json["map_script"],
    whatsappNumber: json["whatsapp_number"],
    mobiles: json["mobiles"] == null ? [] : List<String>.from(json["mobiles"]!.map((x) => x)),
    emails: json["emails"] == null ? [] : List<String>.from(json["emails"]!.map((x) => x)),
    version: json["version"],
  );

  Map<String, dynamic> toJson() => {
    "address": address,
    "map_script": mapScript,
    "whatsapp_number": whatsappNumber,
    "mobiles": mobiles == null ? [] : List<dynamic>.from(mobiles!.map((x) => x)),
    "emails": emails == null ? [] : List<dynamic>.from(emails!.map((x) => x)),
    "version": version,
  };
}
