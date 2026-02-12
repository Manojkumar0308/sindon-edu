// To parse this JSON data, do
//
//     final galleryResponseModel = galleryResponseModelFromJson(jsonString);

import 'dart:convert';

GalleryResponseModel galleryResponseModelFromJson(String str) => GalleryResponseModel.fromJson(json.decode(str));

String galleryResponseModelToJson(GalleryResponseModel data) => json.encode(data.toJson());

class GalleryResponseModel {
  bool? status;
  int? statusCode;
  String? message;
  Data? data;

  GalleryResponseModel({
    this.status,
    this.statusCode,
    this.message,
    this.data,
  });

  factory GalleryResponseModel.fromJson(Map<String, dynamic> json) => GalleryResponseModel(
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
  int? currentPage;
  int? perPage;
  int? total;
  int? lastPage;
  bool? hasMore;
  List<Gallery>? galleries;

  Data({
    this.currentPage,
    this.perPage,
    this.total,
    this.lastPage,
    this.hasMore,
    this.galleries,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    currentPage: json["current_page"],
    perPage: json["per_page"],
    total: json["total"],
    lastPage: json["last_page"],
    hasMore: json["has_more"],
    galleries: json["galleries"] == null ? [] : List<Gallery>.from(json["galleries"]!.map((x) => Gallery.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "current_page": currentPage,
    "per_page": perPage,
    "total": total,
    "last_page": lastPage,
    "has_more": hasMore,
    "galleries": galleries == null ? [] : List<dynamic>.from(galleries!.map((x) => x.toJson())),
  };
}

class Gallery {
  int? galleryId;
  String? title;
  List<String>? images;
  int? imageCount;
  String? createdAt;

  Gallery({
    this.galleryId,
    this.title,
    this.images,
    this.imageCount,
    this.createdAt,
  });

  factory Gallery.fromJson(Map<String, dynamic> json) => Gallery(
    galleryId: json["gallery_id"],
    title: json["title"],
    images: json["images"] == null ? [] : List<String>.from(json["images"]!.map((x) => x)),
    imageCount: json["image_count"],
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toJson() => {
    "gallery_id": galleryId,
    "title": title,
    "images": images == null ? [] : List<dynamic>.from(images!.map((x) => x)),
    "image_count": imageCount,
    "created_at": createdAt,
  };
}
