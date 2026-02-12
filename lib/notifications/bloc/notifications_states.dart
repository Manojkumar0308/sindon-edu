import 'package:sindon_edu_app/notifications/model/notification_model.dart';

abstract class NotificationsStates {}

class NotificationInitialState extends NotificationsStates{}
class NotificationLoadingState extends NotificationsStates{}
class NotificationSuccessState extends NotificationsStates{
  final NotificationResponseModel notificationResponseModel;

  NotificationSuccessState(this.notificationResponseModel);
}
class NotificationErrorState extends NotificationsStates{
  final String err;
  NotificationErrorState(this.err);
}

