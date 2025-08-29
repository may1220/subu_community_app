import 'package:injectable/injectable.dart';
import 'package:vshop/core/network/api_service.dart';
import 'package:vshop/features/notifications/data/models/notification_detail_model.dart';
import 'package:vshop/features/notifications/data/models/notification_list_model.dart';
import 'package:vshop/features/notifications/data/models/notification_list_request_model.dart';

abstract class NotiListDatasource {
  Future<NotiListModel> getNotifications(NotiListRequestModel requestModel);
  Future<NotiDetailModel> getNotificationDetail(String notificationId);
}

@LazySingleton(as: NotiListDatasource)
class NotiListDatasourceImpl implements NotiListDatasource {
  final ApiService apiService;

  NotiListDatasourceImpl(this.apiService);
  @override
  Future<NotiListModel> getNotifications(NotiListRequestModel requestModel) {
    return apiService.getNotifications(
        pageNo: requestModel.pageNo, pageSize: requestModel.pageSize);
  }

  @override
  Future<NotiDetailModel> getNotificationDetail(String notificationId) {
    return apiService.getNotificationsDetail(notificationId: notificationId);
  }
}
