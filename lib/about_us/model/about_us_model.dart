class ContentResponseModel {
  final bool? status;
  final int? statusCode;
  final String? message;
  final List<ContentData>? data;

  ContentResponseModel({
    this.status,
    this.statusCode,
    this.message,
    this.data,
  });

  factory ContentResponseModel.fromJson(Map<String, dynamic> json) {
    return ContentResponseModel(
      status: json['status'],
      statusCode: json['statusCode'],
      message: json['message'],
      data: json['data'] != null
          ? List<ContentData>.from(
        json['data'].map((x) => ContentData.fromJson(x)),
      )
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'statusCode': statusCode,
      'message': message,
      'data': data?.map((x) => x.toJson()).toList(),
    };
  }
}
class ContentData {
  final int? id;
  final String? pageType;
  final String? content;
  final int? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  ContentData({
    this.id,
    this.pageType,
    this.content,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory ContentData.fromJson(Map<String, dynamic> json) {
    return ContentData(
      id: json['id'],
      pageType: json['page_type'],
      content: json['content'],
      status: json['status'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'page_type': pageType,
      'content': content,
      'status': status,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}
