import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/notifications/data/models/notification_list_request_model.dart';
import 'package:vshop/features/notifications/domain/entities/notification_list.dart';
import 'package:vshop/features/notifications/domain/usecases/noti_list_usecase.dart';

part 'notifications_state.dart';
part 'notifications_cubit.freezed.dart';

@injectable
class NotificationsCubit extends Cubit<NotificationsState> {
  final GetNotifications getNotificationsUsecase;
  NotificationsCubit(this.getNotificationsUsecase)
      : super(const NotificationsState.initial());
  int pageSize = 20;
  Future<void> getNotifications() async {
    emit(const NotificationsState.loading());

    var requestModel = NotiListRequestModel(pageNo: 1, pageSize: pageSize);
    var result = await getNotificationsUsecase.call(requestModel);
    result.fold(
        (failure) => emit(NotificationsState.error(failure: failure)),
        (notification) => emit(NotificationsState.success(
            notiList: notification.data,
            hasReachMax: notification.metadata?.totalPages ==
                notification.metadata?.currentPage,
            currentPage: notification.metadata!.currentPage!)));
  }

  Future<void> loadMore() async {
    List<NotificationData>? list = [];
    int current = 1;
    bool hasReach = false;
    state.maybeWhen(
        success: (notiList, hasReachMax, currentPage) {
          list = notiList;
          current = currentPage;
          hasReach = hasReachMax;
        },
        orElse: () {});
    if (!hasReach) {
      current = current + 1;
      var requestModel =
          NotiListRequestModel(pageNo: current, pageSize: pageSize);
      var result = await getNotificationsUsecase.call(requestModel);

      result.fold(
          (failure) => emit(NotificationsState.error(failure: failure)),
          (notification) => emit(NotificationsState.success(
                notiList: List.of(list!)..addAll(notification.data!),
                currentPage: notification.metadata!.currentPage!,
                hasReachMax: notification.metadata!.totalPages ==
                    notification.metadata!.currentPage!,
              )));
    }
  }
}
