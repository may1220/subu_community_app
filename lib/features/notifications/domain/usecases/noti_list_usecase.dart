import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:vshop/core/usecase/usecase.dart';
import 'package:vshop/features/notifications/data/models/notification_list_request_model.dart';
import 'package:vshop/features/notifications/domain/entities/notification_detail.dart';
import 'package:vshop/features/notifications/domain/entities/notification_list.dart';
import 'package:vshop/features/notifications/domain/repositories/noti_list_repository.dart';

@lazySingleton
class GetNotifications
    implements ParamUsecase<NotificationList, NotiListRequestModel> {
  final NotiListRepository repository;

  GetNotifications(this.repository);
  @override
  Future<Either<Failure, NotificationList>> call(
      NotiListRequestModel requestModel) {
    return repository.getNotifications(requestModel);
  }
}

@lazySingleton
class GetNotificationDetail
    implements ParamUsecase<NotificationDetail, String> {
  final NotiListRepository repository;

  GetNotificationDetail(this.repository);
  @override
  Future<Either<Failure, NotificationDetail>> call(String requestModel) {
    return repository.getNotificationDetail(requestModel);
  }
}
