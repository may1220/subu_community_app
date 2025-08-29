import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/notifications/data/models/notification_detail_model.dart';
part 'notification_detail.g.dart';

@JsonSerializable()
class NotificationDetail {
  final String id;
  final String? type;
  final bool? isRead;
  final String? title;
  final String? body;
  final String? createdAt;

  factory NotificationDetail.fromModel(NotiDetailModel model) =>
      NotificationDetail(
          id: model.notiPayload.data.id!,
          type: model.notiPayload.data.type,
          isRead: model.notiPayload.data.isRead,
          title: model.notiPayload.data.template?.title,
          body: model.notiPayload.data.template?.body,
          createdAt: model.notiPayload.data.updatedAt);
  factory NotificationDetail.fromJson(Map<String, dynamic> json) =>
      _$NotificationDetailFromJson(json);

  NotificationDetail(
      {required this.id,
      this.title,
      this.body,
      this.isRead,
      required this.createdAt,
      this.type});

  Map<String, dynamic> toJson() => _$NotificationDetailToJson(this);
}
