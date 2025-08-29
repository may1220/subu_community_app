import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/mapper/mapper.dart';
import 'package:vshop/features/app/domain/entities/metadata.dart';
import 'package:vshop/features/notifications/data/models/notification_list_model.dart';
part 'notification_list.g.dart';

@JsonSerializable()
class NotificationData {
  final String id;
  final String? type;
  final bool? isRead;
  final String? title;
  final String? body;
  final String? updatedAt;

  factory NotificationData.fromJson(Map<String, dynamic> json) =>
      _$NotificationDataFromJson(json);

  NotificationData(
      {required this.id,
      this.title,
      this.body,
      this.isRead,
      required this.updatedAt,
      this.type});

  Map<String, dynamic> toJson() => _$NotificationDataToJson(this);
}

@JsonSerializable()
class NotificationList {
  @JsonKey(name: 'data')
  final List<NotificationData>? data;
  @JsonKey(name: 'metadata')
  final Metadata? metadata;

  factory NotificationList.fromJson(Map<String, dynamic> json) =>
      _$NotificationListFromJson(json);

  factory NotificationList.fromModel(NotiListModel notiListModel) {
    return NotificationList(
        data: notiListModel.notiPayload.data
            .map((e) => NotificationData(
                  id: e.id!,
                  title: e.template != null ? e.template!.title! : null,
                  body: e.template != null ? e.template!.body! : null,
                  isRead: e.isRead,
                  type: e.type,
                  updatedAt: e.updatedAt,
                ))
            .toList(),
        metadata:
            Mapper.metadataFromModel(notiListModel.notiPayload.metadata!));
  }
  NotificationList({this.data, this.metadata});

  Map<String, dynamic> toJson() => _$NotificationListToJson(this);
}
