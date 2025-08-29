part of 'notifications_cubit.dart';

@freezed
class NotificationsState with _$NotificationsState {
  const factory NotificationsState.initial() = _Initial;
  const factory NotificationsState.loading() = _Loading;
  const factory NotificationsState.success(
      {required List<NotificationData>? notiList,
      required bool hasReachMax,
      required int currentPage}) = _Success;
  const factory NotificationsState.error({required Failure failure}) = _Error;
}
