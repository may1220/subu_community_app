import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/exception.dart';
import 'package:vshop/core/utils/helper/network_connection.dart';
import 'package:vshop/features/notifications/data/datasources/noti_list_datasource.dart';
import 'package:vshop/features/notifications/data/models/notification_detail_model.dart';
import 'package:vshop/features/notifications/data/models/notification_list_model.dart';
import 'package:vshop/features/notifications/data/models/notification_list_request_model.dart';
import 'package:vshop/features/notifications/domain/entities/notification_detail.dart';
import 'package:vshop/features/notifications/domain/entities/notification_list.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:vshop/features/notifications/domain/repositories/noti_list_repository.dart';
import 'package:vshop/injection/injection_container.dart';

@LazySingleton(as: NotiListRepository)
class NotiListRepositoryImpl implements NotiListRepository {
  final NotiListDatasource datasource;

  NotiListRepositoryImpl(this.datasource);
  @override
  Future<Either<Failure, NotificationList>> getNotifications(
      NotiListRequestModel requestModel) async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    try {
      String? token = await messaging.getToken();
      print('TOKENGG $token');

      bool connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        //prepare to request
        NotiListModel response =
            await datasource.getNotifications(requestModel);
        NotificationList notiList = NotificationList.fromModel(response);
        return Right(notiList);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    }
  }

  @override
  Future<Either<Failure, NotificationDetail>> getNotificationDetail(
      String notificationId) async {
    try {
      bool connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        //prepare to request
        NotiDetailModel response =
            await datasource.getNotificationDetail(notificationId);
        NotificationDetail notiList = NotificationDetail.fromModel(response);
        return Right(notiList);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    }
  }
}
