part of 'notification_detail_cubit.dart';

@freezed
class NotificationDetailState with _$NotificationDetailState {
  const factory NotificationDetailState.initial() = _Initial;
  const factory NotificationDetailState.loading() = _Loading;
  const factory NotificationDetailState.success(
      {required NotificationDetail notificationDetail}) = _Success;
  const factory NotificationDetailState.error({required Failure failure}) =
      _Error;
}
