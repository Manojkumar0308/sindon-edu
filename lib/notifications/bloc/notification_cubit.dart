import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sindon_edu_app/notifications/bloc/notification_service.dart';

import '../model/notification_model.dart';
import 'notifications_states.dart';

class NotificationCubit extends Cubit<NotificationsStates> {
  NotificationCubit() : super(NotificationInitialState());

  bool _isFetching = false;
  bool _hasMore = true;

  int _currentPage = 1;
  final int _limit = 10;

  final List<NotificationItem> _notifications = [];

  List<NotificationItem> get notifications => _notifications;
  bool get hasMore => _hasMore;

  Future<void> getNotifications({
    required BuildContext context,
    bool refresh = false,
    int? classId,
    int? sectionId,
  }) async {
    if (_isFetching) return;

    if (refresh) {
      _notifications.clear();
      _currentPage = 1;
      _hasMore = true;
    }

    _isFetching = true;

    if (_notifications.isEmpty) {
      emit(NotificationLoadingState());
    }

    try {
      final response = await NotificationService.fetchNotification(
        context: context,
        page: _currentPage,
        limit: _limit,
        classId: classId,
        sectionId: sectionId,
      );

      if (response != null && response.status) {
        final data = response.data;

        final newList = data?.notifications ?? [];
        _notifications.addAll(newList);

        // ✅ API se control
        _hasMore = data?.hasMore ?? false;

        // ✅ page increment sirf jab data aaya
        if (_hasMore) {
          _currentPage++;
        }

        emit(NotificationSuccessState(response));
      } else {
        emit(NotificationErrorState(
            response?.message ?? 'Something went wrong'));
      }
    } catch (e) {
      emit(NotificationErrorState(e.toString()));
    } finally {
      _isFetching = false;
    }
  }

  void loadMore(BuildContext context, {int? classId, int? sectionId}) {
    if (_hasMore && !_isFetching) {
      getNotifications(
        context: context,
        classId: classId,
        sectionId: sectionId,
      );
    }
  }
}

