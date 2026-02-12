import '../../utils/helper_methods.dart';

class NotificationResponseModel {
  final bool status;
  final int statusCode;
  final String message;
  final NotificationData? data;

  NotificationResponseModel({
    required this.status,
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory NotificationResponseModel.fromJson(Map<String, dynamic> json) {
    return NotificationResponseModel(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? NotificationData.fromJson(json['data'])
          : null,
    );
  }
}

class NotificationData {
  final String? nextPageUrl; // old (keep as it is)
  final bool hasMore;
  final List<NotificationItem> notifications;

  // ✅ NEW FIELDS
  final int page;
  final int limit;
  final int total;
  final int lastPage;

  NotificationData({
    required this.nextPageUrl,
    required this.hasMore,
    required this.notifications,

    // ✅ NEW
    required this.page,
    required this.limit,
    required this.total,
    required this.lastPage,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) {
    return NotificationData(
      nextPageUrl: json['next_page_url'], // old support
      hasMore: json['has_more'] ?? false,
      notifications: (json['notifications'] as List? ?? [])
          .map((e) => NotificationItem.fromJson(e))
          .toList(),

      // ✅ NEW PARSING
      page: json['page'] ?? 1,
      limit: json['limit'] ?? 10,
      total: json['total'] ?? 0,
      lastPage: json['last_page'] ?? 1,
    );
  }
}


class NotificationItem {
  final int? id;
  final String? title;
  final String? message;
  final String? image;
  final String? classSection;
  final String? createdAt;
  final String? notificationDate;
  final String? notificationTime;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    this.image,
    required this.classSection,
    this.createdAt,
    required this.notificationDate,
    required this.notificationTime,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    final parsed = parseNotificationDateTime(json['created_at'] ?? '');
    return NotificationItem(
      id: json['notification_id'],
      title: json['title'] ?? '',
      message: json['message'] ?? '',
      image: json['image'],
      classSection: json['class_section'] ?? '',
      notificationDate: parsed['date'] ?? '',
      notificationTime: parsed['time'] ?? '',
    );
  }
}
