import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/notifications/domain/entities/notification_detail.dart';
import 'package:vshop/features/notifications/domain/usecases/noti_list_usecase.dart';

part 'notification_detail_state.dart';
part 'notification_detail_cubit.freezed.dart';

@injectable
class NotificationDetailCubit extends Cubit<NotificationDetailState> {
  final GetNotificationDetail getNotificationDetailUsecase;
  NotificationDetailCubit(this.getNotificationDetailUsecase)
      : super(const NotificationDetailState.initial());
  Future<void> getNotificationDetail({required String notificationId}) async {
    emit(const NotificationDetailState.loading());
    var result = await getNotificationDetailUsecase.call(notificationId);
    result.fold((l) => emit(NotificationDetailState.error(failure: l)),
        (r) => emit(NotificationDetailState.success(notificationDetail: r)));
  }
}
