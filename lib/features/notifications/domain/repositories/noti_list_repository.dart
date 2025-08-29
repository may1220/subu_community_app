import 'package:dartz/dartz.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/notifications/data/models/notification_list_request_model.dart';
import 'package:vshop/features/notifications/domain/entities/notification_detail.dart';
import 'package:vshop/features/notifications/domain/entities/notification_list.dart';

abstract class NotiListRepository {
  Future<Either<Failure, NotificationList>> getNotifications(
      NotiListRequestModel requestModel);
  Future<Either<Failure, NotificationDetail>> getNotificationDetail(
      String notificationId);
}
